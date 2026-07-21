library flowconfig_flutter;

import 'package:flutter/material.dart';
import 'dart:async';

import 'src/core/flowconfig_core.dart';
import 'src/models/fc_maintenance.dart';
import 'src/models/fc_announcement.dart';
import 'src/models/fc_theme.dart';
import 'src/features/version/version_manager.dart';

export 'src/models/config_model.dart';
export 'src/models/flag_model.dart';
export 'src/models/fc_theme.dart';
export 'src/models/fc_maintenance.dart';
export 'src/models/fc_version_rules.dart';
export 'src/models/fc_announcement.dart';
export 'src/models/fc_analytics_event.dart';
export 'src/features/version/version_manager.dart' show VersionStatus;

/// FlowConfig — Remote Configuration SDK for Flutter
///
/// Initialize once in your main() function:
/// ```dart
/// void main() async {
///   WidgetsFlutterBinding.ensureInitialized();
///   await FlowConfig.initialize(sdkKey: 'your_sdk_key');
///   runApp(MyApp());
/// }
/// ```
class FlowConfig {
  static final FlowConfigCore _instance = FlowConfigCore();

  /// Initializes the FlowConfig SDK.
  ///
  /// Must be called once before any other FlowConfig methods.
  /// Loads cached configuration immediately, then syncs in background.
  ///
  /// [sdkKey] — Your project's public SDK key from FlowConfig dashboard.
  /// [baseUrl] — Custom base URL (optional, for self-hosted deployments).
  /// [syncInterval] — How often to sync in background. Default: 5 minutes.
  /// [debugMode] — Enable verbose logging. Default: false.
  ///
  /// Example:
  /// ```dart
  /// await FlowConfig.initialize(
  ///   sdkKey: 'fc_prod_xxxxxxxxxxxx',
  ///   debugMode: kDebugMode,
  /// );
  /// ```
  static Future<void> initialize({
    required String sdkKey,
    String? baseUrl,
    Duration syncInterval = const Duration(minutes: 5),
    bool debugMode = false,
  }) async {
    await _instance.initialize(
      sdkKey: sdkKey,
      endpoint: baseUrl ?? 'https://flowconfig.dev/api',
      syncInterval: syncInterval,
      debugMode: debugMode,
    );
  }

  /// Check if the SDK key has been revoked
  static bool get isKeyRevoked => _instance.isKeyRevoked;

  /// Stream of SDK errors
  static Stream<String> get onError => _instance.onError;

  /// Returns a String config value for the given key.
  ///
  /// Returns [defaultValue] if the key does not exist.
  ///
  /// Example:
  /// ```dart
  /// final title = FlowConfig.getString('app_title', defaultValue: 'My App');
  /// ```
  static String getString(String key, {String defaultValue = ''}) {
    return _instance.configManager.getString(key, defaultValue: defaultValue);
  }

  /// Returns an integer config value for the given key.
  ///
  /// Returns [defaultValue] if the key does not exist or cannot be parsed.
  ///
  /// Example:
  /// ```dart
  /// final maxItems = FlowConfig.getInt('max_items', defaultValue: 10);
  /// ```
  static int getInt(String key, {int defaultValue = 0}) {
    return _instance.configManager.getInt(key, defaultValue: defaultValue);
  }

  /// Returns a double config value for the given key.
  static double getDouble(String key, {double defaultValue = 0.0}) {
    return _instance.configManager.getDouble(key, defaultValue: defaultValue);
  }

  /// Returns a boolean config value for the given key.
  ///
  /// Example:
  /// ```dart
  /// if (FlowConfig.getBool('show_banner', defaultValue: false)) {
  ///   // show banner
  /// }
  /// ```
  static bool getBool(String key, {bool defaultValue = false}) {
    return _instance.configManager.getBool(key, defaultValue: defaultValue);
  }

  /// Returns a JSON map config value for the given key.
  static Map<String, dynamic> getJson(
    String key, {
    Map<String, dynamic> defaultValue = const {},
  }) {
    return _instance.configManager.getJson(key, defaultValue: defaultValue);
  }

  /// Returns a Flutter Color from a hex color config value.
  ///
  /// Accepts format: "#RRGGBB" or "#AARRGGBB"
  ///
  /// Example:
  /// ```dart
  /// final color = FlowConfig.getColor(
  ///   'primary_color',
  ///   defaultValue: Colors.blue,
  /// );
  /// ```
  static Color getColor(String key, {Color defaultValue = Colors.transparent}) {
    return _instance.configManager.getColor(key, defaultValue: defaultValue);
  }

