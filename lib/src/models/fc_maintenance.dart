/// Represents the maintenance mode configuration for the app.
class FcMaintenance {
  /// Whether maintenance mode is globally enabled.
  final bool enabled;

  /// The title to display on the maintenance screen.
  final String title;

  /// The descriptive message to display on the maintenance screen.
  final String message;

  /// Whether to show a retry button on the maintenance screen.
  final bool showRetryButton;

  /// A list of exact version strings that are exempt from maintenance mode (e.g. for QA testing).
  final List<String> allowedVersions;

  /// Creates a new [FcMaintenance] instance.
  const FcMaintenance({
    required this.enabled,
    required this.title,
    required this.message,
    this.showRetryButton = true,
    this.allowedVersions = const [],
  });

  /// Creates a [FcMaintenance] from a JSON map.
  factory FcMaintenance.fromJson(Map<String, dynamic> json) {
    return FcMaintenance(
      enabled: json['enabled'] as bool? ?? false,
      title: json['title'] as String? ?? 'Under Maintenance',
      message: json['message'] as String? ??
          'We are currently performing maintenance. Please try again later.',
      showRetryButton: json['show_retry_button'] as bool? ?? true,
      allowedVersions: (json['allowed_versions'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
    );
  }

  /// Converts this [FcMaintenance] to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'enabled': enabled,
      'title': title,
      'message': message,
      'show_retry_button': showRetryButton,
      'allowed_versions': allowedVersions,
    };
  }

  /// Creates a copy of this [FcMaintenance] with given fields replaced.
  FcMaintenance copyWith({
    bool? enabled,
    String? title,
    String? message,
    bool? showRetryButton,
    List<String>? allowedVersions,
  }) {
    return FcMaintenance(
      enabled: enabled ?? this.enabled,
      title: title ?? this.title,
      message: message ?? this.message,
      showRetryButton: showRetryButton ?? this.showRetryButton,
      allowedVersions: allowedVersions ?? this.allowedVersions,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FcMaintenance &&
          runtimeType == other.runtimeType &&
          enabled == other.enabled &&
          title == other.title &&
          message == other.message &&
          showRetryButton == other.showRetryButton &&
          allowedVersions.toString() == other.allowedVersions.toString();

  @override
  int get hashCode =>
      enabled.hashCode ^
      title.hashCode ^
      message.hashCode ^
      showRetryButton.hashCode ^
      allowedVersions.hashCode;

  @override
  String toString() {
    return 'FcMaintenance(enabled: $enabled, title: $title, message: $message, showRetryButton: $showRetryButton, allowedVersions: $allowedVersions)';
  }
}
