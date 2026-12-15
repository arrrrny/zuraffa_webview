import 'package:flutter_test/flutter_test.dart';
import 'package:zuraffa_webview/src/domain/entities/auth_credentials/auth_credentials.dart';
import 'package:zuraffa_webview/src/domain/entities/cookie/cookie.dart';
import 'package:zuraffa_webview/src/domain/entities/download_request/download_request.dart';
import 'package:zuraffa_webview/src/domain/entities/print_job/print_job.dart';
import 'package:zuraffa_webview/src/domain/entities/print_job_state/print_job_state.dart';
import 'package:zuraffa_webview/src/domain/entities/same_site_policy/same_site_policy.dart';
import 'package:zuraffa_webview/src/domain/entities/web_view_settings_profile/web_view_settings_profile.dart';

/// Covers the v1 -> v2 wire upcasters declared by every persisted entity.
void main() {
  group('persisted entity schema migrations (v1 -> v2)', () {
    test('a v1 cookie without sameSite decodes as lax', () {
      final decoded = Cookie.fromWire(<String, Object?>{
        'name': 'session',
        'value': 'v',
        'domain': 'example.com',
        'path': '/',
        'secure': true,
        'httpOnly': true,
        'schemaVersion': 1,
      });

      expect(decoded.isOk, isTrue, reason: '$decoded');
      expect(decoded.valueOrNull!.sameSite, isA<LaxPolicy>());
    });

    test('a v2 cookie keeps its sameSite policy', () {
      final decoded = Cookie.fromWire(<String, Object?>{
        'name': 'session',
        'value': 'v',
        'domain': 'example.com',
        'path': '/',
        'secure': true,
        'httpOnly': true,
        'sameSite': const StrictPolicy().toWire(),
        'schemaVersion': 2,
      });

      expect(decoded.isOk, isTrue, reason: '$decoded');
      expect(decoded.valueOrNull!.sameSite, isA<StrictPolicy>());
    });

    test('the cookie upcaster leaves a v2 map untouched', () {
      final raw = <String, Object?>{'sameSite': const StrictPolicy().toWire()};

      expect(migrateCookieWire(raw, 2), equals(raw));
    });

    test('v1 credentials decode with an empty realm', () {
      final decoded = AuthCredentials.fromWire(<String, Object?>{
        'host': 'example.com',
        'username': 'user',
        'password': 'secret',
        'schemaVersion': 1,
      });

      expect(decoded.isOk, isTrue, reason: '$decoded');
      expect(decoded.valueOrNull!.realm, '');
    });

    test('v2 credentials keep their realm', () {
      final decoded = AuthCredentials.fromWire(<String, Object?>{
        'host': 'example.com',
        'realm': 'restricted',
        'username': 'user',
        'password': 'secret',
        'schemaVersion': 2,
      });

      expect(decoded.isOk, isTrue, reason: '$decoded');
      expect(decoded.valueOrNull!.realm, 'restricted');
      expect(migrateAuthCredentialsWire(<String, Object?>{'realm': 'r'}, 2), {
        'realm': 'r',
      });
    });

    test('a v1 download request decodes as inline', () {
      final decoded = DownloadRequest.fromWire(<String, Object?>{
        'url': 'https://example.com/file.pdf',
        'mimeType': 'application/pdf',
        'filename': 'file.pdf',
        'schemaVersion': 1,
      });

      expect(decoded.isOk, isTrue, reason: '$decoded');
      expect(decoded.valueOrNull!.disposition, 'inline');
      expect(migrateDownloadRequestWire(<String, Object?>{}, 2), isEmpty);
    });

    test('a v2 download request keeps its disposition', () {
      final decoded = DownloadRequest.fromWire(<String, Object?>{
        'url': 'https://example.com/file.pdf',
        'mimeType': 'application/pdf',
        'filename': 'file.pdf',
        'disposition': 'attachment',
        'schemaVersion': 2,
      });

      expect(decoded.isOk, isTrue, reason: '$decoded');
      expect(decoded.valueOrNull!.disposition, 'attachment');
    });

    test('a v1 print job decodes with no owning view', () {
      final decoded = PrintJob.fromWire(<String, Object?>{
        'id': 'job-1',
        'name': 'Invoice',
        'state': const PrintJobQueued().toWire(),
        'schemaVersion': 1,
      });

      expect(decoded.isOk, isTrue, reason: '$decoded');
      expect(decoded.valueOrNull!.webViewId, '');
      expect(migratePrintJobWire(<String, Object?>{}, 2), isEmpty);
    });

    test('a v2 print job keeps its owning view', () {
      final decoded = PrintJob.fromWire(<String, Object?>{
        'webViewId': 'w1',
        'id': 'job-1',
        'name': 'Invoice',
        'state': const PrintJobQueued().toWire(),
        'schemaVersion': 2,
      });

      expect(decoded.isOk, isTrue, reason: '$decoded');
      expect(decoded.valueOrNull!.webViewId, 'w1');
    });

    test('a v1 settings profile decodes as non-incognito', () {
      final decoded = WebViewSettingsProfile.fromWire(<String, Object?>{
        'schemaVersion': 1,
      });

      expect(decoded.isOk, isTrue, reason: '$decoded');
      expect(decoded.valueOrNull!.incognito, isFalse);
      expect(
        migrateWebViewSettingsProfileWire(<String, Object?>{}, 2),
        isEmpty,
      );
    });

    test('a v2 settings profile keeps its incognito flag', () {
      final decoded = WebViewSettingsProfile.fromWire(<String, Object?>{
        'incognito': true,
        'schemaVersion': 2,
      });

      expect(decoded.isOk, isTrue, reason: '$decoded');
      expect(decoded.valueOrNull!.incognito, isTrue);
    });
  });

  group('v2 wire round-trips', () {
    test('cookie', () {
      final first = Cookie.fromWire(<String, Object?>{
        'name': 'session',
        'value': 'v',
        'domain': 'example.com',
        'path': '/',
        'secure': true,
        'httpOnly': true,
        'sameSite': const StrictPolicy().toWire(),
        'schemaVersion': 2,
      }).valueOrNull!;

      final second = Cookie.fromWire(first.toWire());
      expect(second.isOk, isTrue, reason: '$second');
      expect(second.valueOrNull, first);
    });

    test('auth credentials', () {
      final first = AuthCredentials.fromWire(<String, Object?>{
        'host': 'example.com',
        'realm': 'restricted',
        'username': 'user',
        'password': 'secret',
        'schemaVersion': 2,
      }).valueOrNull!;

      final second = AuthCredentials.fromWire(first.toWire());
      expect(second.isOk, isTrue, reason: '$second');
      expect(second.valueOrNull, first);
    });

    test('download request', () {
      final first = DownloadRequest.fromWire(<String, Object?>{
        'url': 'https://example.com/file.pdf',
        'mimeType': 'application/pdf',
        'filename': 'file.pdf',
        'disposition': 'attachment',
        'schemaVersion': 2,
      }).valueOrNull!;

      final second = DownloadRequest.fromWire(first.toWire());
      expect(second.isOk, isTrue, reason: '$second');
      expect(second.valueOrNull, first);
    });

    test('print job', () {
      final first = PrintJob.fromWire(<String, Object?>{
        'webViewId': 'w1',
        'id': 'job-1',
        'name': 'Invoice',
        'state': const PrintJobQueued().toWire(),
        'schemaVersion': 2,
      }).valueOrNull!;

      final second = PrintJob.fromWire(first.toWire());
      expect(second.isOk, isTrue, reason: '$second');
      expect(second.valueOrNull, first);
    });

    test('settings profile', () {
      final first = WebViewSettingsProfile.fromWire(<String, Object?>{
        'incognito': true,
        'schemaVersion': 2,
      }).valueOrNull!;

      final second = WebViewSettingsProfile.fromWire(first.toWire());
      expect(second.isOk, isTrue, reason: '$second');
      expect(second.valueOrNull, first);
    });
  });

  group('a schema version newer than 2 is rejected', () {
    test('cookie', () {
      final decoded = Cookie.fromWire(<String, Object?>{
        'name': 'session',
        'value': 'v',
        'domain': 'example.com',
        'path': '/',
        'secure': true,
        'httpOnly': true,
        'schemaVersion': 3,
      });

      expect(decoded.isOk, isFalse, reason: '$decoded');
    });

    test('auth credentials', () {
      final decoded = AuthCredentials.fromWire(<String, Object?>{
        'host': 'example.com',
        'username': 'user',
        'password': 'secret',
        'schemaVersion': 3,
      });

      expect(decoded.isOk, isFalse, reason: '$decoded');
    });

    test('download request', () {
      final decoded = DownloadRequest.fromWire(<String, Object?>{
        'url': 'https://example.com/file.pdf',
        'mimeType': 'application/pdf',
        'filename': 'file.pdf',
        'schemaVersion': 3,
      });

      expect(decoded.isOk, isFalse, reason: '$decoded');
    });

    test('print job', () {
      final decoded = PrintJob.fromWire(<String, Object?>{
        'id': 'job-1',
        'name': 'Invoice',
        'state': const PrintJobQueued().toWire(),
        'schemaVersion': 3,
      });

      expect(decoded.isOk, isFalse, reason: '$decoded');
    });

    test('settings profile', () {
      final decoded = WebViewSettingsProfile.fromWire(<String, Object?>{
        'incognito': true,
        'schemaVersion': 3,
      });

      expect(decoded.isOk, isFalse, reason: '$decoded');
    });
  });
}
