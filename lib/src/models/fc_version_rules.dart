/// Represents version rules and force update configuration.
class FcVersionRules {
  /// The minimum version required to use the app.
  final String? minVersion;

  /// The latest available version of the app.
  final String? latestVersion;

  /// The update type: 'optional', 'required', or 'none'.
  final String updateType;

  /// A custom message to show on the update prompt.
  final String? customMessage;

  /// The Google Play Store URL for Android updates.
  final String? playStoreUrl;

  /// The Apple App Store URL for iOS updates.
  final String? appStoreUrl;

  /// Creates a new [FcVersionRules] instance.
  const FcVersionRules({
    this.minVersion,
    this.latestVersion,
    this.updateType = 'none',
    this.customMessage,
    this.playStoreUrl,
    this.appStoreUrl,
  });

  /// Creates a [FcVersionRules] from a JSON map.
  factory FcVersionRules.fromJson(Map<String, dynamic> json) {
    return FcVersionRules(
      minVersion: json['minimum_version'] as String?,
      latestVersion: json['latest_version'] as String?,
      updateType: json['update_type'] as String? ?? 'none',
      customMessage: json['custom_message'] as String?,
      playStoreUrl: json['play_store_url'] as String?,
      appStoreUrl: json['app_store_url'] as String?,
    );
  }

  /// Converts this [FcVersionRules] to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'minimum_version': minVersion,
      'latest_version': latestVersion,
      'update_type': updateType,
      'custom_message': customMessage,
      'play_store_url': playStoreUrl,
      'app_store_url': appStoreUrl,
    };
  }

  /// Creates a copy of this [FcVersionRules] with given fields replaced.
  FcVersionRules copyWith({
    String? minVersion,
    String? latestVersion,
    String? updateType,
    String? customMessage,
    String? playStoreUrl,
    String? appStoreUrl,
  }) {
    return FcVersionRules(
      minVersion: minVersion ?? this.minVersion,
      latestVersion: latestVersion ?? this.latestVersion,
      updateType: updateType ?? this.updateType,
      customMessage: customMessage ?? this.customMessage,
      playStoreUrl: playStoreUrl ?? this.playStoreUrl,
      appStoreUrl: appStoreUrl ?? this.appStoreUrl,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FcVersionRules &&
          runtimeType == other.runtimeType &&
          minVersion == other.minVersion &&
          latestVersion == other.latestVersion &&
          updateType == other.updateType &&
          customMessage == other.customMessage &&
          playStoreUrl == other.playStoreUrl &&
          appStoreUrl == other.appStoreUrl;

  @override
  int get hashCode =>
      minVersion.hashCode ^
      latestVersion.hashCode ^
      updateType.hashCode ^
      customMessage.hashCode ^
      playStoreUrl.hashCode ^
      appStoreUrl.hashCode;

  @override
  String toString() {
    return 'FcVersionRules(minVersion: $minVersion, latestVersion: $latestVersion, updateType: $updateType, customMessage: $customMessage, playStoreUrl: $playStoreUrl, appStoreUrl: $appStoreUrl)';
  }
}
