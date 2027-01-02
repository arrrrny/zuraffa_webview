import Flutter
import WebKit

extension WebViewHost {
  func handleBridgeOp(
    _ op: String, payload: [String: Any],
    result: @escaping FlutterResult
  ) {
    switch op {
    case "sendBridgeMessage":
      guard let webView = view(payload, result),
        let handler = payload["handler"] as? String,
        let payloadJson = payload["payloadJson"] as? String
      else { return }
      let script =
        "window.dispatchEvent(new CustomEvent('zuraffaWebview.reply', {detail: {handler: '\(Self.escape(handler))', reply: \(payloadJson)}}));"
      webView.evaluateJavaScript(script) { _, error in
        if let error = error {
          result([
            "ok": false, "code": "bridge",
            "message": error.localizedDescription,
          ])
        } else {
          result(["ok": true, "value": NSNull()])
        }
      }
    case "addUserScript":
      guard let webView = view(payload, result),
        let script = payload["script"] as? [String: Any],
        let scriptId = script["id"] as? String,
        let source = script["source"] as? String
      else { return }
      let time: WKUserScriptInjectionTime =
        (script["injectionTime"] as? String) == "documentStart"
        ? .atDocumentStart : .atDocumentEnd
      let userScript = WKUserScript(
        source: source, injectionTime: time, forMainFrameOnly: true)
      guard let viewId = self.id(of: webView) else {
        result(Self.ok(NSNull()))
        return
      }
      userScripts[viewId, default: [:]][scriptId] = userScript
      if !(userScriptOrder[viewId] ?? []).contains(scriptId) {
        userScriptOrder[viewId, default: []].append(scriptId)
      }
      webView.configuration.userContentController.addUserScript(userScript)
      result(Self.ok(NSNull()))
    case "removeUserScript":
      guard let webView = view(payload, result),
        let scriptId = payload["scriptId"] as? String,
        let viewId = self.id(of: webView)
      else { return }
      userScripts[viewId]?.removeValue(forKey: scriptId)
      userScriptOrder[viewId]?.removeAll { $0 == scriptId }
      reinstallUserScripts(
        on: webView.configuration.userContentController, viewId: viewId)
      result(Self.ok(NSNull()))
    case "createMessageChannel":
      guard let webView = view(payload, result), let viewId = self.id(of: webView)
      else { return }
      ensureMessageHandler(
        on: webView.configuration.userContentController, viewId: viewId)
      let channelId = "channel-\(nextChannelId)"
      nextChannelId += 1
      messageChannels[viewId, default: []].insert(channelId)
      result(Self.ok(channelId))
    case "postWebMessage":
      guard let webView = view(payload, result), let viewId = self.id(of: webView)
      else { return }
      guard let channelId = payload["channelId"] as? String,
        let dataJson = payload["dataJson"] as? String
      else {
        result(Self.invalid("Missing channel or data"))
        return
      }
      guard messageChannels[viewId]?.contains(channelId) == true else {
        result([
          "ok": false, "code": "channelClosed",
          "message": "The message channel is closed",
        ])
        return
      }
      let script = """
        window.dispatchEvent(new CustomEvent('zuraffaWebview.channelMessage', \
        {detail: {channelId: \(Self.literal(channelId)), \
        dataJson: \(Self.literal(dataJson))}}));
        """
      webView.evaluateJavaScript(script) { _, error in
        if let error = error {
          result([
            "ok": false, "code": "bridge",
            "message": error.localizedDescription,
          ])
        } else {
          result(Self.ok(NSNull()))
        }
      }
    case "closeMessageChannel":
      guard let webView = view(payload, result), let viewId = self.id(of: webView)
      else { return }
      guard let channelId = payload["channelId"] as? String else {
        result(Self.invalid("Missing channel"))
        return
      }
      messageChannels[viewId]?.remove(channelId)
      let script = """
        window.dispatchEvent(new CustomEvent('zuraffaWebview.channelClosed', \
        {detail: {channelId: \(Self.literal(channelId))}}));
        """
      webView.evaluateJavaScript(script) { _, _ in
        result(Self.ok(NSNull()))
      }
    case "setPullToRefresh":
      guard let id = payload["webViewId"] as? String, let webView = webViews[id]
      else {
        result([
          "ok": false, "code": "disposed", "message": "Unknown WebView",
        ])
        return
      }
      let enabled = payload["enabled"] as? Bool ?? false
      if enabled {
        pullToRefreshViews.insert(id)
      } else {
        pullToRefreshViews.remove(id)
      }
      webView.evaluateJavaScript(
        "window.__zuraffaPullToRefresh && window.__zuraffaPullToRefresh.set(\(enabled));"
      ) { _, _ in
        result(Self.ok(NSNull()))
      }
    default:
      break
    }
  }

