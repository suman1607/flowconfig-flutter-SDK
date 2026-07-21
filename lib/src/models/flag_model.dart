/// Represents a feature flag from FlowConfig.
class FcFlag {
  /// The unique name/key of the feature flag.
  final String name;

  /// Whether the flag is enabled globally.
  final bool enabled;

  /// The percentage (0-100) of users that should see this feature.
  final int rolloutPercentage;

  /// Creates a new [FcFlag] instance.
  const FcFlag({
    required this.name,
    required this.enabled,
    required this.rolloutPercentage,
  });

  /// Creates a [FcFlag] from a JSON map.
  factory FcFlag.fromJson(Map<String, dynamic> json) {
    return FcFlag(
      name: json['name'] as String,
      enabled: json['enabled'] as bool? ?? false,
      rolloutPercentage: json['rollout_percentage'] as int? ?? 0,
    );
  }

  /// Converts this [FcFlag] to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'enabled': enabled,
      'rollout_percentage': rolloutPercentage,
    };
  }

  /// Creates a copy of this [FcFlag] with given fields replaced.
  FcFlag copyWith({
    String? name,
    bool? enabled,
    int? rolloutPercentage,
  }) {
    return FcFlag(
      name: name ?? this.name,
      enabled: enabled ?? this.enabled,
      rolloutPercentage: rolloutPercentage ?? this.rolloutPercentage,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FcFlag &&
          runtimeType == other.runtimeType &&
          name == other.name &&
          enabled == other.enabled &&
          rolloutPercentage == other.rolloutPercentage;

  @override
  int get hashCode =>
      name.hashCode ^ enabled.hashCode ^ rolloutPercentage.hashCode;

  @override
  String toString() =>
      'FcFlag(name: $name, enabled: $enabled, rolloutPercentage: $rolloutPercentage)';
}
