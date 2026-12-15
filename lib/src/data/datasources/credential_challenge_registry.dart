import 'package:zorphy_annotation/zorphy_annotation.dart';
import 'package:zuraffa_core/zuraffa_core.dart';

import '../../domain/entities/pending_credential/pending_credential.dart';

/// Tracks the credential challenges a WebView has waiting for the app's
/// answer, on a [ZfaStore] instead of hand-rolled maps.
///
/// Two families share the store: [authFamily] rows are HTTP-auth, client
/// certificate, trust and SSL challenges keyed by their challenge id and
/// carrying the challenge kind; [passkeyFamily] rows are WebAuthn requests
/// keyed by their request id. The declared `[webViewId, family]` index is what
/// makes "every pending row of this view and family" one indexed lookup
/// instead of a walk of nested maps.
final class CredentialChallengeRegistry {
  /// Creates a registry over [store], or over a private store carrying
  /// [PendingCredential]'s descriptor when none is adopted.
  CredentialChallengeRegistry({ZfaStore? store})
    : _store =
          store ??
          ZfaStore(
            registry: ZfaTypeRegistry(<ZorphyEntityDescriptor>[
              PendingCredential.descriptor,
            ]),
          );

  /// The family of HTTP-auth and certificate challenges.
  static const String authFamily = 'auth';

  /// The family of WebAuthn passkey requests.
  static const String passkeyFamily = 'passkey';

  final ZfaStore _store;

  /// The store holding the pending challenges.
  ZfaStore get store => _store;

  /// Records [challengeId] as answerable for [webViewId] under [family] and
  /// [kind].
  ///
  /// Returns whether it is new: an id already waiting is a duplicate and is
  /// dropped (FR-010). A challenge with no id or no kind is refused: no
  /// consumer could answer a row it cannot name.
  bool track(String webViewId, String family, String challengeId, String kind) {
    if (challengeId.isEmpty || kind.isEmpty) return false;
    final key = _key(webViewId, family, challengeId);
    if (_store.read(PendingCredential.descriptor, key) != null) return false;
    _store.upsert(
      PendingCredential.descriptor,
      PendingCredential.fromTrusted(
        webViewId: webViewId,
        family: family,
        challengeId: challengeId,
        kind: kind,
      ),
    );
    return true;
  }

  /// The kind [challengeId] waits under, or null when it is not pending.
  String? kindOf(String webViewId, String family, String challengeId) => _store
      .read(PendingCredential.descriptor, _key(webViewId, family, challengeId))
      ?.kind;

  /// Whether [challengeId] is pending for [webViewId] in [family].
  bool contains(String webViewId, String family, String challengeId) =>
      kindOf(webViewId, family, challengeId) != null;

  /// Drops [challengeId], reporting whether it was pending.
  bool remove(String webViewId, String family, String challengeId) =>
      _store.delete(
        PendingCredential.descriptor,
        _key(webViewId, family, challengeId),
      );

  /// Every pending row of [webViewId] in [family], in arrival order.
  List<PendingCredential> pendingOf(String webViewId, String family) => _store
      .query(PendingCredential.descriptor)
      .where(
        PendingCredentialFields.webViewId
            .equals(webViewId)
            .and(PendingCredentialFields.family.equals(family)),
      )
      .all();

  /// Takes every auth challenge of [webViewId] out of the store, in arrival
  /// order, so the caller can answer each exactly once (FR-008).
  List<PendingCredential> drainAuth(String webViewId) {
    final rows = pendingOf(webViewId, authFamily);
    for (final row in rows) {
      _store.delete(
        PendingCredential.descriptor,
        PendingCredential.descriptor.zfaPrincipalKeyOf(row),
      );
    }
    return rows;
  }

  /// Drops every pending row of [webViewId] in [family].
  void clearFamily(String webViewId, String family) {
    for (final row in pendingOf(webViewId, family)) {
      _store.delete(
        PendingCredential.descriptor,
        PendingCredential.descriptor.zfaPrincipalKeyOf(row),
      );
    }
  }

  /// The components map that is [PendingCredential]'s principal key.
  static Map<String, Object?> _key(
    String webViewId,
    String family,
    String challengeId,
  ) => <String, Object?>{
    'webViewId': webViewId,
    'family': family,
    'challengeId': challengeId,
  };
}
