/// The page script that feeds capture.
///
/// It wraps `fetch` and `XMLHttpRequest` once per document, observes each
/// exchange, and posts one JSON object per exchange to the reserved
/// `zuraffa.capture` bridge handler. It never changes a request or a response:
/// the wrappers pass every argument through and return the original result
/// (FR-039).
const String captureInstrumentationScript = r'''
(function () {
  if (window.__zuraffaCaptureInstalled) return;
  window.__zuraffaCaptureInstalled = true;
  var bodyLimit = 65536;
  function post(exchange) {
    try {
      if (window.zuraffaWebview && window.zuraffaWebview.callHandler) {
        window.zuraffaWebview.callHandler('zuraffa.capture', exchange);
      }
    } catch (error) {}
  }
  function headers(source) {
    var out = {};
    try {
      if (source && typeof source.forEach === 'function') {
        source.forEach(function (value, key) { out[String(key)] = String(value); });
      }
    } catch (error) {}
    return out;
  }
  function clip(text) {
    if (typeof text !== 'string') return null;
    return text.length > bodyLimit ? text.slice(0, bodyLimit) : text;
  }
  var originalFetch = window.fetch;
  if (typeof originalFetch === 'function') {
    window.fetch = function (input, init) {
      var startedAt = new Date().toISOString();
      var started = Date.now();
      var url = typeof input === 'string' ? input : (input && input.url) || '';
      var method = (init && init.method) || (input && input.method) || 'GET';
      var requestHeaders = headers((init && init.headers) || (input && input.headers));
      var call = originalFetch.apply(this, arguments);
      call.then(function (response) {
        var contentType = response.headers.get('content-type');
        var reader = response.clone();
        reader.text().then(function (text) {
          post({
            id: 'fetch-' + started + '-' + Math.random().toString(36).slice(2),
            url: url,
            method: method,
            requestHeaders: requestHeaders,
            startedAt: startedAt,
            durationMs: Date.now() - started,
            statusCode: response.status,
            responseHeaders: headers(response.headers),
            contentType: contentType,
            sizeBytes: text ? text.length : 0,
            body: clip(text)
          });
        }).catch(function () {});
      }).catch(function () {});
      return call;
    };
  }
  var OriginalXHR = window.XMLHttpRequest;
  if (typeof OriginalXHR === 'function') {
    var open = OriginalXHR.prototype.open;
    var send = OriginalXHR.prototype.send;
    OriginalXHR.prototype.open = function (method, url) {
      this.__zuraffaRequest = { method: method, url: url, started: Date.now(), startedAt: new Date().toISOString() };
      return open.apply(this, arguments);
    };
    OriginalXHR.prototype.send = function () {
      var xhr = this;
      var request = xhr.__zuraffaRequest;
      if (request) {
        xhr.addEventListener('loadend', function () {
          var text = null;
          try {
            if (!xhr.responseType || xhr.responseType === 'text') text = xhr.responseText;
          } catch (error) {}
          post({
            id: 'xhr-' + request.started + '-' + Math.random().toString(36).slice(2),
            url: request.url,
            method: request.method,
            requestHeaders: {},
            startedAt: request.startedAt,
            durationMs: Date.now() - request.started,
            statusCode: xhr.status,
            responseHeaders: {},
            contentType: xhr.getResponseHeader('content-type'),
            sizeBytes: text ? text.length : 0,
            body: clip(text)
          });
        });
      }
      return send.apply(this, arguments);
    };
  }
})();
''';
