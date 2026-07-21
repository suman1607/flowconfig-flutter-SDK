import '../models/flag_model.dart';
import 'cache_manager.dart';

class FlagManager {
  final CacheManager _cacheManager;
  final String _deviceId;

  FlagManager(this._cacheManager, this._deviceId);

  bool isEnabled(String flagName) {
    final flags = _cacheManager.getFlags();
    final flag = flags.firstWhere(
      (f) => f.name == flagName,
      orElse: () =>
          FcFlag(name: flagName, enabled: false, rolloutPercentage: 0),
    );

    if (!flag.enabled) return false;
    if (flag.rolloutPercentage == 100) return true;
    if (flag.rolloutPercentage == 0) return false;

    // Consistent hash — same device always gets same result for same flag
    // Uses deviceId so result is stable across app restarts
    final hash = _consistentHash(_deviceId, flagName);
    return hash < flag.rolloutPercentage;
  }

  // Private: generate consistent 0-99 value for device+flag combo
  int _consistentHash(String deviceId, String flagName) {
    final input = '$deviceId:$flagName';
    int hash = 0;
    for (final char in input.codeUnits) {
      hash = (hash * 31 + char) & 0xFFFFFFFF;
    }
    return hash % 100;
  }

  List<FcFlag> get allFlags => List.unmodifiable(_cacheManager.getFlags());
}
