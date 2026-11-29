import 'package:shared_preferences/shared_preferences.dart';
import '../models/task_item.dart';

class StorageService {
  static const String keyTheme = 'momentum_theme';
  static const String keyCity = 'momentum_city';
  static const String keyTodos = 'momentum_todos';
  static const String keyAccentColor = 'momentum_accent_color';
  static const String keyGlassOpacity = 'momentum_glass_opacity';
  static const String keyDashboardMode = 'momentum_dashboard_mode';
  static const String keyFontFamily = 'momentum_font_family';
  static const String keySoundHaptics = 'momentum_sound_haptics';
  static const String keyTouchId = 'momentum_touch_id';
  static const String keyQuickNotes = 'momentum_quick_notes';

  SharedPreferences? _prefs;

  Future<SharedPreferences> _getPrefs() async {
    _prefs ??= await SharedPreferences.getInstance();
    return _prefs!;
  }

  Future<int> getSavedTheme() async {
    final prefs = await _getPrefs();
    return prefs.getInt(keyTheme) ?? 0;
  }

  Future<void> saveTheme(int themeMode) async {
    final prefs = await _getPrefs();
    await prefs.setInt(keyTheme, themeMode);
  }

  Future<String> getSavedCity() async {
    final prefs = await _getPrefs();
    return prefs.getString(keyCity) ?? 'Paris';
  }

  Future<void> saveCity(String city) async {
    final prefs = await _getPrefs();
    await prefs.setString(keyCity, city);
  }

  Future<int> getSavedAccentColor() async {
    final prefs = await _getPrefs();
    return prefs.getInt(keyAccentColor) ?? 0;
  }

  Future<void> saveAccentColor(int color) async {
    final prefs = await _getPrefs();
    await prefs.setInt(keyAccentColor, color);
  }

  Future<double> getSavedGlassOpacity() async {
    final prefs = await _getPrefs();
    return prefs.getDouble(keyGlassOpacity) ?? 0.85;
  }

  Future<void> saveGlassOpacity(double opacity) async {
    final prefs = await _getPrefs();
    await prefs.setDouble(keyGlassOpacity, opacity);
  }

  Future<int> getSavedDashboardMode() async {
    final prefs = await _getPrefs();
    return prefs.getInt(keyDashboardMode) ?? 0;
  }

  Future<void> saveDashboardMode(int mode) async {
    final prefs = await _getPrefs();
    await prefs.setInt(keyDashboardMode, mode);
  }

  Future<String> getSavedFontFamily() async {
    final prefs = await _getPrefs();
    return prefs.getString(keyFontFamily) ?? 'Inter';
  }

  Future<void> saveFontFamily(String font) async {
    final prefs = await _getPrefs();
    await prefs.setString(keyFontFamily, font);
  }

  Future<bool> getSavedSoundHaptics() async {
    final prefs = await _getPrefs();
    return prefs.getBool(keySoundHaptics) ?? true;
  }

  Future<void> saveSoundHaptics(bool enabled) async {
    final prefs = await _getPrefs();
    await prefs.setBool(keySoundHaptics, enabled);
  }

  Future<bool> getSavedTouchId() async {
    final prefs = await _getPrefs();
    return prefs.getBool(keyTouchId) ?? false;
  }

  Future<void> saveTouchId(bool enabled) async {
    final prefs = await _getPrefs();
    await prefs.setBool(keyTouchId, enabled);
  }

  Future<String> getSavedQuickNotes() async {
    final prefs = await _getPrefs();
    return prefs.getString(keyQuickNotes) ?? '';
  }

  Future<void> saveQuickNotes(String notes) async {
    final prefs = await _getPrefs();
    await prefs.setString(keyQuickNotes, notes);
  }

  Future<List<TaskItem>> getSavedTodos() async {
    final prefs = await _getPrefs();
    final rawList = prefs.getStringList(keyTodos);
    if (rawList == null || rawList.isEmpty) {
      return [
        TaskItem(id: '1', title: 'Read Momentum brief', isDone: true, dueDate: DateTime.now()),
        TaskItem(id: '2', title: 'Finish Flutter setup', isDone: false, dueDate: DateTime.now().add(const Duration(days: 1))),
        TaskItem(id: '3', title: 'Review design specs', isDone: false),
      ];
    }
    return rawList.map((item) => TaskItem.fromStorageString(item)).toList();
  }

  Future<void> saveTodos(List<TaskItem> tasks) async {
    final prefs = await _getPrefs();
    final listToSave = tasks.map((t) => t.toStorageString()).toList();
    await prefs.setStringList(keyTodos, listToSave);
  }
}
