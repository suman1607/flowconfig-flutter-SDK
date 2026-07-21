import '../../models/fc_version_rules.dart';
import '../../core/cache_manager.dart';

enum VersionStatus { upToDate, updateAvailable, updateRequired }

class VersionManager {
  final CacheManager _cacheManager;

  VersionManager(this._cacheManager);

  FcVersionRules get _rules => _cacheManager.getVersionRules() ?? FcVersionRules(updateType: 'optional');

  VersionStatus checkVersion(String currentVersion) {
    if (_rules.minVersion != null && _isBelow(currentVersion, _rules.minVersion!)) {
      return _rules.updateType == 'required' 
        ? VersionStatus.updateRequired 
        : VersionStatus.updateAvailable;
    }
    
    if (_rules.latestVersion != null && _isBelow(currentVersion, _rules.latestVersion!)) {
      return VersionStatus.updateAvailable;
    }
    
    return VersionStatus.upToDate;
  }

  // Simple semver comparison: "1.2.3" vs "2.0.0"
  bool _isBelow(String current, String minimum) {
    try {
      final c = current.split('.').map((e) => int.tryParse(e) ?? 0).toList();
      final m = minimum.split('.').map((e) => int.tryParse(e) ?? 0).toList();

      // Ensure lengths match for comparison
      while (c.length < 3) {
        c.add(0);
      }
      while (m.length < 3) {
        m.add(0);
      }

      for (int i = 0; i < 3; i++) {
        if (c[i] < m[i]) return true;
        if (c[i] > m[i]) return false;
      }
      return false;
    } catch (_) {
      return false; // Fallback in case of weird formats
    }
  }

  String? get playStoreUrl => _rules.playStoreUrl;
  String? get appStoreUrl => _rules.appStoreUrl;
  String? get customMessage => _rules.customMessage;
}
