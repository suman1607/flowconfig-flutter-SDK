import 'package:flutter/material.dart';
import 'cache_manager.dart';
import 'dart:convert';

class ConfigManager {
  final CacheManager cacheManager;

  ConfigManager(this.cacheManager);

  String getString(String key, {String defaultValue = ''}) {
    final config = cacheManager.getConfig(key);
    if (config == null || config.value == null) return defaultValue;
    return config.value.toString();
  }

  bool getBool(String key, {bool defaultValue = false}) {
    final config = cacheManager.getConfig(key);
    if (config == null || config.value == null) return defaultValue;
    if (config.value is bool) return config.value;
    if (config.value.toString().toLowerCase() == 'true') return true;
    if (config.value.toString().toLowerCase() == 'false') return false;
    return defaultValue;
  }

  int getInt(String key, {int defaultValue = 0}) {
    final config = cacheManager.getConfig(key);
    if (config == null || config.value == null) return defaultValue;
    if (config.value is int) return config.value;
    return int.tryParse(config.value.toString()) ?? defaultValue;
  }

  double getDouble(String key, {double defaultValue = 0.0}) {
    final config = cacheManager.getConfig(key);
    if (config == null || config.value == null) return defaultValue;
    if (config.value is double) return config.value;
    return double.tryParse(config.value.toString()) ?? defaultValue;
  }

  Map<String, dynamic> getJson(String key,
      {Map<String, dynamic> defaultValue = const {}}) {
    final config = cacheManager.getConfig(key);
    if (config == null || config.value == null) return defaultValue;
    if (config.value is Map<String, dynamic>) return config.value;
    try {
      if (config.value is String) {
        return jsonDecode(config.value);
      }
    } catch (e) {
      // Ignore parse error
    }
    return defaultValue;
  }

  Color getColor(String key, {Color defaultValue = Colors.transparent}) {
    final hexString = getString(key, defaultValue: '');
    if (hexString.isEmpty) return defaultValue;

    String hex = hexString.replaceAll('#', '');
    if (hex.length == 6) {
      hex = 'FF$hex';
    }
    if (hex.length == 8) {
      final val = int.tryParse(hex, radix: 16);
      if (val != null) {
        return Color(val);
      }
    }
    return defaultValue;
  }

  String getUrl(String key, {String defaultValue = ''}) {
    return getString(key, defaultValue: defaultValue);
  }

  bool containsKey(String key) {
    return cacheManager.getConfig(key) != null;
  }
}
