import 'package:flutter_test/flutter_test.dart';
import 'package:flowconfig_flutter/src/core/flag_manager.dart';
import 'package:flowconfig_flutter/src/models/flag_model.dart';

void main() {
  test('isEnabled returns false if flag disabled', () {
    final flags = [const FcFlag(name: 'feat', enabled: false, rolloutPercentage: 100)];
    final flagManager = FlagManager(flags, 'device-123');
    expect(flagManager.isEnabled('feat'), false);
  });

  test('isEnabled returns true if rollout = 100', () {
    final flags = [const FcFlag(name: 'feat', enabled: true, rolloutPercentage: 100)];
    final flagManager = FlagManager(flags, 'device-123');
    expect(flagManager.isEnabled('feat'), true);
  });

  test('isEnabled returns false if rollout = 0', () {
    final flags = [const FcFlag(name: 'feat', enabled: true, rolloutPercentage: 0)];
    final flagManager = FlagManager(flags, 'device-123');
    expect(flagManager.isEnabled('feat'), false);
  });

  test('isEnabled is consistent for same deviceId + flagName', () {
    final flags = [const FcFlag(name: 'feat', enabled: true, rolloutPercentage: 50)];
    final flagManager1 = FlagManager(flags, 'device-123');
    final flagManager2 = FlagManager(flags, 'device-123');
    final result1 = flagManager1.isEnabled('feat');
    final result2 = flagManager2.isEnabled('feat');
    expect(result1, result2);
  });

  test('isEnabled returns false for unknown flag', () {
    final flagManager = FlagManager([], 'device-123');
    expect(flagManager.isEnabled('unknown'), false);
  });
}
