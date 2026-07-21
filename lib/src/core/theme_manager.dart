import '../models/fc_theme.dart';

class ThemeManager {
  FcTheme? _currentTheme;

  ThemeManager(this._currentTheme);

  FcTheme get currentTheme => _currentTheme ?? FcTheme(colors: {}, fonts: {});

  void updateTheme(FcTheme? newTheme) {
    _currentTheme = newTheme;
  }
}
