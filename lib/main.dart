import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app.dart';
import 'services/storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
      systemNavigationBarColor: Color(0xFFF7F6F2),
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  final storage = StorageService();
  final int savedTheme = await storage.getSavedTheme();
  final String savedCity = await storage.getSavedCity();
  final int savedAccent = await storage.getSavedAccentColor();
  final double savedGlassOpacity = await storage.getSavedGlassOpacity();
  final int savedDashboardMode = await storage.getSavedDashboardMode();
  final String savedFontFamily = await storage.getSavedFontFamily();
  final bool savedSoundHaptics = await storage.getSavedSoundHaptics();
  final bool savedTouchId = await storage.getSavedTouchId();
  final String savedQuickNotes = await storage.getSavedQuickNotes();

  runApp(MomentumApp(
    savedTheme: savedTheme,
    savedCity: savedCity,
    savedAccent: savedAccent,
    savedGlassOpacity: savedGlassOpacity,
    savedDashboardMode: savedDashboardMode,
    savedFontFamily: savedFontFamily,
    savedSoundHaptics: savedSoundHaptics,
    savedTouchId: savedTouchId,
    savedQuickNotes: savedQuickNotes,
  ));
}
