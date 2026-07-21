/// Represents a dynamic in-app announcement.
class FcAnnouncement {
  /// The unique identifier of the announcement.
  final String id;

  /// The main title of the announcement.
  final String title;

  /// The body text of the announcement.
  final String description;

  /// Optional text for an actionable button.
  final String? buttonText;

  /// The action type for the button (e.g. 'url', 'none').
  final String? buttonActionType;

  /// The value associated with the action (e.g. a deep link URL).
  final String? buttonActionValue;

  /// Whether the announcement is currently enabled.
  final bool enabled;

  /// Optional start date. The announcement shouldn't be shown before this.
  final DateTime? startAt;

  /// Optional end date. The announcement shouldn't be shown after this.
  final DateTime? endAt;

  /// Creates a new [FcAnnouncement] instance.
  const FcAnnouncement({
    required this.id,
    required this.title,
    required this.description,
    this.buttonText,
    this.buttonActionType,
    this.buttonActionValue,
    this.enabled = true,
    this.startAt,
    this.endAt,
  });

  /// Creates a [FcAnnouncement] from a JSON map.
  factory FcAnnouncement.fromJson(Map<String, dynamic> json) {
    return FcAnnouncement(
      id: json['id']?.toString() ?? '',
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      buttonText: json['button_text'] as String?,
      buttonActionType: json['button_action_type'] as String?,
      buttonActionValue: json['button_action_value'] as String?,
      enabled: json['enabled'] as bool? ?? true,
      startAt:
          json['start_at'] != null ? DateTime.tryParse(json['start_at']) : null,
      endAt: json['end_at'] != null ? DateTime.tryParse(json['end_at']) : null,
    );
  }

  /// Converts this [FcAnnouncement] to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'button_text': buttonText,
      'button_action_type': buttonActionType,
      'button_action_value': buttonActionValue,
      'enabled': enabled,
      'start_at': startAt?.toIso8601String(),
      'end_at': endAt?.toIso8601String(),
    };
  }

  /// Creates a copy of this [FcAnnouncement] with given fields replaced.
  FcAnnouncement copyWith({
    String? id,
    String? title,
    String? description,
    String? buttonText,
    String? buttonActionType,
    String? buttonActionValue,
    bool? enabled,
    DateTime? startAt,
    DateTime? endAt,
  }) {
    return FcAnnouncement(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      buttonText: buttonText ?? this.buttonText,
      buttonActionType: buttonActionType ?? this.buttonActionType,
      buttonActionValue: buttonActionValue ?? this.buttonActionValue,
      enabled: enabled ?? this.enabled,
      startAt: startAt ?? this.startAt,
      endAt: endAt ?? this.endAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FcAnnouncement &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          title == other.title &&
          description == other.description &&
          buttonText == other.buttonText &&
          buttonActionType == other.buttonActionType &&
          buttonActionValue == other.buttonActionValue &&
          enabled == other.enabled &&
          startAt == other.startAt &&
          endAt == other.endAt;

  @override
  int get hashCode =>
      id.hashCode ^
      title.hashCode ^
      description.hashCode ^
      buttonText.hashCode ^
      buttonActionType.hashCode ^
      buttonActionValue.hashCode ^
      enabled.hashCode ^
      startAt.hashCode ^
      endAt.hashCode;

  @override
  String toString() {
    return 'FcAnnouncement(id: $id, title: $title, description: $description, buttonText: $buttonText, buttonActionType: $buttonActionType, buttonActionValue: $buttonActionValue, enabled: $enabled, startAt: $startAt, endAt: $endAt)';
  }
}
