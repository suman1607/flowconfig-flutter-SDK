import 'dart:async';
import 'bootstrap_manager.dart';
import 'cache_manager.dart';
import 'config_manager.dart';

import 'flag_manager.dart';
import '../features/maintenance/maintenance_manager.dart';
import '../features/version/version_manager.dart';
import '../features/announcement/announcement_manager.dart';
import '../features/analytics/analytics_manager.dart';
import '../models/fc_maintenance.dart';
import '../models/fc_version_rules.dart';
import 'theme_manager.dart';

class FlowConfigCore {
  late final String sdkKey;
  late final String endpoint;

  late final CacheManager cacheManager;
  late final ConfigManager configManager;
  late final FlagManager flagManager;
  late final MaintenanceManager maintenanceManager;
  late final VersionManager versionManager;
  late final AnnouncementManager announcementManager;
  late final BootstrapManager bootstrapManager;
  late final AnalyticsManager analyticsManager;
  late final ThemeManager themeManager;

  final StreamController<void> _updateController =
      StreamController<void>.broadcast();
  Stream<void> get onConfigUpdated => _updateController.stream;

  void notifyConfigUpdated() {
    _updateController.add(null);
  }

  final StreamController<String> _errorController =
      StreamController<String>.broadcast();
  Stream<String> get onError => _errorController.stream;

  bool _initialized = false;
  bool _isKeyRevoked = false;
  bool get isKeyRevoked => _isKeyRevoked;

  void setKeyRevoked() {
    _isKeyRevoked = true;
    _errorController.add('SDK_002: SDK key revoked');
    print(
        '[FlowConfig] ⚠️ SDK key has been revoked. Update your .env file with the new SDK key and restart.');
  }

  Future<void> initialize({
    required String sdkKey,
    required String endpoint,
    Duration syncInterval = const Duration(minutes: 5),
    bool debugMode = false,
  }) async {
    if (_initialized) return;

    this.sdkKey = sdkKey;
    this.endpoint = endpoint;

    cacheManager = CacheManager();
    await cacheManager.init();

    configManager = ConfigManager(cacheManager);
    flagManager = FlagManager(cacheManager, cacheManager.getDeviceId());
    maintenanceManager = MaintenanceManager(cacheManager);
    versionManager = VersionManager(cacheManager);
    announcementManager = AnnouncementManager(cacheManager);
    themeManager = ThemeManager(
        null); // Assuming theme is part of config for now or handled similarly

    analyticsManager = AnalyticsManager(this);
    analyticsManager.startPeriodicUpload();
    analyticsManager.track('sdk_initialized');

    bootstrapManager = BootstrapManager(this);

    // Bootstrap in background, don't block initialization completely
    // but we can await it if we want strict first-fetch guarantee.
    // For optimal UX, we trigger fetch but return quickly if cached.
    try {
      await bootstrapManager.fetchConfigs();
    } catch (e) {
      if (debugMode) {
        // print('FlowConfig: Failed to fetch remote configs, using cache. Error: $e');
      }
    }

    _initialized = true;
  }

  void dispose() {
    _errorController.close();
    _updateController.close();
    analyticsManager.dispose();
  }
}
