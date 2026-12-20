# Passkeys on Darwin (macOS and iOS)

The Darwin hosts serve WebAuthn through a page shim plus a reply-based
message channel. `webAuthenticationSupport` decides who owns a request:

| Value | Owner | Behavior |
| --- | --- | --- |
| `NONE` (default) | The app | The request is emitted as `passkeyRequested`; the app answers with `respondToPasskey`. |
| `FOR_APP` | The app | Same transport as `NONE`: the app owns the ceremony for its associated domains. |
| `FOR_BROWSER` | The plugin | `PasskeyCeremony` runs `ASAuthorizationController` in the host and answers the page itself. |

The setting is creation-only. When it is absent the host behaves as `NONE`, so
existing consumers keep the transport contract of #22 and #86.

## Availability probe

`PublicKeyCredential.isUserVerifyingPlatformAuthenticatorAvailable()` is
answered by `PasskeyPlatform` from the device's authentication capability
(biometry, else the device passcode via `LAContext`), never from the presence
of a window. A headless view reports the same platform truth as an embedded
one.

## Ceremony ownership (`FOR_BROWSER`)

`PasskeyCeremony` owns one create or get ceremony:

- create uses `createCredentialRegistrationRequest(challenge:name:userID:)`;
- get uses `createCredentialAssertionRequest(challenge:)` with the page's
  relying party, so the request targets the site the page actually named;
- registration derives its relying party from the host app's associated
  domains, which WebKit validates;
- the platform credential is encoded into the JSON the shim reconstructs as a
  `PublicKeyCredential`.

Every path ends in exactly one page reply: success, typed failure, user
cancellation (`AbortError` in the page), view disposal (`webview.disposed`), or
the 300-second safety timeout. A `FOR_BROWSER` request whose view has no window
or whose app is not active is answered immediately with `notInteractive`
instead of waiting for a sheet that cannot appear.

The app-delegated transport (`NONE`/`FOR_APP`) keeps its existing contract:
the request stays answerable until the app responds.

## Frames and popups

The passkey shim runs in every frame and the passkey channel is registered
with `addScriptMessageHandlerWithReply`, so the reply is delivered to the frame
that sent the request. A nested iframe is therefore served by the same
implementation as the main frame. An allowed popup inherits the opener's
passkey records, and the shim it shares answers its own requests.

Every ceremony request is gated on the requesting frame's origin: the relying
party must equal that origin's host or be a parent domain of it (the WebAuthn
RP-ID rule), so a cross-origin iframe cannot drive a ceremony for the
embedding site's relying party. The host enforces this because the shim
replaces `navigator.credentials`, where WebKit would otherwise run its own
origin and permissions-policy check.
