import 'dart:convert';
import 'package:http/http.dart' as http;
import 'flowconfig_core.dart';
import '../models/config_model.dart';
import '../models/flag_model.dart';
import '../models/fc_maintenance.dart';
import '../models/fc_version_rules.dart';
import '../models/fc_announcement.dart';

class BootstrapManager {
  final FlowConfigCore core;

  BootstrapManager(this.core);

  Future<void> fetchConfigs() async {
    try {
      final response = await http.get(
        Uri.parse(core.endpoint),
        headers: {
          'x-sdk-key': core.sdkKey,
          'x-sdk-version': '0.1.0',
          'x-platform':
              'flutter', // we can use device_info_plus for actual platform
        },
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 401) {
        // SDK Key Revoked
        core.setKeyRevoked();
        return; // Fall back to cache seamlessly
      }

      if (response.statusCode == 200) {
        final Map<String, dynamic> body = jsonDecode(response.body);

        if (body['success'] == true) {
          core.analyticsManager.track('bootstrap_completed');
          final data = body['data'];

          if (data['configs'] != null) {
            final List<dynamic> configsList = data['configs'];
            final configs =
                configsList.map((e) => FcConfig.fromJson(e)).toList();
            await core.cacheManager.saveConfigs(configs);
          }
          if (data['feature_flags'] != null) {
            final List<dynamic> flagsList = data['feature_flags'];
            final flags = flagsList.map((e) => FcFlag.fromJson(e)).toList();
            await core.cacheManager.saveFlags(flags);
          }
          if (data['maintenance'] != null) {
            await core.cacheManager
                .saveMaintenance(FcMaintenance.fromJson(data['maintenance']));
          }
          if (data['version_rules'] != null) {
            await core.cacheManager.saveVersionRules(
                FcVersionRules.fromJson(data['version_rules']));
          }
          if (data['announcement'] != null) {
            await core.cacheManager.saveAnnouncement(
                FcAnnouncement.fromJson(data['announcement']));
          } else {
            await core.cacheManager.saveAnnouncement(null);
          }
        }
      } else {
        throw Exception('Failed to load configs: \${response.statusCode}');
      }
    } catch (e) {
      core.analyticsManager.track('sdk_error', data: {'error': e.toString()});
      rethrow;
    }
  }
}