  /// Returns a URL string config value for the given key.
  static String getUrl(String key, {String defaultValue = ''}) {
    return _instance.configManager.getUrl(key, defaultValue: defaultValue);
  }

  /// Returns true if a config key exists.
  static bool containsKey(String key) {
    return _instance.configManager.containsKey(key);
  }

  /// Evaluates a feature flag for the current device.
  ///
  /// Uses consistent hashing to ensure the same device
  /// always gets the same result for a given flag and rollout %.
  ///
  /// Returns false if the flag does not exist.
  ///
  /// Example:
  /// ```dart
  /// if (FlowConfig.isEnabled('new_checkout_flow')) {
  ///   Navigator.push(context, NewCheckoutRoute());
  /// }
  /// ```
  static bool isEnabled(String flagName) {
    return _instance.flagManager.isEnabled(flagName);
  }

  /// Returns the current maintenance status.
  ///
  /// Example:
  /// ```dart
  /// if (FlowConfig.shouldShowMaintenance(currentVersion)) {
  ///   return MaintenanceScreen();
  /// }
  /// ```
  static bool shouldShowMaintenance(String currentAppVersion) {
    return _instance.maintenanceManager
        .shouldShowMaintenance(currentAppVersion);
  }

  /// Returns the full maintenance configuration.
  static FcMaintenance get maintenanceStatus {
    return _instance.maintenanceManager.status;
  }

  /// Checks if the current app version requires an update.
  ///
  /// Returns [VersionStatus.upToDate], [VersionStatus.updateAvailable],
  /// or [VersionStatus.updateRequired].
  ///
  /// Example:
  /// ```dart
  /// final status = FlowConfig.checkVersion('1.0.0');
  /// if (status == VersionStatus.updateRequired) {
  ///   showForceUpdateScreen();
  /// }
  /// ```
  static VersionStatus checkVersion(String currentAppVersion) {
    return _instance.versionManager.checkVersion(currentAppVersion);
  }

  /// Returns the Play Store URL configured in FlowConfig dashboard.
  static String? get playStoreUrl => _instance.versionManager.playStoreUrl;

  /// Returns the App Store URL configured in FlowConfig dashboard.
  static String? get appStoreUrl => _instance.versionManager.appStoreUrl;

  /// Returns a custom force-update message.
  static String? get customMessage => _instance.versionManager.customMessage;

  /// Returns the current active announcement, or null if none.
  ///
  /// Example:
  /// ```dart
  /// final announcement = FlowConfig.currentAnnouncement;
  /// if (announcement != null) {
  ///   showAnnouncementBanner(announcement);
  /// }
  /// ```
  static FcAnnouncement? get currentAnnouncement {
    return _instance.announcementManager.current;
  }

  /// Returns true if there is an active announcement.
  static bool get hasAnnouncement {
    return _instance.announcementManager.hasAnnouncement;
  }

  /// Returns the current theme configuration.
  static FcTheme get currentTheme {
    return _instance.themeManager.currentTheme;
  }

  /// Manually triggers a configuration sync.
  ///
  /// Useful after returning from background or on pull-to-refresh.
  ///
  /// Example:
  /// ```dart
  /// await FlowConfig.refresh();
  /// ```
  static Future<void> refresh() async {
    if (_instance.isKeyRevoked) {
      // print('[FlowConfig] Cannot refresh: SDK key is revoked.');
      return;
    }
    await _instance.bootstrapManager.fetchConfigs();
  }

  /// Stream that emits when configuration is updated from server.
  ///
  /// Example:
  /// ```dart
  /// FlowConfig.onConfigUpdated.listen((_) {
  ///   setState(() {}); // rebuild with new config
  /// });
  /// ```
  static Stream<void> get onConfigUpdated => _instance.onConfigUpdated;

  /// Tracks a custom analytics event.
  ///
  /// Example:
  /// ```dart
  /// FlowConfig.track('purchase_completed', data: {
  ///   'amount': 99.99,
  ///   'currency': 'USD',
  /// });
  /// ```
  static void track(String eventName, {Map<String, dynamic>? data}) {
    _instance.analyticsManager.track(eventName, data: data);
  }

  /// Clears all cached FlowConfig data.
  /// Use with caution — next app start will require network.
  static Future<void> clearCache() async {
    await _instance.cacheManager.clear();
  }

  /// Disposes the FlowConfig SDK. Call in app dispose if needed.
  static void dispose() {
    _instance.dispose();
  }
}
