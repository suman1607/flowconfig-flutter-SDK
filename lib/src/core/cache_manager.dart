import 'dart:convert';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';
import '../models/config_model.dart';
import '../models/flag_model.dart';
import '../models/fc_maintenance.dart';
import '../models/fc_version_rules.dart';
import '../models/fc_announcement.dart';

class CacheManager {
  static const String _boxName = 'flowconfig_cache';
  late Box _box;

  Future<void> init() async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      Hive.init(dir.path);
    } catch (e) {
      // In tests or unsupported platforms, path_provider might fail
      // Hive will fallback to current dir if not explicitly init'ed for web
    }

    _box = await Hive.openBox(_boxName);
  }

  String getDeviceId() {
    String? deviceId = _box.get('device_id');
    if (deviceId == null) {
      deviceId = DateTime.now().millisecondsSinceEpoch.toString();
      _box.put('device_id', deviceId);
    }
    return deviceId;
  }

  Future<void> saveConfigs(List<FcConfig> configs) async {
    final Map<String, dynamic> cacheMap = {};
    for (var config in configs) {
      cacheMap[config.key] = config.toJson();
    }
    await _box.put('configs', jsonEncode(cacheMap));
  }

  FcConfig? getConfig(String key) {
    final String? cachedStr = _box.get('configs');
    if (cachedStr == null) return null;

    try {
      final Map<String, dynamic> cacheMap = jsonDecode(cachedStr);
      if (cacheMap.containsKey(key)) {
        return FcConfig.fromJson(cacheMap[key]);
      }
    } catch (e) {
      // Ignore parse errors, just return null
    }
    return null;
  }

  Future<void> saveFlags(List<FcFlag> flags) async {
    final Map<String, dynamic> cacheMap = {};
    for (var flag in flags) {
      cacheMap[flag.name] = flag.toJson();
    }
    await _box.put('flags', jsonEncode(cacheMap));
  }

  List<FcFlag> getFlags() {
    final String? cachedStr = _box.get('flags');
    if (cachedStr == null) return [];

    try {
      final Map<String, dynamic> cacheMap = jsonDecode(cachedStr);
      return cacheMap.values.map((e) => FcFlag.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  Future<void> saveMaintenance(FcMaintenance maintenance) async {
    await _box.put('maintenance', jsonEncode(maintenance.toJson()));
  }

  FcMaintenance? getMaintenance() {
    final String? cachedStr = _box.get('maintenance');
    if (cachedStr == null) return null;
    try {
      return FcMaintenance.fromJson(jsonDecode(cachedStr));
    } catch (_) {
      return null;
    }
  }

  Future<void> saveVersionRules(FcVersionRules rules) async {
    await _box.put('version_rules', jsonEncode(rules.toJson()));
  }

  FcVersionRules? getVersionRules() {
    final String? cachedStr = _box.get('version_rules');
    if (cachedStr == null) return null;
    try {
      return FcVersionRules.fromJson(jsonDecode(cachedStr));
    } catch (_) {
      return null;
    }
  }

  Future<void> saveAnnouncement(FcAnnouncement? announcement) async {
    if (announcement == null) {
      await _box.delete('announcement');
    } else {
      await _box.put('announcement', jsonEncode(announcement.toJson()));
    }
  }

  FcAnnouncement? getAnnouncement() {
    final String? cachedStr = _box.get('announcement');
    if (cachedStr == null) return null;
    try {
      return FcAnnouncement.fromJson(jsonDecode(cachedStr));
    } catch (_) {
      return null;
    }
  }

  Future<void> clear() async {
    await _box.clear();
  }
}