  /// A page-side pull-to-refresh: a downward wheel at the top reloads once.
  static let pullToRefreshShim = #"""
  (function () {
    if (window.__zuraffaPullToRefresh) return;
    var enabled = false;
    var pulled = 0;
    window.__zuraffaPullToRefresh = {
      set: function (value) { enabled = value; pulled = 0; }
    };
    window.addEventListener('wheel', function (event) {
      if (!enabled || window.scrollY > 0) { pulled = 0; return; }
      if (event.deltaY > 0) { pulled = 0; return; }
      pulled += -event.deltaY;
      if (pulled < 80) return;
      pulled = 0;
      location.reload();
    }, { passive: true });
  })();
  """#

  static let bridgeShim = #"""
  (function () {
    if (window.zuraffaWebview) return;
    var pending = {};
    var listeners = {};
    function send(message) {
      window.webkit.messageHandlers.zuraffaWebview.postMessage(message);
    }
    function parse(json, fallback) {
      try { return JSON.parse(json); } catch (_) { return fallback; }
    }
    window.zuraffaWebview = {
      version: 2,
      callHandler: function (handler, payload) {
        return new Promise(function (resolve, reject) {
          var id = 'p-' + Math.random().toString(36).slice(2) + Date.now();
          pending[id] = { resolve: resolve, reject: reject };
          send({
            id: id,
            handler: handler,
            payloadJson: JSON.stringify(payload === undefined ? null : payload),
            origin: location.origin
          });
        });
      },
      onMessage: function (channelId, listener) {
        if (typeof channelId === 'function') {
          window.addEventListener('zuraffaWebview.message', function (event) {
            channelId(event.detail);
          });
          return;
        }
        (listeners[channelId] || (listeners[channelId] = [])).push(listener);
      },
      postMessage: function (channelId, data) {
        send({
          kind: 'channel',
          channelId: channelId,
          dataJson: JSON.stringify(data === undefined ? null : data)
        });
      }
    };
    window.addEventListener('zuraffaWebview.reply', function (event) {
      var reply = event.detail && event.detail.reply;
      if (!reply) return;
      var entry = pending[reply.replyTo];
      if (!entry) return;
      delete pending[reply.replyTo];
      if (reply.error) {
        entry.reject(new Error(reply.error.code || 'webview.bridgeError'));
        return;
      }
      entry.resolve(parse(reply.payloadJson, reply.payloadJson));
    });
    window.addEventListener('zuraffaWebview.channelMessage', function (event) {
      var detail = event.detail || {};
      var data = parse(detail.dataJson, detail.dataJson);
      (listeners[detail.channelId] || []).forEach(function (listener) {
        try { listener(data); } catch (_) {}
      });
    });
    window.addEventListener('zuraffaWebview.channelClosed', function (event) {
      delete listeners[(event.detail || {}).channelId];
    });
  })();
  """#

  func userContentController(
    _ userContentController: WKUserContentController,
    didReceive message: WKScriptMessage
  ) {
    switch message.name {
    case "zuraffaNotifications":
      handleNotificationMessage(message)
      return
    default:
      break
    }
    guard message.name == "zuraffaWebview",
      let body = message.body as? [String: Any],
      let webView = message.webView,
      let id = id(of: webView)
    else { return }
    let origin = message.frameInfo.securityOrigin
    let port = origin.port
    let sourceOrigin =
      "\(origin.protocol)://\(origin.host)\(port > 0 ? ":\(port)" : "")"
    if body["kind"] as? String == "mediaCapture" {
      let state = body["state"] as? String ?? ""
      var payload: [String: Any] = [
        "state": state,
        "camera": body["camera"] as? Bool ?? false,
        "microphone": body["microphone"] as? Bool ?? false,
      ]
      if state == "failed" {
        payload["code"] = body["code"] as? String ?? "webview.unknown"
        payload["message"] = body["message"] as? String ?? "The capture failed"
      }
      emit(id: id, type: "mediaCaptureStateChanged", payload: payload)
      return
    }
    if body["kind"] as? String == "channel" {
      guard let channelId = body["channelId"] as? String,
        messageChannels[id]?.contains(channelId) == true
      else { return }
      emit(
        id: id, type: "webMessage",
        payload: [
          "channelId": channelId,
          "dataJson": body["dataJson"] as? String ?? "null",
          "sourceOrigin": sourceOrigin,
          "sourceFrameId": message.frameInfo.isMainFrame ? "main" : "sub",
        ])
      return
    }
    // A page callHandler on a bridge-disabled view must reject with the typed
    // error: no BridgeProtocol is attached there, so without this reply the
    // caller's promise would stay pending forever.
    guard bridgeEnabledViews.contains(id) else {
      let messageId = body["id"] as? String ?? ""
      let script = """
        window.dispatchEvent(new CustomEvent('zuraffaWebview.reply', \
        {detail: {reply: {replyTo: \(Self.literal(messageId)), \
        error: {code: 'webview.bridgeDisabled', \
        message: 'The page bridge is disabled'}}}}));
        """
      webView.evaluateJavaScript(script, completionHandler: nil)
      return
    }
    emit(
      id: id, type: "bridgeMessage",
      payload: [
        "messageId": body["id"] ?? "",
        "handler": body["handler"] ?? "",
        "payloadJson": body["payloadJson"] ?? "{}",
        "origin": sourceOrigin,
      ])
  }

  /// Answers the passkey channel.
  ///
  /// The reply is delivered to the frame that sent the request, which is what
  /// lets a nested iframe and a popup share the main frame's implementation.
  func userContentController(
    _ userContentController: WKUserContentController,
    didReceive message: WKScriptMessage,
    replyHandler: @escaping (Any?, String?) -> Void
  ) {
    if message.name == "zuraffaPasskey" {
      handlePasskeyMessage(message, reply: replyHandler)
      return
    }
    replyHandler(nil, "Unsupported message \(message.name)")
  }

  /// Installs the page shim and the script message handler of [viewId].
  func ensureMessageHandler(
    on controller: WKUserContentController, viewId: String
  ) {
    guard !messageHandlerViews.contains(viewId) else { return }
    controller.add(self, name: "zuraffaWebview")
    controller.addUserScript(
      WKUserScript(
        source: Self.bridgeShim, injectionTime: .atDocumentStart,
        forMainFrameOnly: true))
    controller.addUserScript(
      WKUserScript(
        source: Self.mediaCaptureShim, injectionTime: .atDocumentStart,
        forMainFrameOnly: false))
    messageHandlerViews.insert(viewId)
  }

  /// The passkey and notification page shim.
  ///
  /// It wraps `navigator.credentials.create/get`, answers the platform
  /// availability probe, and validates a request before forwarding it
  /// (FR-003). The native side owns the ceremony and answers the originating
  /// frame through the reply-based passkey channel (FR-002, FR-004).
  static let passkeyShim = #"""
  (function () {
    if (window.__zuraffaPasskeyBridge) return;
    window.__zuraffaPasskeyBridge = true;

    var permissionRequests = {};
    var shownNotifications = {};
    var notificationObjects = {};
    var sessionPermission = 'default';

    function newId(prefix) {
      return prefix + '-' + Math.random().toString(36).slice(2) + '-' + Date.now();
    }

    function toBase64(buffer) {
      var bytes = new Uint8Array(buffer);
      var binary = '';
      for (var i = 0; i < bytes.length; i++) {
        binary += String.fromCharCode(bytes[i]);
      }
      return btoa(binary).replace(/\+/g, '-').replace(/\//g, '_').replace(/=+$/, '');
    }

    function fromBase64(value) {
      var padded = String(value || '').replace(/-/g, '+').replace(/_/g, '/');
      while (padded.length % 4) padded += '=';
      var binary = atob(padded);
      var bytes = new Uint8Array(binary.length);
      for (var i = 0; i < binary.length; i++) {
        bytes[i] = binary.charCodeAt(i);
      }
      return bytes.buffer;
    }

    function encode(value) {
      if (value === null || value === undefined) return value;
      if (value instanceof ArrayBuffer) return { __buffer: toBase64(value) };
      if (ArrayBuffer.isView(value)) {
        return {
          __buffer: toBase64(
            value.buffer.slice(value.byteOffset, value.byteOffset + value.byteLength))
        };
      }
      if (Array.isArray(value)) return value.map(encode);
      if (typeof value === 'object') {
        var out = {};
        Object.keys(value).forEach(function (key) { out[key] = encode(value[key]); });
        return out;
      }
      return value;
    }

    function post(message) {
      var handlers = window.webkit && window.webkit.messageHandlers;
      var handler = handlers && handlers.zuraffaPasskey;
      if (!handler) {
        return Promise.reject(new Error('The passkey bridge is not available'));
      }
      var answer;
      try {
        answer = handler.postMessage(message);
      } catch (error) {
        return Promise.reject(error);
      }
      return answer && typeof answer.then === 'function'
        ? answer
        : Promise.reject(new Error('The passkey bridge is not available'));
    }

    function postNotification(message) {
      window.webkit.messageHandlers.zuraffaNotifications.postMessage(message);
    }

    function ceremony(kind) {
      return function (options) {
        var publicKey = options && options.publicKey;
        if (!publicKey || typeof publicKey !== 'object') {
          return Promise.reject(new TypeError('The options are malformed'));
        }
        if (!publicKey.challenge) {
          return Promise.reject(new TypeError('The challenge is missing'));
        }
        if (kind === 'create' && (!publicKey.rp || !publicKey.user)) {
          return Promise.reject(
            new TypeError('The relying party or user is missing'));
        }
        var relyingParty =
          (publicKey.rp && publicKey.rp.id) || publicKey.rpId ||
          window.location.hostname;
        var user = kind === 'create' ? publicKey.user : null;
        // The reply answers THIS frame, so a nested iframe and a popup are
        // served by the same implementation as the main frame.
        return post({
          kind: 'passkey',
          ceremony: kind,
          requestId: newId('pk'),
          relyingParty: relyingParty,
          challenge: toBase64(publicKey.challenge),
          userJson: user ? JSON.stringify(encode(user)) : null,
          optionsJson: JSON.stringify(encode(publicKey))
        }).then(function (answer) { return credential(answer, kind); });
      };
    }

    if (navigator.credentials) {
      var originalCreate = navigator.credentials.create
        ? navigator.credentials.create.bind(navigator.credentials) : null;
      var originalGet = navigator.credentials.get
        ? navigator.credentials.get.bind(navigator.credentials) : null;
      var createCeremony = ceremony('create');
      var getCeremony = ceremony('get');
      navigator.credentials.create = function (options) {
        if (options && options.publicKey) return createCeremony(options);
        return originalCreate
          ? originalCreate(options)
          : Promise.reject(new TypeError('Unsupported credential type'));
      };
      navigator.credentials.get = function (options) {
        if (options && options.publicKey) return getCeremony(options);
        return originalGet
          ? originalGet(options)
          : Promise.reject(new TypeError('Unsupported credential type'));
      };
    }

    function credential(answer, kind) {
      if (!answer || answer.status === 'cancelled' ||
          answer.code === 'cancelled') {
        throw new DOMException('The user cancelled', 'AbortError');
      }
      if (answer.status !== 'credential') {
        throw new DOMException(
          answer.message || 'The passkey ceremony failed', 'NotAllowedError');
      }
      var raw =
        typeof answer.credentialJson === 'string'
          ? JSON.parse(answer.credentialJson) : (answer.credentialJson || {});
      var response = raw.response || {};
      var result = {
        id: raw.id || '',
        rawId: fromBase64(raw.rawId || raw.id || ''),
        type: raw.type || 'public-key',
        authenticatorAttachment: raw.authenticatorAttachment || 'platform',
        getClientExtensionResults: function () { return {}; }
      };
      if (kind === 'create') {
        if (!response.attestationObject) {
          throw new DOMException(
            'The registration returned no attestation', 'NotAllowedError');
        }
        // Only helpers the native reply can back are exposed: the
        // authenticator data lives inside the attestation object and the
        // public key is not parsed here, so neither is advertised.
        result.response = {
          clientDataJSON: fromBase64(response.clientDataJSON || ''),
          attestationObject: fromBase64(response.attestationObject),
          transports: response.transports || [],
          getTransports: function () { return response.transports || []; },
          getPublicKeyAlgorithm: function () {
            return response.publicKeyAlgorithm || -7;
          }
        };
      } else {
        result.response = {
          clientDataJSON: fromBase64(response.clientDataJSON || ''),
          authenticatorData: fromBase64(response.authenticatorData || ''),
          signature: fromBase64(response.signature || ''),
          userHandle: response.userHandle
            ? fromBase64(response.userHandle) : null
        };
      }
      return result;
    }

    if (window.PublicKeyCredential) {
      // Platform capability, answered by the host from the device's
      // authentication hardware: never from the presence of a window.
      PublicKeyCredential.isUserVerifyingPlatformAuthenticatorAvailable =
        function () {
          return post({ kind: 'availability' }).then(
            function (available) { return !!available; },
            function () { return false; });
        };
    }

    window.__zuraffaSeedNotificationPermission = function (status) {
      sessionPermission = status || 'default';
      if (window.Notification) window.Notification.permission = sessionPermission;
    };

    window.__zuraffaNotificationPermission = function (requestId, status) {
      var entry = permissionRequests[requestId];
      if (!entry) return;
      delete permissionRequests[requestId];
      sessionPermission = status;
      if (window.Notification) window.Notification.permission = status;
      if (typeof entry.callback === 'function') {
        try { entry.callback(status); } catch (error) {}
      }
      entry.resolve(status);
    };

    window.__zuraffaNotificationShown = function (requestId) {
      var entry = shownNotifications[requestId];
      if (!entry) return;
      delete shownNotifications[requestId];
      entry.resolve();
    };

    window.__zuraffaNotificationRejected = function (requestId, message) {
      var entry = shownNotifications[requestId];
      if (!entry) return;
      delete shownNotifications[requestId];
      delete notificationObjects[requestId];
      entry.reject(new TypeError(message || 'Permission denied'));
    };

    window.__zuraffaNotificationClick = function (notificationId) {
      var target = notificationObjects[notificationId];
      delete notificationObjects[notificationId];
      if (target) target.dispatchEvent('click');
    };

    if (window.Notification) {
      function ZuraffaNotification(title, options) {
        options = options || {};
        var self = this;
        var requestId = newId('nt');
        self.__id = requestId;
        self.__listeners = {};
        self.title = String(title);
        self.body = options.body || '';
        self.data = options.data;
        self.tag = options.tag || '';
        self.onclick = null;
        self.onclose = null;
        self.onerror = null;
        self.onshow = null;
        notificationObjects[requestId] = self;
        shownNotifications[requestId] = {
          resolve: function () { self.dispatchEvent('show'); },
          reject: function (error) { self.dispatchEvent('error'); }
        };
        postNotification({
          kind: 'show',
          requestId: requestId,
          title: self.title,
          body: self.body,
          dataJson: JSON.stringify(options.data === undefined ? null : options.data)
        });
      }
      ZuraffaNotification.prototype.close = function () {
        delete notificationObjects[this.__id];
        delete shownNotifications[this.__id];
      };
      ZuraffaNotification.prototype.addEventListener = function (type, listener) {
        (this.__listeners[type] || (this.__listeners[type] = [])).push(listener);
      };
      ZuraffaNotification.prototype.removeEventListener = function (type, listener) {
        this.__listeners[type] = (this.__listeners[type] || []).filter(
          function (item) { return item !== listener; });
      };
      ZuraffaNotification.prototype.dispatchEvent = function (type) {
        var event = { type: type, target: this };
        this.__listeners = this.__listeners || {};
        (this.__listeners[type] || []).forEach(function (listener) {
          try { listener.call(this, event); } catch (error) {}
        }, this);
        var handler = this['on' + type];
        if (typeof handler === 'function') {
          try { handler.call(this, event); } catch (error) {}
        }
        return true;
      };
      ZuraffaNotification.requestPermission = function (callback) {
        return new Promise(function (resolve, reject) {
          var requestId = newId('perm');
          permissionRequests[requestId] = {
            resolve: resolve, reject: reject, callback: callback
          };
          postNotification({ kind: 'permission', requestId: requestId });
        });
      };
      ZuraffaNotification.permission = sessionPermission;
      if (window.Notification.maxActions) {
        ZuraffaNotification.maxActions = window.Notification.maxActions;
      }
      window.Notification = ZuraffaNotification;
    }
  })();
  """#
}
