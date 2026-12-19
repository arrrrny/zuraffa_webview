package dev.zuraffa.zuraffa_webview

import android.app.Notification

/** The passkey and notification page shim (specs 011/012). */
internal val passkeyShim = """
  (function () {
    if (window.__zuraffaPasskeyBridge) return;
    window.__zuraffaPasskeyBridge = true;

    var passkeys = {};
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
      return btoa(binary).replace(/\+/g, '-').replace(/\//g, '_').replace(/=+${'$'}/, '');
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

    function send(message) {
      message.nonce = window.__zuraffaPasskeyNonce || '__NONCE__';
      window.zuraffaPasskeyNative.postMessage(JSON.stringify(message));
    }

    function post(message) {
      send(message);
    }

    function postNotification(message) {
      send(message);
    }

    function ceremony(kind) {
      return function (options) {
        return new Promise(function (resolve, reject) {
          var publicKey = options && options.publicKey;
          try {
            if (!publicKey || typeof publicKey !== 'object') {
              throw new TypeError('The options are malformed');
            }
            if (!publicKey.challenge) throw new TypeError('The challenge is missing');
            if (kind === 'create' && (!publicKey.rp || !publicKey.user)) {
              throw new TypeError('The relying party or user is missing');
            }
          } catch (error) {
            reject(error);
            return;
          }
          var requestId = newId('pk');
          passkeys[requestId] = { resolve: resolve, reject: reject };
          var relyingParty =
            (publicKey.rp && publicKey.rp.id) || publicKey.rpId ||
            window.location.hostname;
          var user = kind === 'create' ? publicKey.user : null;
          post({
            kind: 'passkey',
            ceremony: kind,
            requestId: requestId,
            relyingParty: relyingParty,
            challenge: toBase64(publicKey.challenge),
            userJson: user ? JSON.stringify(encode(user)) : null,
            optionsJson: JSON.stringify(encode(publicKey))
          });
        });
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

    window.__zuraffaPasskeyResolve = function (requestId, credentialJson) {
      var entry = passkeys[requestId];
      if (!entry) return;
      delete passkeys[requestId];
      try {
        var raw =
          typeof credentialJson === 'string'
            ? JSON.parse(credentialJson) : credentialJson;
        var response = raw.response || {};
        var credential = {
          id: raw.id || '',
          rawId: fromBase64(raw.rawId || raw.id || ''),
          type: raw.type || 'public-key',
          authenticatorAttachment: raw.authenticatorAttachment || 'platform',
          getClientExtensionResults: function () { return {}; }
        };
        if (response.attestationObject) {
          credential.response = {
            clientDataJSON: fromBase64(response.clientDataJSON || ''),
            attestationObject: fromBase64(response.attestationObject || ''),
            transports: response.transports || [],
            getTransports: function () { return response.transports || []; },
            getPublicKey: function () { return null; },
            getPublicKeyAlgorithm: function () {
              return response.publicKeyAlgorithm || -7;
            },
            getAuthenticatorData: function () {
              return fromBase64(response.authenticatorData || '');
            }
          };
        } else {
          credential.response = {
            clientDataJSON: fromBase64(response.clientDataJSON || ''),
            authenticatorData: fromBase64(response.authenticatorData || ''),
            signature: fromBase64(response.signature || ''),
            userHandle: response.userHandle
              ? fromBase64(response.userHandle) : null
          };
        }
        entry.resolve(credential);
      } catch (error) {
        entry.reject(error);
      }
    };

    window.__zuraffaPasskeyReject = function (requestId, code, message) {
      var entry = passkeys[requestId];
      if (!entry) return;
      delete passkeys[requestId];
      var name = code === 'cancelled' ? 'AbortError' : 'NotAllowedError';
      entry.reject(
        new DOMException(message || code || 'The passkey ceremony failed', name));
    };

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
"""

/** Stops every live capture stream and reports what was stopped. */
internal val stopMediaScript = """
(function () {
  var stopped = {camera: false, microphone: false};
  function stop(stream) {
    if (!stream || !stream.getTracks) return;
    stream.getTracks().forEach(function (track) {
      if (track.readyState === 'live') {
        if (track.kind === 'video') stopped.camera = true;
        if (track.kind === 'audio') stopped.microphone = true;
      }
      track.stop();
    });
  }
  ((window.__zuraffaMedia && window.__zuraffaMedia.streams) || []).forEach(stop);
  Array.prototype.forEach.call(document.querySelectorAll('video, audio'), function (element) {
    stop(element.srcObject);
  });
  if (window.__zuraffaMedia) window.__zuraffaMedia.streams = [];
  return stopped;
})();
"""

/** A page-side pull-to-refresh: a downward wheel at the top reloads once. */
internal val pullToRefreshShim = """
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
"""

/** The page shim: mirrors the macOS/iOS `window.zuraffaWebview`. */
internal val bridgeShim = """
(function () {
  if (window.zuraffaWebview) return;
  var nonce = "__NONCE__";
  var pending = {};
  var listeners = {};
  function send(message) {
    message.nonce = window.__zuraffaBridgeNonce || nonce;
    window.zuraffaWebviewNative.postMessage(JSON.stringify(message));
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
          payloadJson: JSON.stringify(payload === undefined ? null : payload)
        });
      });
    },
    onMessage: function (channelId, listener) {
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
"""
