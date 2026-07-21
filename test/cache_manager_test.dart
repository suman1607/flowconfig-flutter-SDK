import 'package:flutter_test/flutter_test.dart';
import 'package:flowconfig_flutter/src/core/cache_manager.dart';
import 'package:flowconfig_flutter/flowconfig.dart';
import 'package:hive/hive.dart';
import 'dart:io';

void main() {
  late CacheManager cacheManager;
  final Directory tempDir = Directory.systemTemp.createTempSync('hive_test');

  setUpAll(() {
    Hive.init(tempDir.path);
  });

  tearDownAll(() async {
    await Hive.close();
    try {
      tempDir.deleteSync(recursive: true);
    } catch (_) {}
  });

  setUp(() async {
    cacheManager = CacheManager();
    await cacheManager.init();
    await cacheManager.clear();
  });

  test('getConfig returns null if empty', () {
    expect(cacheManager.getConfig('missing'), null);
  });

  test('saveConfigs and getConfig work', () async {
    final configs = [const FcConfig(key: 'test', value: '123')];
    await cacheManager.saveConfigs(configs);
    
    final config = cacheManager.getConfig('test');
    expect(config?.value, '123');
  });

  test('clear removes data', () async {
    final configs = [const FcConfig(key: 'test', value: '123')];
    await cacheManager.saveConfigs(configs);
    
    await cacheManager.clear();
    expect(cacheManager.getConfig('test'), null);
  });
}
