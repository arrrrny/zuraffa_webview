import AuthenticationServices
import LocalAuthentication
import UIKit

/// The platform-authenticator capability of this device.
///
/// The answer comes from what the device can authenticate with (biometry, or
/// the device passcode), never from the presence of a window: a headless view
/// reports the same platform truth as an embedded one. A ceremony that needs
/// an interactive anchor is refused separately, at request time.
enum PasskeyPlatform {
  /// Mirrors `PublicKeyCredential.isUserVerifyingPlatformAuthenticatorAvailable()`.
  static var isUserVerifyingPlatformAuthenticatorAvailable: Bool {
    let context = LAContext()
    var error: NSError?
    if context.canEvaluatePolicy(
      .deviceOwnerAuthenticationWithBiometrics, error: &error)
    {
      return true
    }
    return context.canEvaluatePolicy(.deviceOwnerAuthentication, error: &error)
  }

  /// Whether a ceremony can show its sheet right now.
  ///
  /// Headless and offscreen views have no anchor, and a background app cannot
  /// present one: those requests are answered with a typed `notInteractive`
  /// failure instead of leaving the page waiting forever.
  static func canPresentCeremony(anchor: ASPresentationAnchor?) -> Bool {
    guard let window = anchor, !window.isHidden else { return false }
    return UIApplication.shared.applicationState == .active
  }
}

/// A typed passkey ceremony failure travelling back to the page.
struct PasskeyCeremonyFailure {
  let code: String
  let message: String
}

