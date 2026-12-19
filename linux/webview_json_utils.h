#ifndef FLUTTER_PLUGIN_ZURAFFA_WEBVIEW_WEBVIEW_JSON_UTILS_H_
#define FLUTTER_PLUGIN_ZURAFFA_WEBVIEW_WEBVIEW_JSON_UTILS_H_

#include <flutter_linux/flutter_linux.h>

#include <cstdint>
#include <string>
#include <vector>

namespace zuraffa_webview {

// ---------------------------------------------------------------------------
// Envelope replies
// ---------------------------------------------------------------------------

void ReplyTake(FlMethodCall* call, FlValue* value);

void ReplyError(FlMethodCall* call, const gchar* code, const gchar* message);

void ReplyDisposed(FlMethodCall* call);

// ---------------------------------------------------------------------------
// FlValue reading
// ---------------------------------------------------------------------------

FlValue* MapField(FlValue* map, const gchar* key);

std::string StringField(FlValue* map, const gchar* key);

bool BoolField(FlValue* map, const gchar* key, bool fallback);

int64_t IntField(FlValue* map, const gchar* key, int64_t fallback);

std::vector<std::string> StringListField(FlValue* map, const gchar* key);

// ---------------------------------------------------------------------------
// A minimal JSON field reader for the settings payload
// ---------------------------------------------------------------------------

/// The raw JSON token of [key] in [json], or "" when absent.
std::string JsonToken(const std::string& json, const std::string& key);

bool JsonBool(const std::string& json, const std::string& key, bool fallback);

/// An integer field, or [fallback] when absent or not an integer.
int64_t JsonInt(const std::string& json, const std::string& key,
                int64_t fallback);

/// Decodes a quoted JSON string token, including `\uXXXX` escapes.
std::string JsonUnquote(const std::string& token);

std::string JsonString(const std::string& json, const std::string& key);

// ---------------------------------------------------------------------------
// JavaScript literals
// ---------------------------------------------------------------------------

/// A double-quoted JavaScript string literal.
std::string JsString(const std::string& value);

/// The JavaScript storage object for a port area name.
const gchar* StoreFor(const std::string& area);

}  // namespace zuraffa_webview

#endif  // FLUTTER_PLUGIN_ZURAFFA_WEBVIEW_WEBVIEW_JSON_UTILS_H_
