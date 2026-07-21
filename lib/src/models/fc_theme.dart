/// Represents a dynamic theme configuration.
class FcTheme {
  /// A map of color keys to hex color strings.
  final Map<String, String> colors;

  /// A map of font keys to font family names.
  final Map<String, String> fonts;

  /// Creates a new [FcTheme] instance.
  const FcTheme({
    required this.colors,
    required this.fonts,
  });

  /// Creates a [FcTheme] from a JSON map.
  factory FcTheme.fromJson(Map<String, dynamic> json) {
    return FcTheme(
      colors: Map<String, String>.from(json['colors'] ?? {}),
      fonts: Map<String, String>.from(json['fonts'] ?? {}),
    );
  }

  /// Converts this [FcTheme] to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'colors': colors,
      'fonts': fonts,
    };
  }

  /// Creates a copy of this [FcTheme] with given fields replaced.
  FcTheme copyWith({
    Map<String, String>? colors,
    Map<String, String>? fonts,
  }) {
    return FcTheme(
      colors: colors ?? this.colors,
      fonts: fonts ?? this.fonts,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FcTheme &&
          runtimeType == other.runtimeType &&
          colors.toString() == other.colors.toString() &&
          fonts.toString() == other.fonts.toString();

  @override
  int get hashCode => colors.hashCode ^ fonts.hashCode;

  @override
  String toString() => 'FcTheme(colors: $colors, fonts: $fonts)';
}
