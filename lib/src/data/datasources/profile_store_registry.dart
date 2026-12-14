/// Resolves the platform data-store key of a browser profile.
///
/// Named profiles keep their name as the key, so a platform's persistent store
/// finds the same data after a process restart (FR-007). Incognito profiles get
/// a per-process ephemeral key: every view of one incognito profile in this
/// process shares it, and a restart gets a fresh one, so nothing persists
/// (FR-008).
final class ProfileStoreRegistry {
  ProfileStoreRegistry({String? processNonce})
    : _processNonce = processNonce ?? _newProcessNonce();

  /// The registry the process-wide adapters share.
  static final ProfileStoreRegistry shared = ProfileStoreRegistry();

  static int _nonceCounter = 0;

  final String _processNonce;
  final Map<String, String> _incognitoKeys = <String, String>{};

  /// The data-store key of [profileId].
  ///
  /// Throws [ArgumentError] when [profileId] is empty: a profile with no name
  /// cannot be isolated from any other.
  String storeKey(String profileId, {bool incognito = false}) {
    if (profileId.isEmpty) {
      throw ArgumentError.value(profileId, 'profileId', 'must not be empty');
    }
    if (!incognito) return profileId;
    return _incognitoKeys.putIfAbsent(
      profileId,
      () => 'incognito:$profileId:$_processNonce',
    );
  }

  /// A nonce that differs per process and per registry instance.
  static String _newProcessNonce() =>
      '${DateTime.now().microsecondsSinceEpoch.toRadixString(36)}-'
      '${_nonceCounter++}';
}
