import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:flowconfig_flutter/src/core/config_manager.dart';
import 'package:flowconfig_flutter/src/models/config_model.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:flowconfig_flutter/src/core/cache_manager.dart';
import 'config_manager_test.mocks.dart';

@GenerateMocks([CacheManager])
void main() {
  late MockCacheManager mockCacheManager;
  late ConfigManager configManager;

  setUp(() {
    mockCacheManager = MockCacheManager();
    configManager = ConfigManager(mockCacheManager);
  });

  test('getString returns default if key missing', () {
    when(mockCacheManager.getConfig('missing')).thenReturn(null);
    expect(configManager.getString('missing', defaultValue: 'default'), 'default');
  });

  test('getString returns value if key exists', () {
    when(mockCacheManager.getConfig('title'))
        .thenReturn(FcConfig(key: 'title', value: 'Hello'));
    expect(configManager.getString('title'), 'Hello');
  });

  test('getInt parses correctly', () {
    when(mockCacheManager.getConfig('max'))
        .thenReturn(FcConfig(key: 'max', value: '42'));
    expect(configManager.getInt('max'), 42);

    when(mockCacheManager.getConfig('min'))
        .thenReturn(FcConfig(key: 'min', value: 10));
    expect(configManager.getInt('min'), 10);
  });

  test('getBool parses correctly', () {
    when(mockCacheManager.getConfig('show'))
        .thenReturn(FcConfig(key: 'show', value: 'true'));
    expect(configManager.getBool('show'), true);

    when(mockCacheManager.getConfig('hide'))
        .thenReturn(FcConfig(key: 'hide', value: false));
    expect(configManager.getBool('hide'), false);
  });

  test('getJson parses correctly', () {
    when(mockCacheManager.getConfig('data'))
        .thenReturn(FcConfig(key: 'data', value: '{"key": "value"}'));
    expect(configManager.getJson('data'), {'key': 'value'});

    when(mockCacheManager.getConfig('map'))
        .thenReturn(FcConfig(key: 'map', value: {'key': 'value'}));
    expect(configManager.getJson('map'), {'key': 'value'});
  });

  test('getColor parses hex string correctly', () {
    when(mockCacheManager.getConfig('primary'))
        .thenReturn(FcConfig(key: 'primary', value: '#FF0000'));
    expect(configManager.getColor('primary'), const Color(0xFFFF0000));

    when(mockCacheManager.getConfig('secondary'))
        .thenReturn(FcConfig(key: 'secondary', value: '#AA00FF00'));
    expect(configManager.getColor('secondary'), const Color(0xAA00FF00));
  });

  test('containsKey returns true/false correctly', () {
    when(mockCacheManager.getConfig('exists'))
        .thenReturn(FcConfig(key: 'exists', value: 'yes'));
    when(mockCacheManager.getConfig('missing')).thenReturn(null);
    
    expect(configManager.containsKey('exists'), true);
    expect(configManager.containsKey('missing'), false);
  });
}
