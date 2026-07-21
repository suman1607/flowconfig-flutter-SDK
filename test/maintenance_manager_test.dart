import 'package:flutter_test/flutter_test.dart';
import 'package:flowconfig_flutter/src/features/maintenance/maintenance_manager.dart';
import 'package:flowconfig_flutter/src/models/fc_maintenance.dart';

void main() {
  test('shouldShowMaintenance false if disabled', () {
    final manager = MaintenanceManager(const FcMaintenance(
      enabled: false,
      title: 'Maintenance',
      message: 'Down',
    ));
    expect(manager.shouldShowMaintenance('1.0.0'), false);
  });

  test('shouldShowMaintenance false if version in allowedVersions', () {
    final manager = MaintenanceManager(const FcMaintenance(
      enabled: true,
      title: 'Maintenance',
      message: 'Down',
      allowedVersions: ['1.2.0'],
    ));
    expect(manager.shouldShowMaintenance('1.2.0'), false);
  });

  test('shouldShowMaintenance true if enabled and version not allowed', () {
    final manager = MaintenanceManager(const FcMaintenance(
      enabled: true,
      title: 'Maintenance',
      message: 'Down',
      allowedVersions: ['1.2.0'],
    ));
    expect(manager.shouldShowMaintenance('1.0.0'), true);
  });
}
