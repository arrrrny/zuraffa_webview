import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_core/zuraffa_core.dart';

import '../../domain/entities/profile_store_entry/profile_store_entry.dart';
import '../../domain/ports/profile_store_key_resolver.dart';

/// Resolves the platform data-store key of a browser profile.
///
/// Named profiles keep their name as the key, so a platform's persistent store
/// finds the same data after a process restart (FR-007). Incognito profiles get
/// a per-process ephemeral key: every view of one incognito profile in this
/// process shares it, and a restart gets a fresh one, so nothing persists
/// (FR-008).
///
/// The ephemeral keys live in a [ZfaStore] keyed by profile id, not in a
/// hand-rolled map: the store owns the normalized row and its principal key.
final class ProfileStoreRegistry implements ProfileStoreKeyResolver {
  ProfileStoreRegistry({String? processNonce})
    : _processNonce = processNonce ?? _newProcessNonce(),
      _store = ZfaStore(
        registry: ZfaTypeRegistry(<ZorphyEntityDescriptor>[
          ProfileStoreEntry.descriptor,
        ]),
      );

  /// The registry the process-wide adapters share.
  static final ProfileStoreRegistry shared = ProfileStoreRegistry();

  static int _nonceCounter = 0;

  final String _processNonce;
  final ZfaStore _store;

  /// The data-store key of [profileId].
  ///
  /// Throws [ArgumentError] when [profileId] is empty: a profile with no name
  /// cannot be isolated from any other.
  @override
  String storeKey(String profileId, {bool incognito = false}) {
    if (profileId.isEmpty) {
      throw ArgumentError.value(profileId, 'profileId', 'must not be empty');
    }
    if (!incognito) return profileId;
    final existing = _store.read(ProfileStoreEntry.descriptor, profileId);
    if (existing != null) return existing.storeKey;
    final storeKey = 'incognito:$profileId:$_processNonce';
    _store.upsert(
      ProfileStoreEntry.descriptor,
      ProfileStoreEntry.fromTrusted(profileId: profileId, storeKey: storeKey),
    );
    return storeKey;
  }

  /// A nonce that differs per process and per registry instance.
  static String _newProcessNonce() =>
      '${DateTime.now().microsecondsSinceEpoch.toRadixString(36)}-'
      '${_nonceCounter++}';
}
