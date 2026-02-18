import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AppThemeMode { system, light, dark }

class ColorProvider extends ChangeNotifier with WidgetsBindingObserver {
  static const _prefKey = "appThemeMode";
  static const _remindersKey = 'shoppingRemindersEnabled';

  AppThemeMode _mode = AppThemeMode.dark;
  bool _reminders = true;

  // cache current platform (system) brightness → lets us avoid BuildContext
  bool _systemIsDark =
      WidgetsBinding.instance.platformDispatcher.platformBrightness ==
      Brightness.dark;

  ColorProvider() {
    WidgetsBinding.instance.addObserver(this);
    _load();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // called when system theme changes (no context needed)
  @override
  void didChangePlatformBrightness() {
    final nowDark =
        WidgetsBinding.instance.platformDispatcher.platformBrightness ==
        Brightness.dark;
    if (_systemIsDark != nowDark) {
      _systemIsDark = nowDark;
      if (_mode == AppThemeMode.system) notifyListeners();
    }
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();

    // Retrieve saved index, but default to DARK (index of AppThemeMode.dark)
    final idx = p.getInt(_prefKey);

    if (idx == null) {
      // nothing saved yet → set dark mode as default
      _mode = AppThemeMode.light;
    } else {
      // use saved mode safely
      _mode = AppThemeMode.values[idx.clamp(0, AppThemeMode.values.length - 1)];
    }

    // Load reminders or default true
    _reminders = p.getBool(_remindersKey) ?? true;

    notifyListeners();
  }

  Future<void> setThemeMode(AppThemeMode m) async {
    if (_mode == m) return;
    _mode = m;
    final p = await SharedPreferences.getInstance();
    await p.setInt(_prefKey, _mode.index);
    notifyListeners();
  }

  Future<void> setTheme(bool isDark) async {
    final newMode = isDark ? AppThemeMode.dark : AppThemeMode.light;
    await setThemeMode(newMode);
  }

  Future<void> setReminders(bool v) async {
    _reminders = v;
    final p = await SharedPreferences.getInstance();
    await p.setBool(_remindersKey, v);
    notifyListeners();
  }

  AppThemeMode get mode => _mode;
  bool get remindersEnabled => _reminders;

  /// Single boolean you can use everywhere — no context required.
  bool get isDark {
    switch (_mode) {
      case AppThemeMode.dark:
        return true;
      case AppThemeMode.light:
        return false;
      case AppThemeMode.system:
        return _systemIsDark;
    }
  }

  // ===== COLORS (context-free, match your snippet) =====
  Color get primary =>
      isDark ? const Color(0xffBB86FC) : const Color(0xffBB86FC);
  Color get background =>
      isDark ? const Color(0xFF12100E) : const Color(0xFFF5F1E8);
  Color get white => isDark ? const Color(0xFFFFFFFF) : const Color(0xFF2C1810);
  Color get black => isDark ? const Color(0xFF2C1810) : const Color(0xFFFFFFFF);
  Color get white20 => isDark
      ? const Color(0xFFFFFFFF).withOpacity(.16)
      : const Color(0xFF2C1810).withOpacity(.16);
  Color get white60 => isDark
      ? const Color(0xFFF5F5F5).withOpacity(.64)
      : const Color(0xFF2C1810).withOpacity(.64);

  Color get track => isDark
      ? const Color(0xFFFFFFFF).withOpacity(.08)
      : const Color(0xFF2C1810).withOpacity(.08);
  Color get track2 =>
      isDark ? const Color(0xFF12100E) : const Color(0xFFF5F1E8);
  Color get track1 =>
      isDark ? const Color(0xFF525252) : const Color(0xFFD5D9DD);
  Color get card => isDark ? const Color(0xFF1E1E1E) : const Color(0xffEBE7DC);
  Color get onTrack =>
      isDark ? const Color(0xff6E6E6E) : const Color(0xffB8BDC3);

  Color get secondary =>
      isDark ? const Color(0xFF8B6CFF) : const Color(0xFF642CFF);

  Color get text => isDark ? Colors.white : const Color(0xFF2C1810);
  Color get textMuted =>
      isDark ? const Color(0xFFB5B8BF) : const Color(0xFF2C1810).withOpacity(0.4);

  Color get subText =>
      isDark ? const Color(0xFFB0B0B0) : const Color(0xFF2C1810).withOpacity(0.4);

  // Additional colors for UI components
  Color get textColor => isDark ? Colors.white : const Color(0xFF2C1810);
  Color get cardColor =>
      isDark ? Color(0xff1C1814) : const Color(0xffEBE7DC);
  
  // Text color for book edit/detail pages
  Color get bookTextColor => isDark ? Colors.white : const Color(0xFF3E2723);
  
  // Card color for book edit/detail pages
  Color get bookCardColor => isDark ? Colors.white.withOpacity(0.1) : Colors.white;
  
  // Selected colors for filters/buttons
  Color get selectedBgColor => isDark ? textColor : const Color(0xff2C1810);
  Color get selectedTextColor => isDark ? background : Colors.white;
  
  // Common static colors (used across pages)
  Color get darkBrown => const Color(0xff2C1810);
  Color get lightBeige => const Color(0xffEBE7DC);
  
  // Book color palette (static - same for all themes)
  List<Color> get bookColorPalette => const [
    Color(0xFF1A4422),
    Color(0xFF26441A),
    Color(0xFF443F1A),
    Color(0xFF44301A),
    Color(0xFF44221A),
    Color(0xFF441A1A),
    Color(0xFF441A3E),
    Color(0xFF371A44),
    Color(0xFF1F1A44),
    Color(0xFF1A3944),
    Color(0xFF1A443A),
    Color(0xFF1A442B),
  ];

  // Navigation bar colors
  Color get navBarSelectedContainer => isDark 
      ? const Color(0xFFE8DFD6) 
      : const Color(0xFF2C1810);
  
  Color get navBarUnselectedContainer => isDark 
      ? const Color(0xFF1C1814) 
      : const Color(0xFFEBE7DC);
  
  Color get navBarSelectedIcon => isDark 
      ? const Color(0xFF12100E) 
      : const Color(0xFFF5F1E8);
  
  Color get navBarUnselectedIcon => isDark 
      ? const Color(0xFFE8DFD6).withOpacity(0.4) 
      : const Color(0xFF2C1810).withOpacity(0.4);
}
