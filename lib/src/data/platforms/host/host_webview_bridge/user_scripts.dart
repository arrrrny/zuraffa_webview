part of '../../host_webview_adapter.dart';

/// User-script lifecycle on the host bridge: adding, removing and listing
/// individual scripts and whole script groups, including group rollback when a
/// member fails to install.
extension _UserScriptBridge on HostWebViewAdapter {
  Future<Result<void, AppFailure>> _addUserScriptImpl(
    String webViewId,
    UserScript script,
  ) async {
    if (!_supports('addUserScript')) {
      return Result.err(_unsupportedFailure('addUserScript'));
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    if (script.source.trim().isEmpty) {
      return Result.err(_invalidRequest('a user script needs a source'));
    }
    final registry = _userScripts[webViewId] ??= <String, UserScript>{};
    if (registry.containsKey(script.id)) {
      return Result.err(
        AppFailure.conflict(
          message: 'A script with id ${script.id} is already injected',
          code: 'webview.conflict',
        ),
      );
    }
    registry[script.id] = script;
    return _host.addUserScript(webViewId, script);
  }

  Future<Result<void, AppFailure>> _removeUserScriptImpl(
    String webViewId,
    String scriptId,
  ) async {
    if (!_supports('removeUserScript')) {
      return Result.err(_unsupportedFailure('removeUserScript'));
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    _userScripts[webViewId]?.remove(scriptId);
    return _host.removeUserScript(webViewId, scriptId);
  }

  Future<Result<List<UserScript>, AppFailure>> _userScriptsImpl(
    String webViewId,
  ) async {
    if (!_supports('userScripts')) {
      return Result.err(_unsupportedFailure('userScripts'));
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    return Result.ok(
      List<UserScript>.unmodifiable(
        (_userScripts[webViewId] ?? const <String, UserScript>{}).values,
      ),
    );
  }

  Future<Result<void, AppFailure>> _addUserScriptGroupImpl(
    String webViewId,
    UserScriptGroup group,
  ) async {
    if (!_supports('addUserScriptGroup')) {
      return Future.value(
        Result.err(_unsupportedFailure('addUserScriptGroup')),
      );
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    final groups = _scriptGroups[webViewId] ??= <String, List<String>>{};
    if (groups.containsKey(group.id)) {
      return Result.err(
        AppFailure.conflict(
          message: 'A script group with id ${group.id} is already injected',
          code: 'webview.conflict',
        ),
      );
    }
    final installed = <String>[];
    Future<Result<void, AppFailure>> install(
      InjectionContent content,
      int index, {
      required bool style,
    }) async {
      final resolved = await _injection.resolve(content);
      if (resolved.isErr) return Result.err(resolved.errorOrNull!);
      final id = '${group.id}:${style ? 'css' : 'js'}:$index';
      final added = await addUserScript(
        webViewId,
        UserScript.fromTrusted(
          id: id,
          source: style
              ? composeStyleInjection(resolved.valueOrNull!)
              : resolved.valueOrNull!,
          injectionTime: group.injectionTime,
          allowList: const <String>[],
          blockList: const <String>[],
          forMainFrameOnly: group.forMainFrameOnly,
        ),
      );
      if (added.isOk) installed.add(id);
      return added;
    }

    for (var index = 0; index < group.scripts.length; index++) {
      final result = await install(group.scripts[index], index, style: false);
      if (result.isErr) {
        final remaining = await _rollbackGroup(webViewId, installed);
        if (remaining.isNotEmpty) groups[group.id] = remaining;
        return result;
      }
    }
    for (var index = 0; index < group.styles.length; index++) {
      final result = await install(group.styles[index], index, style: true);
      if (result.isErr) {
        final remaining = await _rollbackGroup(webViewId, installed);
        if (remaining.isNotEmpty) groups[group.id] = remaining;
        return result;
      }
    }
    groups[group.id] = installed;
    return Result.ok(null);
  }

  /// Removes [installed] and returns the ids that could not be removed, so
  /// the caller can keep them reachable through their group id.
  Future<List<String>> _rollbackGroup(
    String webViewId,
    List<String> installed,
  ) async {
    final remaining = <String>[];
    for (final id in installed) {
      final removed = await removeUserScript(webViewId, id);
      if (removed.isErr) remaining.add(id);
    }
    return remaining;
  }

  Future<Result<void, AppFailure>> _removeUserScriptGroupImpl(
    String webViewId,
    String groupId,
  ) async {
    if (!_supports('removeUserScriptGroup')) {
      return Future.value(
        Result.err(_unsupportedFailure('removeUserScriptGroup')),
      );
    }
    final problem = _unavailableFailure(webViewId);
    if (problem != null) return Result.err(problem);
    final groups = _scriptGroups[webViewId];
    final ids = groups?[groupId];
    if (ids == null) {
      return Result.err(
        AppFailure.notFound(
          message: 'No script group named $groupId',
          code: 'webview.notFound',
        ),
      );
    }
    final remaining = <String>[];
    AppFailure? failure;
    for (final id in ids) {
      final removed = await removeUserScript(webViewId, id);
      if (removed.isErr) {
        remaining.add(id);
        failure ??= removed.errorOrNull;
      }
    }
    if (remaining.isEmpty) {
      groups?.remove(groupId);
    } else {
      // Keep the members that are still injected natively reachable.
      groups?[groupId] = remaining;
    }
    return failure == null ? Result.ok(null) : Result.err(failure);
  }
}
