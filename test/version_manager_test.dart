import 'package:flutter_test/flutter_test.dart';
import 'package:flowconfig_flutter/src/features/version/version_manager.dart';
import 'package:flowconfig_flutter/src/models/fc_version_rules.dart';

void main() {
  test('checkVersion returns upToDate correctly', () {
    final manager = VersionManager(const FcVersionRules(
      latestVersion: '1.0.0',
      minVersion: '0.9.0',
    ));
    expect(manager.checkVersion('1.0.0'), VersionStatus.upToDate);
    expect(manager.checkVersion('1.1.0'), VersionStatus.upToDate);
  });

  test('checkVersion returns updateAvailable correctly', () {
    final manager = VersionManager(const FcVersionRules(
      latestVersion: '1.1.0',
      minVersion: '1.0.0',
      updateType: 'optional',
    ));
    expect(manager.checkVersion('1.0.5'), VersionStatus.updateAvailable);
  });

  test('checkVersion returns updateRequired correctly', () {
    final manager = VersionManager(const FcVersionRules(
      latestVersion: '2.0.0',
      minVersion: '1.5.0',
      updateType: 'required',
    ));
    expect(manager.checkVersion('1.4.0'), VersionStatus.updateRequired);
  });

  test('checkVersion handles invalid versions gracefully', () {
    final manager = VersionManager(const FcVersionRules(
      latestVersion: 'invalid',
    ));
    expect(manager.checkVersion('1.0.0'), VersionStatus.upToDate);
  });
}
