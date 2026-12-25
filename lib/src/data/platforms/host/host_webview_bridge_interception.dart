part of '../host_webview_adapter.dart';

/// The bridge runtime attachment, interception rules and the JSON/size
/// validation the bridge and the evaluation paths share.
extension _HostWebViewInterception on HostWebViewAdapter {
  /// Parses [raw] as a JSON object, or null when it is anything else.
  Map<String, Object?>? _jsonObjectOf(String raw) {
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map) return decoded.cast<String, Object?>();
    } on FormatException {
      return null;
    }
    return null;
  }

  /// The UTF-8 size of [value]'s JSON form, or null when it is not encodable.
  int? _jsonSize(Object? value) {
    try {
      return utf8.encode(jsonEncode(value)).length;
    } on Object {
      return null;
    }
  }

  /// Serves the page bridge for [id] when the resolved settings enable it.
  void _attachBridge(String id, String settingsJson) {
    final settings = (jsonDecode(settingsJson) as Map).cast<String, Object?>();
    if (settings['bridgeEnabled'] != true) return;
    final origins = (settings['bridgeAllowedOrigins'] as List? ?? const [])
        .whereType<String>()
        .toList(growable: false);
    final protocol = BridgeProtocol(allowedOrigins: origins);
    _bridgeProtocols[id] = protocol;
    _bridges[id] = BridgeRuntime(host: _host, webViewId: id, protocol: protocol)
      ..attach();
  }

  Future<Result<void, AppFailure>> _setInterceptionRulesImpl(
    String webViewId,
    List<InterceptionRule> rules,
  ) async {
    if (!_supports('setInterceptionRules')) {
      return Result.err(_unsupportedFailure('setInterceptionRules'));
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    final ids = <String>{};
    for (final rule in rules) {
      if (!ids.add(rule.id)) {
        return Result.err(
          AppFailure.conflict(
            message: 'Duplicate interception rule ${rule.id}',
            code: 'webview.conflict',
          ),
        );
      }
      final action = rule.action;
      if (action is Redirect && Uri.tryParse(action.uri) == null) {
        return Result.err(
          _invalidRequest('a redirect rule has an invalid URI'),
        );
      }
    }
    _interceptors[webViewId] = InterceptionEvaluator(
      rules: rules,
      enabled: rules.isNotEmpty,
    );
    return Result.ok(null);
  }

  bool _isJson(String raw) {
    try {
      jsonDecode(raw);
      return true;
    } on FormatException {
      return false;
    }
  }
}