/// Runs one WebAuthn create/get ceremony through `ASAuthorizationController`.
///
/// This class owns a Darwin ceremony end to end: every path (success, user
/// cancellation, WebKit failure, a view that went away, the safety timeout)
/// ends in exactly one completion on the main queue, so the page promise is
/// never left hanging.
final class PasskeyCeremony: NSObject, ASAuthorizationControllerDelegate,
  ASAuthorizationControllerPresentationContextProviding
{
  typealias Completion = (Result<String, PasskeyCeremonyFailure>) -> Void

  /// A safety net, not a user-facing deadline: unlocking a device and
  /// choosing a credential can legitimately take minutes.
  static let timeout: TimeInterval = 300

  private struct User {
    let id: Data
    let name: String
    let displayName: String
  }

  private let kind: String
  private let relyingParty: String
  private let challenge: String
  private let userJson: String?
  private let anchor: ASPresentationAnchor
  private let completion: Completion
  private var controller: ASAuthorizationController?
  private var timeoutWork: DispatchWorkItem?
  private var finished = false

  init(
    kind: String, relyingParty: String, challenge: String, userJson: String?,
    anchor: ASPresentationAnchor, completion: @escaping Completion
  ) {
    self.kind = kind
    self.relyingParty = relyingParty
    self.challenge = challenge
    self.userJson = userJson
    self.anchor = anchor
    self.completion = completion
  }

  /// Starts the system ceremony. Returns immediately; the completion decides
  /// the page's fate.
  func begin() {
    guard !finished else { return }
    guard let challengeData = Self.data(base64URL: challenge) else {
      finish(
        .failure(
          PasskeyCeremonyFailure(
            code: "invalidRequest",
            message: "The challenge is not valid base64url")))
      return
    }
    let provider = ASAuthorizationPlatformPublicKeyCredentialProvider(
      relyingPartyIdentifier: relyingParty)
    let request: ASAuthorizationRequest
    if kind == "create" {
      guard let user = Self.user(userJson), !user.id.isEmpty else {
        finish(
          .failure(
            PasskeyCeremonyFailure(
              code: "invalidRequest", message: "The user is malformed")))
        return
      }
      request = provider.createCredentialRegistrationRequest(
        challenge: challengeData, name: user.name, userID: user.id)
    } else {
      // The assertion request carries the relying party; registration derives
      // it from the host app's associated domains, which WebKit validates.
      let assertion = provider.createCredentialAssertionRequest(
        challenge: challengeData)
      assertion.relyingPartyIdentifier = relyingParty
      request = assertion
    }
    let controller = ASAuthorizationController(
      authorizationRequests: [request])
    controller.delegate = self
    controller.presentationContextProvider = self
    self.controller = controller
    let work = DispatchWorkItem { [weak self] in
      self?.finish(
        .failure(
          PasskeyCeremonyFailure(
            code: "timeout", message: "The passkey ceremony timed out")))
    }
    timeoutWork = work
    DispatchQueue.main.asyncAfter(deadline: .now() + Self.timeout, execute: work)
    controller.performRequests()
  }

  /// Ends the ceremony from the host side: the view went away, or the app
  /// answered before the platform did.
  func cancel(_ failure: PasskeyCeremonyFailure) {
    finish(.failure(failure))
  }

  private func finish(_ result: Result<String, PasskeyCeremonyFailure>) {
    guard !finished else { return }
    finished = true
    timeoutWork?.cancel()
    timeoutWork = nil
    controller?.cancel()
    controller = nil
    completion(result)
  }

  // MARK: ASAuthorizationControllerDelegate

  func authorizationController(
    controller: ASAuthorizationController,
    didCompleteWithAuthorization authorization: ASAuthorization
  ) {
    let json: String?
    switch authorization.credential {
    case let registration as ASAuthorizationPlatformPublicKeyCredentialRegistration:
      json = Self.registrationJson(registration)
    case let assertion as ASAuthorizationPlatformPublicKeyCredentialAssertion:
      json = Self.assertionJson(assertion)
    default:
      finish(
        .failure(
          PasskeyCeremonyFailure(
            code: "unsupportedCredential",
            message: "The platform returned an unsupported credential")))
      return
    }
    guard let json = json else {
      finish(
        .failure(
          PasskeyCeremonyFailure(
            code: "serializationFailed",
            message: "The credential could not be encoded")))
      return
    }
    finish(.success(json))
  }

  func authorizationController(
    controller: ASAuthorizationController,
    didCompleteWithError error: Error
  ) {
    if let authorizationError = error as? ASAuthorizationError {
      switch authorizationError.code {
      case .canceled:
        finish(
          .failure(
            PasskeyCeremonyFailure(
              code: "cancelled", message: "The user cancelled")))
      case .notInteractive:
        finish(
          .failure(
            PasskeyCeremonyFailure(
              code: "notInteractive",
              message:
                "The passkey ceremony needs an active foreground window")))
      case .notHandled:
        finish(
          .failure(
            PasskeyCeremonyFailure(
              code: "notHandled",
              message: "The passkey ceremony was not handled")))
      case .invalidResponse:
        finish(
          .failure(
            PasskeyCeremonyFailure(
              code: "invalidResponse",
              message: "The passkey ceremony returned an invalid response")))
      default:
        finish(
          .failure(
            PasskeyCeremonyFailure(
              code: "failed", message: authorizationError.localizedDescription)))
      }
      return
    }
    finish(
      .failure(
        PasskeyCeremonyFailure(
          code: "failed", message: error.localizedDescription)))
  }

  // MARK: ASAuthorizationControllerPresentationContextProviding

  func presentationAnchor(for controller: ASAuthorizationController)
    -> ASPresentationAnchor
  {
    anchor
  }

  // MARK: Credential encoding

  private static func registrationJson(
    _ registration: ASAuthorizationPlatformPublicKeyCredentialRegistration
  ) -> String? {
    let credentialId = base64URL(registration.credentialID)
    var response: [String: Any] = [
      "clientDataJSON": base64URL(registration.rawClientDataJSON),
      "transports": ["internal"],
      "publicKeyAlgorithm": -7,
    ]
    if let attestation = registration.rawAttestationObject {
      response["attestationObject"] = base64URL(attestation)
    }
    return credentialJson([
      "id": credentialId,
      "rawId": credentialId,
      "type": "public-key",
      "authenticatorAttachment": "platform",
      "response": response,
    ])
  }

  private static func assertionJson(
    _ assertion: ASAuthorizationPlatformPublicKeyCredentialAssertion
  ) -> String? {
    let credentialId = base64URL(assertion.credentialID)
    var response: [String: Any] = [
      "clientDataJSON": base64URL(assertion.rawClientDataJSON),
      "authenticatorData": base64URL(assertion.rawAuthenticatorData),
      "signature": base64URL(assertion.signature),
    ]
    if let userHandle = assertion.userID {
      response["userHandle"] = base64URL(userHandle)
    }
    return credentialJson([
      "id": credentialId,
      "rawId": credentialId,
      "type": "public-key",
      "authenticatorAttachment": "platform",
      "response": response,
    ])
  }

  private static func credentialJson(_ object: [String: Any]) -> String? {
    guard JSONSerialization.isValidJSONObject(object),
      let data = try? JSONSerialization.data(withJSONObject: object),
      let text = String(data: data, encoding: .utf8)
    else { return nil }
    return text
  }

  private static func user(_ json: String?) -> User? {
    guard let text = json, let data = text.data(using: .utf8) else { return nil }
    guard
      let object = (try? JSONSerialization.jsonObject(with: data))
        as? [String: Any]
    else { return nil }
    guard let idObject = object["id"] as? [String: Any],
      let encoded = idObject["__buffer"] as? String,
      let id = self.data(base64URL: encoded)
    else { return nil }
    return User(
      id: id,
      name: object["name"] as? String ?? "user",
      displayName: object["displayName"] as? String ?? "")
  }

  private static func base64URL(_ data: Data) -> String {
    data.base64EncodedString()
      .replacingOccurrences(of: "+", with: "-")
      .replacingOccurrences(of: "/", with: "_")
      .replacingOccurrences(of: "=", with: "")
  }

  private static func data(base64URL value: String) -> Data? {
    var text =
      value.replacingOccurrences(of: "-", with: "+")
      .replacingOccurrences(of: "_", with: "/")
    while text.count % 4 != 0 { text += "=" }
    return Data(base64Encoded: text)
  }
}
