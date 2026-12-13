import 'dart:convert';

import '../../domain/entities/java_script_result/java_script_result.dart';

/// Converts one value returned by the platform's JavaScript engine into the
/// typed [JavaScriptResult] union (FR-013, FR-014).
///
/// JSON containers are carried as canonical JSON strings so the value survives
/// the platform boundary unchanged; a value the boundary cannot represent is a
/// typed exception, never a silent drop.
JavaScriptResult mapJavaScriptResult(Object? value) {
  if (value == null) return const JavaScriptNull();
  if (value is String) return JavaScriptString.fromTrusted(value: value);
  if (value is bool) return JavaScriptBoolean.fromTrusted(value: value);
  if (value is num) {
    return JavaScriptNumber.fromTrusted(value: value.toDouble());
  }
  if (value is List) {
    return _encode(
      value,
      (json) => JavaScriptList.fromTrusted(valuesJson: json),
    );
  }
  if (value is Map) {
    if (value['__zuraffaException'] == true) {
      final message = value['message'];
      final stack = value['stack'];
      return JavaScriptException.fromTrusted(
        message: message is String ? message : 'JavaScript exception',
        stack: stack is String ? stack : null,
      );
    }
    return _encode(value, (json) => JavaScriptMap.fromTrusted(valueJson: json));
  }
  return JavaScriptException.fromTrusted(
    message: 'Unsupported JavaScript value: ${value.runtimeType}',
    stack: null,
  );
}

JavaScriptResult _encode(
  Object value,
  JavaScriptResult Function(String json) onEncoded,
) {
  try {
    return onEncoded(jsonEncode(value));
  } on JsonUnsupportedObjectError catch (error) {
    return JavaScriptException.fromTrusted(
      message: 'Unencodable JavaScript value: $error',
      stack: null,
    );
  }
}
