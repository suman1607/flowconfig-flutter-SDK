/// Represents a tracked analytics event.
class FcAnalyticsEvent {
  /// The name of the tracked event.
  final String name;

  /// The timestamp when the event occurred.
  final DateTime timestamp;

  /// Optional payload of custom data associated with the event.
  final Map<String, dynamic>? data;

  /// Creates a new [FcAnalyticsEvent] instance.
  const FcAnalyticsEvent({
    required this.name,
    required this.timestamp,
    this.data,
  });

  /// Creates a [FcAnalyticsEvent] from a JSON map.
  factory FcAnalyticsEvent.fromJson(Map<String, dynamic> json) {
    return FcAnalyticsEvent(
      name: json['name'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      data: json['data'] as Map<String, dynamic>?,
    );
  }

  /// Converts this [FcAnalyticsEvent] to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'timestamp': timestamp.toUtc().toIso8601String(),
      if (data != null) 'data': data,
    };
  }

  /// Creates a copy of this [FcAnalyticsEvent] with given fields replaced.
  FcAnalyticsEvent copyWith({
    String? name,
    DateTime? timestamp,
    Map<String, dynamic>? data,
  }) {
    return FcAnalyticsEvent(
      name: name ?? this.name,
      timestamp: timestamp ?? this.timestamp,
      data: data ?? this.data,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FcAnalyticsEvent &&
          runtimeType == other.runtimeType &&
          name == other.name &&
          timestamp == other.timestamp &&
          data.toString() == other.data.toString();

  @override
  int get hashCode => name.hashCode ^ timestamp.hashCode ^ data.hashCode;

  @override
  String toString() =>
      'FcAnalyticsEvent(name: $name, timestamp: $timestamp, data: $data)';
}
