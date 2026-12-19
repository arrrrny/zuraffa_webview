#include "webview_json_utils.h"

#include <cctype>
#include <cstdlib>

namespace zuraffa_webview {

// ---------------------------------------------------------------------------
// Envelope replies
// ---------------------------------------------------------------------------

void ReplyTake(FlMethodCall* call, FlValue* value) {
  g_autoptr(FlValue) reply = fl_value_new_map();
  fl_value_set_string_take(reply, "ok", fl_value_new_bool(TRUE));
  fl_value_set_string_take(reply, "value",
                          value != nullptr ? value : fl_value_new_null());
  fl_method_call_respond_success(call, reply, nullptr);
}

void ReplyError(FlMethodCall* call, const gchar* code, const gchar* message) {
  g_autoptr(FlValue) reply = fl_value_new_map();
  fl_value_set_string_take(reply, "ok", fl_value_new_bool(FALSE));
  fl_value_set_string_take(reply, "code", fl_value_new_string(code));
  fl_value_set_string_take(reply, "message", fl_value_new_string(message));
  fl_method_call_respond_success(call, reply, nullptr);
}

void ReplyDisposed(FlMethodCall* call) {
  ReplyError(call, "disposed", "Unknown WebView");
}

// ---------------------------------------------------------------------------
// FlValue reading
// ---------------------------------------------------------------------------

FlValue* MapField(FlValue* map, const gchar* key) {
  if (map == nullptr || fl_value_get_type(map) != FL_VALUE_TYPE_MAP) {
    return nullptr;
  }
  FlValue* value = fl_value_lookup_string(map, key);
  if (value == nullptr || fl_value_get_type(value) != FL_VALUE_TYPE_MAP) {
    return nullptr;
  }
  return value;
}

std::string StringField(FlValue* map, const gchar* key) {
  if (map == nullptr || fl_value_get_type(map) != FL_VALUE_TYPE_MAP) {
    return std::string();
  }
  FlValue* value = fl_value_lookup_string(map, key);
  if (value == nullptr || fl_value_get_type(value) != FL_VALUE_TYPE_STRING) {
    return std::string();
  }
  return std::string(fl_value_get_string(value));
}

bool BoolField(FlValue* map, const gchar* key, bool fallback) {
  if (map == nullptr || fl_value_get_type(map) != FL_VALUE_TYPE_MAP) {
    return fallback;
  }
  FlValue* value = fl_value_lookup_string(map, key);
  if (value == nullptr || fl_value_get_type(value) != FL_VALUE_TYPE_BOOL) {
    return fallback;
  }
  return fl_value_get_bool(value) != FALSE;
}

int64_t IntField(FlValue* map, const gchar* key, int64_t fallback) {
  if (map == nullptr || fl_value_get_type(map) != FL_VALUE_TYPE_MAP) {
    return fallback;
  }
  FlValue* value = fl_value_lookup_string(map, key);
  if (value == nullptr || fl_value_get_type(value) != FL_VALUE_TYPE_INT) {
    return fallback;
  }
  return fl_value_get_int(value);
}

std::vector<std::string> StringListField(FlValue* map, const gchar* key) {
  std::vector<std::string> out;
  if (map == nullptr || fl_value_get_type(map) != FL_VALUE_TYPE_MAP) {
    return out;
  }
  FlValue* value = fl_value_lookup_string(map, key);
  if (value == nullptr || fl_value_get_type(value) != FL_VALUE_TYPE_LIST) {
    return out;
  }
  for (size_t index = 0; index < fl_value_get_length(value); index++) {
    FlValue* item = fl_value_get_list_value(value, index);
    if (item != nullptr && fl_value_get_type(item) == FL_VALUE_TYPE_STRING) {
      out.push_back(fl_value_get_string(item));
    }
  }
  return out;
}

// ---------------------------------------------------------------------------
// A minimal JSON field reader for the settings payload
// ---------------------------------------------------------------------------

namespace {

size_t SkipJsonWhitespace(const std::string& json, size_t pos) {
  while (pos < json.size() &&
         std::isspace(static_cast<unsigned char>(json[pos]))) {
    pos++;
  }
  return pos;
}

/// The position just past the JSON string starting at [pos] (a quote).
size_t SkipJsonString(const std::string& json, size_t pos) {
  if (pos >= json.size() || json[pos] != '"') return std::string::npos;
  size_t index = pos + 1;
  while (index < json.size()) {
    if (json[index] == '\\') {
      index += 2;
      continue;
    }
    if (json[index] == '"') return index + 1;
    index++;
  }
  return std::string::npos;
}

/// The position just past the JSON value starting at [pos].
size_t SkipJsonValue(const std::string& json, size_t pos) {
  pos = SkipJsonWhitespace(json, pos);
  if (pos >= json.size()) return std::string::npos;
  if (json[pos] == '"') return SkipJsonString(json, pos);
  if (json[pos] == '{' || json[pos] == '[') {
    const char open = json[pos];
    const char close = open == '{' ? '}' : ']';
    int depth = 0;
    size_t index = pos;
    while (index < json.size()) {
      const char c = json[index];
      if (c == '"') {
        index = SkipJsonString(json, index);
        if (index == std::string::npos) return std::string::npos;
        continue;
      }
      if (c == open) {
        depth++;
      } else if (c == close) {
        depth--;
        if (depth == 0) return index + 1;
      }
      index++;
    }
    return std::string::npos;
  }
  size_t index = pos;
  while (index < json.size() && json[index] != ',' && json[index] != '}' &&
         json[index] != ']' &&
         !std::isspace(static_cast<unsigned char>(json[index]))) {
    index++;
  }
  return index;
}

}  // namespace

std::string JsonToken(const std::string& json, const std::string& key) {
  size_t pos = SkipJsonWhitespace(json, 0);
  if (pos >= json.size() || json[pos] != '{') return std::string();
  pos++;
  while (true) {
    pos = SkipJsonWhitespace(json, pos);
    if (pos >= json.size() || json[pos] == '}') return std::string();
    if (json[pos] != '"') return std::string();
    const size_t key_start = pos;
    const size_t key_end = SkipJsonString(json, pos);
    if (key_end == std::string::npos) return std::string();
    const std::string member_key =
        json.substr(key_start + 1, key_end - key_start - 2);
    pos = SkipJsonWhitespace(json, key_end);
    if (pos >= json.size() || json[pos] != ':') return std::string();
    pos = SkipJsonWhitespace(json, pos + 1);
    const size_t value_end = SkipJsonValue(json, pos);
    if (value_end == std::string::npos) return std::string();
    if (member_key == key) return json.substr(pos, value_end - pos);
    pos = SkipJsonWhitespace(json, value_end);
    if (pos < json.size() && json[pos] == ',') pos++;
  }
}

bool JsonBool(const std::string& json, const std::string& key, bool fallback) {
  const std::string token = JsonToken(json, key);
  if (token == "true") return true;
  if (token == "false") return false;
  return fallback;
}

int64_t JsonInt(const std::string& json, const std::string& key,
                int64_t fallback) {
  const std::string token = JsonToken(json, key);
  if (token.empty()) return fallback;
  char* end = nullptr;
  const long long value = std::strtoll(token.c_str(), &end, 10);
  if (end == token.c_str() || *end != '\0') return fallback;
  return value;
}

namespace {

unsigned int ReadHex4(const std::string& token, size_t at) {
  unsigned int value = 0;
  for (size_t k = 0; k < 4; k++) {
    if (at + k >= token.size()) return 0xFFFFFFFFu;
    const char c = token[at + k];
    value <<= 4;
    if (c >= '0' && c <= '9') {
      value |= static_cast<unsigned int>(c - '0');
    } else if (c >= 'a' && c <= 'f') {
      value |= static_cast<unsigned int>(c - 'a' + 10);
    } else if (c >= 'A' && c <= 'F') {
      value |= static_cast<unsigned int>(c - 'A' + 10);
    } else {
      return 0xFFFFFFFFu;
    }
  }
  return value;
}

void AppendUtf8(std::string* out, unsigned int code) {
  if (code <= 0x7F) {
    *out += static_cast<char>(code);
  } else if (code <= 0x7FF) {
    *out += static_cast<char>(0xC0 | (code >> 6));
    *out += static_cast<char>(0x80 | (code & 0x3F));
  } else if (code <= 0xFFFF) {
    *out += static_cast<char>(0xE0 | (code >> 12));
    *out += static_cast<char>(0x80 | ((code >> 6) & 0x3F));
    *out += static_cast<char>(0x80 | (code & 0x3F));
  } else {
    *out += static_cast<char>(0xF0 | (code >> 18));
    *out += static_cast<char>(0x80 | ((code >> 12) & 0x3F));
    *out += static_cast<char>(0x80 | ((code >> 6) & 0x3F));
    *out += static_cast<char>(0x80 | (code & 0x3F));
  }
}

}  // namespace

std::string JsonUnquote(const std::string& token) {
  if (token.size() < 2 || token.front() != '"' || token.back() != '"') {
    return std::string();
  }
  std::string out;
  for (size_t i = 1; i + 1 < token.size(); i++) {
    if (token[i] != '\\' || i + 2 >= token.size()) {
      out += token[i];
      continue;
    }
    const char next = token[++i];
    switch (next) {
      case 'n':
        out += '\n';
        break;
      case 'r':
        out += '\r';
        break;
      case 't':
        out += '\t';
        break;
      case 'b':
        out += '\b';
        break;
      case 'f':
        out += '\f';
        break;
      case 'u': {
        const unsigned int high = ReadHex4(token, i + 1);
        if (high == 0xFFFFFFFFu) {
          out += 'u';
          break;
        }
        i += 4;
        unsigned int code = high;
        if (high >= 0xD800 && high <= 0xDBFF && i + 6 < token.size() &&
            token[i + 1] == '\\' && token[i + 2] == 'u') {
          const unsigned int low = ReadHex4(token, i + 3);
          if (low >= 0xDC00 && low <= 0xDFFF) {
            code = 0x10000 + ((high - 0xD800) << 10) + (low - 0xDC00);
            i += 6;
          }
        }
        AppendUtf8(&out, code);
        break;
      }
      default:
        out += next;
    }
  }
  return out;
}

std::string JsonString(const std::string& json, const std::string& key) {
  return JsonUnquote(JsonToken(json, key));
}

// ---------------------------------------------------------------------------
// JavaScript literals
// ---------------------------------------------------------------------------

std::string JsString(const std::string& value) {
  static const char kHex[] = "0123456789abcdef";
  std::string out = "\"";
  for (size_t index = 0; index < value.size(); index++) {
    const unsigned char c = static_cast<unsigned char>(value[index]);
    // U+2028 / U+2029 are line terminators in JavaScript source, so the raw
    // UTF-8 sequences (E2 80 A8 / E2 80 A9) must be escaped.
    if (c == 0xE2 && index + 2 < value.size() &&
        static_cast<unsigned char>(value[index + 1]) == 0x80 &&
        (static_cast<unsigned char>(value[index + 2]) == 0xA8 ||
         static_cast<unsigned char>(value[index + 2]) == 0xA9)) {
      out += static_cast<unsigned char>(value[index + 2]) == 0xA8
                 ? "\\u2028"
                 : "\\u2029";
      index += 2;
      continue;
    }
    switch (c) {
      case '\\':
        out += "\\\\";
        break;
      case '"':
        out += "\\\"";
        break;
      case '\n':
        out += "\\n";
        break;
      case '\r':
        out += "\\r";
        break;
      case '\t':
        out += "\\t";
        break;
      case '<':
        out += "\\u003c";
        break;
      case '>':
        out += "\\u003e";
        break;
      default:
        if (c < 0x20) {
          out += "\\u00";
          out += kHex[(c >> 4) & 0xF];
          out += kHex[c & 0xF];
        } else {
          out += static_cast<char>(c);
        }
    }
  }
  out += "\"";
  return out;
}

const gchar* StoreFor(const std::string& area) {
  return area == "session" ? "sessionStorage" : "localStorage";
}

}  // namespace zuraffa_webview
