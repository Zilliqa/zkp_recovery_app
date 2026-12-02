import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zkp_recovery_app/models/download_status.dart';
import 'package:zkp_recovery_app/services/download_service.dart';

class _NoNetworkHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    throw StateError('Network access is not allowed in this test');
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const pathProviderChannel = MethodChannel('plugins.flutter.io/path_provider');
  late Directory supportDir;

  setUp(() async {
    supportDir = await Directory.systemTemp.createTemp('zkp_download_test_');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(pathProviderChannel, (call) async {
      if (call.method == 'getApplicationSupportDirectory') {
        return supportDir.path;
      }
      return null;
    });
  });

  tearDown(() async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(pathProviderChannel, null);
    if (await supportDir.exists()) await supportDir.delete(recursive: true);
  });

  test('checkAndDownload validates the bundled zkey asset without network access', () async {
    final previousOverrides = HttpOverrides.current;
    HttpOverrides.global = _NoNetworkHttpOverrides();

    try {
      final states = <DownloadState>[];
      await DownloadService.instance.checkAndDownload((progress) {
        states.add(progress.state);
      });

      expect(states, contains(DownloadState.downloaded));
      expect(
        states.where((state) => state == DownloadState.checksum).length,
        greaterThanOrEqualTo(1),
      );
    } finally {
      HttpOverrides.global = previousOverrides;
    }
  });
}
