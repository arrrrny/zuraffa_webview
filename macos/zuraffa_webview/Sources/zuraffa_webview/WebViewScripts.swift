import Cocoa

/// The page scripts injected into the web content.
///
/// Re-homed verbatim from the monolithic `ZuraffaWebviewPlugin.swift` when it
/// was split (#116): the shims are shared by several host modules.
extension WebViewHost {
    static let stopMediaScript = """
      (function () {
        var streams = (window.__zuraffaMedia && window.__zuraffaMedia.streams) \
      || [];
        streams.forEach(function (stream) {
          stream.getTracks().forEach(function (track) { track.stop(); });
        });
        var camera = false, microphone = false;
        streams.forEach(function (stream) {
          stream.getTracks().forEach(function (track) {
            if (track.readyState !== 'live') return;
            if (track.kind === 'video') camera = true;
            if (track.kind === 'audio') microphone = true;
          });
        });
        if (window.__zuraffaMedia) window.__zuraffaMedia.streams = [];
        return {camera: camera, microphone: microphone};
      })();
      """

    static let mediaCaptureShim = #"""
    (function () {
      if (window.__zuraffaMedia) return;
      if (!navigator.mediaDevices || !navigator.mediaDevices.getUserMedia) return;
      var state = window.__zuraffaMedia = { streams: [] };
      function send(payload) {
        window.webkit.messageHandlers.zuraffaWebview.postMessage(
          Object.assign({kind: 'mediaCapture'}, payload));
      }
      var original = navigator.mediaDevices.getUserMedia.bind(
        navigator.mediaDevices);
      navigator.mediaDevices.getUserMedia = function (constraints) {
        return original(constraints).then(function (stream) {
          state.streams.push(stream);
          send({
            state: 'started',
            camera: !!(constraints && constraints.video),
            microphone: !!(constraints && constraints.audio)
          });
          stream.getTracks().forEach(function (track) {
            track.addEventListener('ended', function () {
              state.streams = state.streams.filter(function (item) {
                return item !== stream;
              });
              send({
                state: 'stopped',
                camera: stream.getVideoTracks().some(function (track) {
                  return track.readyState === 'live';
                }),
                microphone: stream.getAudioTracks().some(function (track) {
                  return track.readyState === 'live';
                })
              });
            });
          });
          return stream;
        }).catch(function (error) {
          send({
            state: 'failed',
            code: error.name || 'captureFailed',
            message: error.message || 'The capture failed'
          });
          throw error;
        });
      };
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

    static let uiEventsShim = #"""
    (function () {
      function post(message) {
        try { window.webkit.messageHandlers.zuraffaUiEvents.postMessage(message); }
        catch (_) {}
      }
      function postFullscreen() {
        var active = !!(document.fullscreenElement ||
          document.webkitFullscreenElement);
        post({type: active ? 'fullscreenEntered' : 'fullscreenExited'});
      }
      document.addEventListener('fullscreenchange', postFullscreen);
      document.addEventListener('webkitfullscreenchange', postFullscreen);
      document.addEventListener('contextmenu', function (event) {
        var target = event.target || {};
        var link = target.closest ? target.closest('a[href]') : null;
        var image = target.tagName === 'IMG' ? target : null;
        var selection = window.getSelection ? String(window.getSelection()) : '';
        var editable = !!(target.isContentEditable ||
          /^(INPUT|TEXTAREA)$/.test(target.tagName || ''));
        post({
          type: 'contextMenu',
          linkUrl: link ? link.href : '',
          imageUrl: image ? image.src : '',
          selectionText: selection,
          isEditable: editable,
          pageUrl: location.href
        });
      }, true);
      setInterval(function () { post({type: 'heartbeat'}); }, 2000);
    })();
    """#
}
