import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../models/fc_analytics_event.dart';
import '../../core/flowconfig_core.dart';

class AnalyticsManager {
  final FlowConfigCore core;
  final List<FcAnalyticsEvent> _queue = [];
  Timer? _uploadTimer;

  final String _sdkVersion = '0.1.0';
  final String _appVersion =
      'unknown'; // In a real SDK, we'd use package_info_plus
  final String _platform =
      'flutter'; // In a real SDK, we'd use device_info_plus
  late final String _sessionId;

  AnalyticsManager(this.core) {
    _sessionId =
        '\${DateTime.now().millisecondsSinceEpoch}_\${1000 + DateTime.now().millisecond}';
  }

  void track(String eventType, {Map<String, dynamic>? data}) {
    final deviceId = core.cacheManager.getDeviceId();

    _queue.add(FcAnalyticsEvent(
      name: eventType,
      data: {
        ...(data ?? {}),
        'sdk_version': _sdkVersion,
        'app_version': _appVersion,
        'platform': _platform,
        'device_id': deviceId,
        'session_id': _sessionId,
      },
      timestamp: DateTime.now().toUtc(),
    ));

    // Upload when queue reaches 10 events
    if (_queue.length >= 10) {
      _uploadBatch();
    }
  }

  void startPeriodicUpload() {
    _uploadTimer?.cancel();
    _uploadTimer = Timer.periodic(
      const Duration(seconds: 60),
      (_) => _uploadBatch(),
    );
  }

  Future<void> _uploadBatch() async {
    if (_queue.isEmpty) return;

    final batch = List<FcAnalyticsEvent>.from(_queue);
    _queue.clear();

    try {
      // The endpoint is likely https://.../functions/v1/sdk-bootstrap
      // We need to replace sdk-bootstrap with sdk-analytics
      final endpointUrl =
          core.endpoint.replaceFirst('sdk-bootstrap', 'sdk-analytics');

      final response = await http
          .post(
            Uri.parse(endpointUrl),
            headers: {
              'Content-Type': 'application/json',
              'x-sdk-key': core.sdkKey,
            },
            body: jsonEncode({
              'events': batch.map((e) => e.toJson()).toList(),
            }),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        throw Exception('Failed to upload analytics');
      }
    } catch (e) {
      // On failure: put events back in queue (up to max 500)
      if (_queue.length < 500) {
        _queue.insertAll(0, batch);
      }
    }
  }

  // Upload remaining events on app pause/dispose
  Future<void> flush() async => _uploadBatch();

  void dispose() {
    _uploadTimer?.cancel();
    flush();
  }
}
