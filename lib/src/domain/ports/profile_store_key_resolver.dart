/// Resolves the platform data-store key of a browser profile.
///
/// Named profiles keep their name as the key, so a platform's persistent store
/// finds the same data after a process restart. Incognito profiles get a
/// per-process ephemeral key: every view of one incognito profile in this
/// process shares it, and a restart gets a fresh one, so nothing persists.
abstract interface class ProfileStoreKeyResolver {
  /// The data-store key of [profileId].
  ///
  /// Throws [ArgumentError] when [profileId] is empty: a profile with no name
  /// cannot be isolated from any other.
  String storeKey(String profileId, {bool incognito = false});
}
