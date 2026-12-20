#include "webview_async_ops.h"

#include <gio/gio.h>
#include <jsc/jsc.h>
#include <libsoup/soup.h>

#include "webview_json_utils.h"

namespace zuraffa_webview {

namespace {

/// One pending JavaScript call.
struct JsCall {
  WebViewHost* host;
  FlMethodCall* call;
  /// True for `evaluateJavaScript`: the result crosses as a tagged JSON
  /// string so containers keep their shape (`__zuraffaJson`).
  bool tagged;
};

const gchar* SameSiteName(SoupSameSitePolicy policy) {
  switch (policy) {
    case SOUP_SAME_SITE_POLICY_STRICT:
      return "Strict";
    case SOUP_SAME_SITE_POLICY_LAX:
      return "Lax";
    case SOUP_SAME_SITE_POLICY_NONE:
    default:
      return "None";
  }
}

FlValue* CookieToFl(SoupCookie* cookie) {
  g_autoptr(FlValue) map = fl_value_new_map();
  const gchar* name = soup_cookie_get_name(cookie);
  const gchar* value = soup_cookie_get_value(cookie);
  const gchar* domain = soup_cookie_get_domain(cookie);
  const gchar* path = soup_cookie_get_path(cookie);
  fl_value_set_string_take(map, "name",
                          fl_value_new_string(name != nullptr ? name : ""));
  fl_value_set_string_take(map, "value",
                          fl_value_new_string(value != nullptr ? value : ""));
  fl_value_set_string_take(map, "domain",
                          fl_value_new_string(domain != nullptr ? domain : ""));
  fl_value_set_string_take(map, "path",
                          fl_value_new_string(path != nullptr ? path : "/"));
  GDateTime* expires = soup_cookie_get_expires(cookie);
  if (expires != nullptr) {
    g_autofree gchar* iso =
        g_date_time_format(expires, "%Y-%m-%dT%H:%M:%SZ");
    fl_value_set_string_take(map, "expiresAt",
                            fl_value_new_string(iso != nullptr ? iso : ""));
  }
  fl_value_set_string_take(map, "secure",
                          fl_value_new_bool(soup_cookie_get_secure(cookie)));
  fl_value_set_string_take(
      map, "httpOnly", fl_value_new_bool(soup_cookie_get_http_only(cookie)));
  fl_value_set_string_take(
      map, "sameSite",
      fl_value_new_string(
          SameSiteName(soup_cookie_get_same_site_policy(cookie))));
  return fl_value_ref(map);
}

WebKitCookieManager* CookieManagerOf(WebKitWebView* web) {
  return webkit_web_context_get_cookie_manager(webkit_web_view_get_context(web));
}

/// One pending cookie write.
struct CookieCall {
  FlMethodCall* call;
};

/// Deletes every cookie in a fetched list, replying when the last one lands.
struct CookieDeleteBatch {
  FlMethodCall* call;
  int remaining = 0;
  bool cancelled = false;
};

void FinishDeleteOne(GObject* source, GAsyncResult* result, gpointer data) {
  CookieDeleteBatch* batch = static_cast<CookieDeleteBatch*>(data);
  GError* error = nullptr;
  gboolean ok = webkit_cookie_manager_delete_cookie_finish(
      WEBKIT_COOKIE_MANAGER(source), result, &error);
  if (error != nullptr) {
    if (g_error_matches(error, G_IO_ERROR, G_IO_ERROR_CANCELLED)) {
      batch->cancelled = true;
    }
    g_error_free(error);
  }
  (void)ok;
  if (--batch->remaining > 0) return;
  if (batch->cancelled) {
    ReplyDisposed(batch->call);
  } else {
    ReplyTake(batch->call, fl_value_new_null());
  }
  g_object_unref(batch->call);
  delete batch;
}

}  // namespace

void EvaluateJs(WebViewHost* host, FlMethodCall* call, WebKitWebView* web,
                GCancellable* cancellable, const std::string& script,
                bool tagged) {
  JsCall* context = new JsCall{host, static_cast<FlMethodCall*>(
                                        g_object_ref(call)),
                               tagged};
  webkit_web_view_evaluate_javascript(
      web, script.c_str(), static_cast<gssize>(script.size()), nullptr, nullptr,
      cancellable,
      [](GObject* source, GAsyncResult* result, gpointer user_data) {
        JsCall* context = static_cast<JsCall*>(user_data);
        GError* error = nullptr;
        JSCValue* value = webkit_web_view_evaluate_javascript_finish(
            WEBKIT_WEB_VIEW(source), result, &error);
        if (error != nullptr) {
          if (g_error_matches(error, G_IO_ERROR, G_IO_ERROR_CANCELLED)) {
            ReplyDisposed(context->call);
          } else {
            ReplyError(context->call, "javascriptException", error->message);
          }
          g_error_free(error);
        } else if (context->tagged) {
          g_autofree gchar* json =
              value != nullptr ? jsc_value_to_json(value, 0) : nullptr;
          g_autoptr(FlValue) reply = fl_value_new_map();
          fl_value_set_string_take(reply, "__zuraffaJson",
                                  fl_value_new_string(json != nullptr
                                                          ? json
                                                          : "null"));
          ReplyTake(context->call, g_steal_pointer(&reply));
        } else {
          g_autofree gchar* text =
              value != nullptr ? jsc_value_to_string(value) : nullptr;
          ReplyTake(context->call,
                    fl_value_new_string(text != nullptr ? text : ""));
        }
        if (value != nullptr) g_object_unref(value);
        g_object_unref(context->call);
        delete context;
      },
      context);
}

bool HandleStorageCall(WebViewHost* host, FlMethodCall* call,
                       WebKitWebView* web, GCancellable* cancellable,
                       const std::string& op, FlValue* payload) {
  if (op != "writeStorage" && op != "readStorage" && op != "clearStorage") {
    return false;
  }
  const std::string area = StringField(payload, "area");
  const gchar* store = StoreFor(area);
  std::string script;
  if (op == "writeStorage") {
    FlValue* entries = MapField(payload, "entries");
    script = "";
    if (entries != nullptr) {
      const size_t length = fl_value_get_length(entries);
      for (size_t index = 0; index < length; index++) {
        FlValue* key = fl_value_get_map_key(entries, index);
        FlValue* value = fl_value_get_map_value(entries, index);
        if (fl_value_get_type(key) != FL_VALUE_TYPE_STRING ||
            fl_value_get_type(value) != FL_VALUE_TYPE_STRING) {
          continue;
        }
        script += std::string(store) + ".setItem(" +
                  JsString(fl_value_get_string(key)) + ", " +
                  JsString(fl_value_get_string(value)) + ");";
      }
    }
  } else if (op == "readStorage") {
    script = std::string("JSON.stringify(Object.fromEntries(Object.entries(") +
             store + ")))";
  } else {
    script = std::string(store) + ".clear()";
  }
  EvaluateJs(host, call, web, cancellable, script, false);
  return true;
}

bool HandleCookieCall(FlMethodCall* call, WebKitWebView* web,
                      GCancellable* cancellable, const std::string& op,
                      FlValue* payload) {
  if (op == "setCookie") {
    FlValue* cookie = MapField(payload, "cookie");
    if (cookie == nullptr) {
      ReplyError(call, "invalidRequest", "Missing cookie");
      return true;
    }
    const std::string name = StringField(cookie, "name");
    const std::string value = StringField(cookie, "value");
    std::string domain = StringField(cookie, "domain");
    const std::string path = StringField(cookie, "path");
    if (domain.empty()) {
      const gchar* uri = webkit_web_view_get_uri(web);
      if (uri != nullptr) {
        g_autoptr(GUri) parsed = g_uri_parse(uri, G_URI_FLAGS_NONE, nullptr);
        if (parsed != nullptr) {
          const gchar* host = g_uri_get_host(parsed);
          if (host != nullptr) domain = host;
        }
      }
    }
    if (name.empty() || domain.empty()) {
      ReplyError(call, "invalidRequest",
                 "A cookie needs a name and a domain");
      return true;
    }
    SoupCookie* soup =
        soup_cookie_new(name.c_str(), value.c_str(), domain.c_str(),
                        path.empty() ? "/" : path.c_str(), -1);
    const std::string expires = StringField(cookie, "expiresAt");
    if (!expires.empty()) {
      g_autoptr(GDateTime) date = g_date_time_new_from_iso8601(
          expires.c_str(), nullptr);
      if (date != nullptr) soup_cookie_set_expires(soup, date);
    }
    if (BoolField(cookie, "secure", false)) soup_cookie_set_secure(soup, TRUE);
    if (BoolField(cookie, "httpOnly", false)) {
      soup_cookie_set_http_only(soup, TRUE);
    }
    auto* context =
        new CookieCall{static_cast<FlMethodCall*>(g_object_ref(call))};
    webkit_cookie_manager_add_cookie(
        CookieManagerOf(web), soup, cancellable,
        [](GObject* source, GAsyncResult* result, gpointer data) {
          CookieCall* context = static_cast<CookieCall*>(data);
          GError* error = nullptr;
          gboolean ok = webkit_cookie_manager_add_cookie_finish(
              WEBKIT_COOKIE_MANAGER(source), result, &error);
          if (error != nullptr) {
            if (g_error_matches(error, G_IO_ERROR, G_IO_ERROR_CANCELLED)) {
              ReplyDisposed(context->call);
            } else {
              ReplyError(context->call, "storage", error->message);
            }
            g_error_free(error);
          } else if (!ok) {
            ReplyError(context->call, "storage",
                       "The cookie store refused the write");
          } else {
            ReplyTake(context->call, fl_value_new_null());
          }
          g_object_unref(context->call);
          delete context;
        },
        context);
    soup_cookie_free(soup);
    return true;
  }
  if (op == "readCookies") {
    const std::string raw = StringField(payload, "url");
    g_autoptr(GUri) uri = g_uri_parse(raw.c_str(), G_URI_FLAGS_NONE, nullptr);
    if (uri == nullptr) {
      ReplyError(call, "invalidRequest", "Missing url");
      return true;
    }
    struct CookieRead {
      FlMethodCall* call;
    };
    auto* context =
        new CookieRead{static_cast<FlMethodCall*>(g_object_ref(call))};
    webkit_cookie_manager_get_cookies(
        CookieManagerOf(web), raw.c_str(), cancellable,
        [](GObject* source, GAsyncResult* result, gpointer data) {
          CookieRead* context = static_cast<CookieRead*>(data);
          GError* error = nullptr;
          GList* cookies = webkit_cookie_manager_get_cookies_finish(
              WEBKIT_COOKIE_MANAGER(source), result, &error);
          if (error != nullptr) {
            if (g_error_matches(error, G_IO_ERROR, G_IO_ERROR_CANCELLED)) {
              ReplyDisposed(context->call);
            } else {
              ReplyError(context->call, "storage", error->message);
            }
            g_error_free(error);
          } else {
            g_autoptr(FlValue) list = fl_value_new_list();
            for (GList* item = cookies; item != nullptr; item = item->next) {
              fl_value_append_take(
                  list, CookieToFl(static_cast<SoupCookie*>(item->data)));
            }
            g_list_free_full(cookies,
                             reinterpret_cast<GDestroyNotify>(soup_cookie_free));
            ReplyTake(context->call, fl_value_ref(list));
          }
          g_object_unref(context->call);
          delete context;
        },
        context);
    return true;
  }
  if (op == "deleteCookie") {
    const std::string name = StringField(payload, "name");
    const std::string domain = StringField(payload, "domain");
    const std::string path = StringField(payload, "path");
    struct CookieDeleteFetch {
      FlMethodCall* call;
      std::string name;
      std::string domain;
      std::string path;
      /// Borrowed: the in-flight operation holds its own reference.
      GCancellable* cancellable;
    };
    auto* context = new CookieDeleteFetch{
        static_cast<FlMethodCall*>(g_object_ref(call)), name, domain,
        path, cancellable};
    webkit_cookie_manager_get_all_cookies(
        CookieManagerOf(web), cancellable,
        [](GObject* source, GAsyncResult* result, gpointer data) {
          auto* context = static_cast<CookieDeleteFetch*>(data);
          GError* error = nullptr;
          GList* cookies = webkit_cookie_manager_get_all_cookies_finish(
              WEBKIT_COOKIE_MANAGER(source), result, &error);
          if (error != nullptr) {
            if (g_error_matches(error, G_IO_ERROR, G_IO_ERROR_CANCELLED)) {
              ReplyDisposed(context->call);
            } else {
              ReplyError(context->call, "storage", error->message);
            }
            g_error_free(error);
            g_object_unref(context->call);
            delete context;
            return;
          }
          auto* batch = new CookieDeleteBatch{
              static_cast<FlMethodCall*>(g_object_ref(context->call)), 0};
          for (GList* item = cookies; item != nullptr; item = item->next) {
            auto* cookie = static_cast<SoupCookie*>(item->data);
            const gchar* cookie_name = soup_cookie_get_name(cookie);
            const gchar* cookie_domain = soup_cookie_get_domain(cookie);
            const gchar* cookie_path = soup_cookie_get_path(cookie);
            const bool name_match =
                cookie_name != nullptr && context->name == cookie_name;
            const bool domain_match =
                context->domain.empty() ||
                (cookie_domain != nullptr && context->domain == cookie_domain);
            const bool path_match =
                context->path.empty() ||
                (cookie_path != nullptr && context->path == cookie_path);
            if (!(name_match && domain_match && path_match)) continue;
            batch->remaining++;
            SoupCookie* copied =
                static_cast<SoupCookie*>(soup_cookie_copy(cookie));
            webkit_cookie_manager_delete_cookie(
                WEBKIT_COOKIE_MANAGER(source), copied, context->cancellable,
                FinishDeleteOne, batch);
            // delete_cookie takes no ownership of the cookie: the caller keeps
            // its reference, so the copy is released as soon as the call has
            // queued the operation.
            soup_cookie_free(copied);
          }
          g_list_free_full(cookies,
                           reinterpret_cast<GDestroyNotify>(soup_cookie_free));
          if (batch->remaining == 0) {
            ReplyTake(batch->call, fl_value_new_null());
            g_object_unref(batch->call);
            delete batch;
          }
          g_object_unref(context->call);
          delete context;
        },
        context);
    return true;
  }
  if (op == "clearCookies") {
    struct ClearCall {
      FlMethodCall* call;
    };
    auto* context =
        new ClearCall{static_cast<FlMethodCall*>(g_object_ref(call))};
    webkit_website_data_manager_clear(
        webkit_web_context_get_website_data_manager(
            webkit_web_view_get_context(web)),
        WEBKIT_WEBSITE_DATA_COOKIES, 0, cancellable,
        [](GObject* source, GAsyncResult* result, gpointer data) {
          ClearCall* context = static_cast<ClearCall*>(data);
          GError* error = nullptr;
          gboolean ok = webkit_website_data_manager_clear_finish(
              WEBKIT_WEBSITE_DATA_MANAGER(source), result, &error);
          if (error != nullptr) {
            if (g_error_matches(error, G_IO_ERROR, G_IO_ERROR_CANCELLED)) {
              ReplyDisposed(context->call);
            } else {
              ReplyError(context->call, "storage", error->message);
            }
            g_error_free(error);
          } else if (!ok) {
            ReplyError(context->call, "storage",
                       "The cookie store refused the clear");
          } else {
            ReplyTake(context->call, fl_value_new_null());
          }
          g_object_unref(context->call);
          delete context;
        },
        context);
    return true;
  }
  return false;
}

}  // namespace zuraffa_webview
