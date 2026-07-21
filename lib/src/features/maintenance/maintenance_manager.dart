import '../../models/fc_maintenance.dart';
import '../../core/cache_manager.dart';

class MaintenanceManager {
  final CacheManager _cacheManager;

  MaintenanceManager(this._cacheManager);

  FcMaintenance get _maintenance => _cacheManager.getMaintenance() ?? FcMaintenance(enabled: false, title: '', message: '', showRetryButton: true, allowedVersions: []);

  bool get isEnabled => _maintenance.enabled;
  FcMaintenance get status => _maintenance;

  /// Check if current app version bypasses maintenance
  bool shouldShowMaintenance(String currentAppVersion) {
    if (!_maintenance.enabled) return false;
    if (_maintenance.allowedVersions.contains(currentAppVersion)) return false;
    return true;
  }
}
