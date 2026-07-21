/// Represents a single configuration value from FlowConfig.
class FcConfig {
  /// The unique key for this configuration.
  final String key;

  /// The value of this configuration, which can be of any type (String, int, bool, Map).
  final dynamic value;

  /// Creates a new [FcConfig] instance.
  const FcConfig({
    required this.key,
    required this.value,
  });

  /// Creates a [FcConfig] from a JSON map.
  factory FcConfig.fromJson(Map<String, dynamic> json) {
    return FcConfig(
      key: json['key'] as String,
      value: json['value'],
    );
  }

  /// Converts this [FcConfig] to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'key': key,
      'value': value,
    };
  }

  /// Creates a copy of this [FcConfig] with given fields replaced.
  FcConfig copyWith({
    String? key,
    dynamic value,
  }) {
    return FcConfig(
      key: key ?? this.key,
      value: value ?? this.value,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FcConfig &&
          runtimeType == other.runtimeType &&
          key == other.key &&
          value == other.value;

  @override
  int get hashCode => key.hashCode ^ value.hashCode;

  @override
  String toString() => 'FcConfig(key: $key, value: $value)';
}
