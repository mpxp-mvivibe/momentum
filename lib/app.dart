import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'views/dashboard_screen.dart';

class MomentumApp extends StatefulWidget {
  final int savedTheme;
  final String savedCity;
  final int savedAccent;
  final double savedGlassOpacity;
  final int savedDashboardMode;
  final String savedFontFamily;
  final bool savedSoundHaptics;
  final bool savedTouchId;
  final String savedQuickNotes;

  const MomentumApp({
    this.savedTheme = 0,
    this.savedCity = 'Paris',
    this.savedAccent = 0,
    this.savedGlassOpacity = 0.85,
    this.savedDashboardMode = 0,
    this.savedFontFamily = 'Inter',
    this.savedSoundHaptics = true,
    this.savedTouchId = false,
    this.savedQuickNotes = '',
    super.key,
  });

  @override
  State<MomentumApp> createState() => _MomentumAppState();
}

class _MomentumAppState extends State<MomentumApp> {
  late int _themeMode;
  late String _city;
  late int _accentColorIndex;
  late double _glassOpacity;
  late int _dashboardMode;
  late String _fontFamily;
  late bool _soundHaptics;
  late bool _touchId;
  late String _quickNotes;

  @override
  void initState() {
    super.initState();
    _themeMode = widget.savedTheme;
    _city = widget.savedCity;
    _accentColorIndex = widget.savedAccent;
    _glassOpacity = widget.savedGlassOpacity;
    _dashboardMode = widget.savedDashboardMode;
    _fontFamily = widget.savedFontFamily;
    _soundHaptics = widget.savedSoundHaptics;
    _touchId = widget.savedTouchId;
    _quickNotes = widget.savedQuickNotes;
  }

  void _updateTheme(int newTheme) => setState(() => _themeMode = newTheme);
  void _updateCity(String newCity) => setState(() => _city = newCity);
  void _updateAccent(int newAccent) => setState(() => _accentColorIndex = newAccent);
  void _updateGlassOpacity(double newOpacity) => setState(() => _glassOpacity = newOpacity);
  void _updateDashboardMode(int newMode) => setState(() => _dashboardMode = newMode);
  void _updateFontFamily(String newFont) => setState(() => _fontFamily = newFont);
  void _updateSoundHaptics(bool val) => setState(() => _soundHaptics = val);
  void _updateTouchId(bool val) => setState(() => _touchId = val);
  void _updateQuickNotes(String notes) => setState(() => _quickNotes = notes);

  static const List<Color> _accentColors = [
    Color(0xFF007AFF), // Blue
    Color(0xFF5856D6), // Purple
    Color(0xFF30D158), // Green
    Color(0xFFFF9F0A), // Orange
  ];

  @override
  Widget build(BuildContext context) {
    final seedColor = _accentColors[_accentColorIndex % _accentColors.length];
    
    String? resolvedFontFamily;
    if (_fontFamily == 'Roboto') {
      resolvedFontFamily = GoogleFonts.roboto().fontFamily;
    } else if (_fontFamily == 'Monospace') {
      resolvedFontFamily = 'monospace';
    } else {
      resolvedFontFamily = GoogleFonts.inter().fontFamily;
    }

    final lightScaffoldBg = Color.fromRGBO(245, 245, 247, _glassOpacity);
    final lightSurface = Color.fromRGBO(255, 255, 255, _glassOpacity);

    final darkScaffoldBg = Color.fromRGBO(28, 28, 30, _glassOpacity);
    final darkSurface = Color.fromRGBO(28, 28, 30, _glassOpacity);

    final lightTheme = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: lightScaffoldBg,
      colorScheme: ColorScheme.fromSeed(
        seedColor: seedColor,
        surface: lightSurface,
        brightness: Brightness.light,
      ),
      fontFamily: resolvedFontFamily,
    );

    final darkTheme = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: darkScaffoldBg,
      colorScheme: ColorScheme.fromSeed(
        seedColor: seedColor,
        surface: darkSurface,
        brightness: Brightness.dark,
      ),
      fontFamily: resolvedFontFamily,
    );

    return MaterialApp(
      title: 'Momentum',
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: _themeMode == 1 ? ThemeMode.dark : ThemeMode.light,
      home: DashboardScreen(
        themeMode: _themeMode,
        city: _city,
        accentColorIndex: _accentColorIndex,
        glassOpacity: _glassOpacity,
        dashboardMode: _dashboardMode,
        fontFamily: _fontFamily,
        soundHaptics: _soundHaptics,
        touchId: _touchId,
        quickNotes: _quickNotes,
        onThemeChanged: _updateTheme,
        onCityChanged: _updateCity,
        onAccentColorChanged: _updateAccent,
        onGlassOpacityChanged: _updateGlassOpacity,
        onDashboardModeChanged: _updateDashboardMode,
        onFontFamilyChanged: _updateFontFamily,
        onSoundHapticsChanged: _updateSoundHaptics,
        onTouchIdChanged: _updateTouchId,
        onQuickNotesChanged: _updateQuickNotes,
      ),
    );
  }
}
