import 'dart:io' show Platform, Process;
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/task_item.dart';
import '../services/storage_service.dart';
import '../services/weather_service.dart';
import 'dialogs/add_task_dialog.dart';
import 'dialogs/settings_dialog.dart';
import 'dialogs/weather_forecast_dialog.dart';
import 'widgets/clock_header_widget.dart';
import 'widgets/crypto_stock_card.dart';
import 'widgets/quick_launchers_bar.dart';
import 'widgets/quick_notes_card.dart';
import 'widgets/quick_search_bar.dart';
import 'widgets/system_health_card.dart';
import 'widgets/todo_card.dart';
import 'widgets/weather_card.dart';

class DashboardScreen extends StatefulWidget {
  final int themeMode;
  final String city;
  final int accentColorIndex;
  final double glassOpacity;
  final int dashboardMode;
  final String fontFamily;
  final bool soundHaptics;
  final bool touchId;
  final String quickNotes;

  final ValueChanged<int> onThemeChanged;
  final ValueChanged<String> onCityChanged;
  final ValueChanged<int> onAccentColorChanged;
  final ValueChanged<double> onGlassOpacityChanged;
  final ValueChanged<int> onDashboardModeChanged;
  final ValueChanged<String> onFontFamilyChanged;
  final ValueChanged<bool> onSoundHapticsChanged;
  final ValueChanged<bool> onTouchIdChanged;
  final ValueChanged<String> onQuickNotesChanged;

  const DashboardScreen({
    required this.themeMode,
    required this.city,
    required this.accentColorIndex,
    required this.glassOpacity,
    required this.dashboardMode,
    required this.fontFamily,
    required this.soundHaptics,
    required this.touchId,
    required this.quickNotes,
    required this.onThemeChanged,
    required this.onCityChanged,
    required this.onAccentColorChanged,
    required this.onGlassOpacityChanged,
    required this.onDashboardModeChanged,
    required this.onFontFamilyChanged,
    required this.onSoundHapticsChanged,
    required this.onTouchIdChanged,
    required this.onQuickNotesChanged,
    super.key,
  });

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  // Services
  final StorageService _storageService = StorageService();
  final WeatherService _weatherService = WeatherService();
  final FocusNode _focusNode = FocusNode();

  // State
  String _weatherTemp = '22°C';
  String _weatherCondition = 'Sunny';
  bool _isLoadingWeather = false;

  List<TaskItem> _todoTasks = [];
  String _quickNotes = '';
  String _searchQuery = '';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _quickNotes = widget.quickNotes;
    _loadInitialData();
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _loadInitialData() async {
    setState(() => _isLoading = true);
    try {
      final tasks = await _storageService.getSavedTodos();
      setState(() {
        _todoTasks = tasks;
      });

      await Future.wait([
        _fetchWeather(widget.city).timeout(const Duration(milliseconds: 500), onTimeout: () {}),
      ]);
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  void didUpdateWidget(DashboardScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.city != widget.city) {
      _fetchWeather(widget.city);
    }
    if (oldWidget.quickNotes != widget.quickNotes) {
      _quickNotes = widget.quickNotes;
    }
  }

  Future<void> _fetchWeather(String city, {bool forceRefresh = false}) async {
    if (_isLoadingWeather) return;
    setState(() => _isLoadingWeather = true);
    final data = await _weatherService.fetchWeather(city, forceRefresh: forceRefresh);
    if (mounted) {
      setState(() {
        _weatherTemp = data.temp;
        _weatherCondition = data.condition;
        _isLoadingWeather = false;
      });
    }
  }

  Future<void> _launchExternalUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _openTerminal() async {
    if (!kIsWeb && Platform.isMacOS) {
      try {
        await Process.run('open', ['-a', 'Terminal']);
        return;
      } catch (_) {}
    }
    await _launchExternalUrl('terminal://');
  }

  Future<void> _openDailyFree() async {
    await _launchExternalUrl('https://hellcase.com/dailyfree');
    await _launchExternalUrl('https://csgo-skins.com/case/daily-case');
  }

  void _showSettingsDialog() {
    showCupertinoDialog(
      context: context,
      builder: (context) => SettingsDialog(
        currentThemeMode: widget.themeMode,
        currentCity: widget.city,
        currentAccentColor: widget.accentColorIndex,
        currentGlassOpacity: widget.glassOpacity,
        currentDashboardMode: widget.dashboardMode,
        currentFontFamily: widget.fontFamily,
        currentSoundHaptics: widget.soundHaptics,
        currentTouchId: widget.touchId,
        onThemeChanged: (val) async {
          widget.onThemeChanged(val);
          await _storageService.saveTheme(val);
        },
        onCityChanged: (val) async {
          widget.onCityChanged(val);
          await _storageService.saveCity(val);
          _fetchWeather(val, forceRefresh: true);
        },
        onAccentColorChanged: (val) async {
          widget.onAccentColorChanged(val);
          await _storageService.saveAccentColor(val);
        },
        onGlassOpacityChanged: (val) async {
          widget.onGlassOpacityChanged(val);
          await _storageService.saveGlassOpacity(val);
        },
        onDashboardModeChanged: (val) async {
          widget.onDashboardModeChanged(val);
          await _storageService.saveDashboardMode(val);
        },
        onFontFamilyChanged: (val) async {
          widget.onFontFamilyChanged(val);
          await _storageService.saveFontFamily(val);
        },
        onSoundHapticsChanged: (val) async {
          widget.onSoundHapticsChanged(val);
          await _storageService.saveSoundHaptics(val);
        },
        onTouchIdChanged: (val) async {
          widget.onTouchIdChanged(val);
          await _storageService.saveTouchId(val);
        },
      ),
    ).then((_) {
      if (!mounted) return;
      FocusScope.of(context).unfocus();
    });
  }

  void _showWeatherForecast() {
    showCupertinoDialog(
      context: context,
      builder: (context) => WeatherForecastDialog(city: widget.city, isDark: widget.themeMode == 1),
    );
  }

  void _showAddTaskDialog() {
    showCupertinoDialog(
      context: context,
      builder: (context) => AddTaskDialog(
        isDark: widget.themeMode == 1,
        onTaskAdded: (title, dueDate) {
          setState(() {
            _todoTasks.add(
              TaskItem(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                title: title,
                dueDate: dueDate,
              ),
            );
          });
          _storageService.saveTodos(_todoTasks);
        },
      ),
    ).then((_) {
      if (!mounted) return;
      FocusScope.of(context).unfocus();
    });
  }

  Map<ShortcutActivator, VoidCallback> get _shortcuts => {
        const SingleActivator(LogicalKeyboardKey.keyM, meta: true, shift: true): _showSettingsDialog,
        const SingleActivator(LogicalKeyboardKey.keyM, control: true, shift: true): _showSettingsDialog,
      };

  @override
  Widget build(BuildContext context) {
    final isDark = widget.themeMode == 1;
    final cardBg = isDark ? const Color(0xE61C1C1E) : const Color(0xD9FFFFFF);
    final borderColor = isDark ? const Color(0xFF3A3A3C) : const Color(0xFFE5E5EA);
    final primaryTextColor = isDark ? Colors.white : const Color(0xFF1C1C1E);
    final secondaryTextColor = isDark ? const Color(0x99FFFFFF) : const Color(0x73000000);

    final filteredTasks = _searchQuery.isEmpty
        ? _todoTasks
        : _todoTasks.where((t) => t.title.toLowerCase().contains(_searchQuery.toLowerCase())).toList();

    return CallbackShortcuts(
      bindings: _shortcuts,
      child: Focus(
        focusNode: _focusNode,
        autofocus: true,
        child: Scaffold(
          body: SafeArea(
            child: _isLoading
                ? const Center(child: CupertinoActivityIndicator())
                : Column(
                    children: [
                      // Clock & Header (with Priority Unread Badge)
                      ClockHeaderWidget(
                        isDark: isDark,
                        cardBg: cardBg,
                        borderColor: borderColor,
                        primaryTextColor: primaryTextColor,
                        secondaryTextColor: secondaryTextColor,
                        onOpenSettings: _showSettingsDialog,
                      ),

                      // Quick Search & Filter Bar
                      QuickSearchBar(
                        onSearchChanged: (query) => setState(() => _searchQuery = query),
                        bg: cardBg,
                        borderColor: borderColor,
                        primaryText: primaryTextColor,
                        secondaryText: secondaryTextColor,
                      ),

                      // Separator
                      const SizedBox(height: 4),
                      Divider(height: 1, thickness: 1, color: borderColor),

                      // Main Dashboard Cards (Expanding cleanly to fill available space)
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: LayoutBuilder(
                            builder: (context, constraints) {
                              final isCompact = widget.dashboardMode == 1;
                              final isWide = constraints.maxWidth > 800;

                              if (isWide && !isCompact) {
                                // Expanded 3-column / 2-row grid layout
                                return Row(
                                  crossAxisAlignment: CrossAxisAlignment.stretch,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        children: [
                                          Expanded(
                                            child: WeatherCard(
                                              city: widget.city,
                                              weatherTemp: _weatherTemp,
                                              weatherCondition: _weatherCondition,
                                              isLoadingWeather: _isLoadingWeather,
                                              bg: cardBg,
                                              borderColor: borderColor,
                                              primaryText: primaryTextColor,
                                              secondaryText: secondaryTextColor,
                                              onRefresh: () => _fetchWeather(widget.city, forceRefresh: true),
                                              onTap: _showWeatherForecast,
                                            ),
                                          ),
                                          const SizedBox(height: 16),
                                          Expanded(
                                            child: SystemHealthCard(
                                              bg: cardBg,
                                              borderColor: borderColor,
                                              primaryText: primaryTextColor,
                                              secondaryText: secondaryTextColor,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Column(
                                        children: [
                                          Expanded(
                                            child: TodoCard(
                                              tasks: filteredTasks,
                                              bg: cardBg,
                                              borderColor: borderColor,
                                              primaryText: primaryTextColor,
                                              secondaryText: secondaryTextColor,
                                              onToggleTask: (index) {
                                                final actualTask = _todoTasks.firstWhere((t) => t.id == filteredTasks[index].id);
                                                setState(() {
                                                  actualTask.isDone = !actualTask.isDone;
                                                });
                                                _storageService.saveTodos(_todoTasks);
                                              },
                                              onDeleteTask: (index) {
                                                final actualTask = filteredTasks[index];
                                                setState(() {
                                                  _todoTasks.removeWhere((t) => t.id == actualTask.id);
                                                });
                                                _storageService.saveTodos(_todoTasks);
                                              },
                                              onAddTask: _showAddTaskDialog,
                                            ),
                                          ),
                                          const SizedBox(height: 16),
                                          Expanded(
                                            child: QuickNotesCard(
                                              initialNotes: _quickNotes,
                                              onNotesChanged: (notes) {
                                                _quickNotes = notes;
                                                widget.onQuickNotesChanged(notes);
                                                _storageService.saveQuickNotes(notes);
                                              },
                                              bg: cardBg,
                                              borderColor: borderColor,
                                              primaryText: primaryTextColor,
                                              secondaryText: secondaryTextColor,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: CryptoStockCard(
                                        bg: cardBg,
                                        borderColor: borderColor,
                                        primaryText: primaryTextColor,
                                        secondaryText: secondaryTextColor,
                                      ),
                                    ),
                                  ],
                                );
                              } else {
                                // Standard / Compact stack layout
                                return ListView(
                                  children: [
                                    SizedBox(
                                      height: 180,
                                      child: WeatherCard(
                                        city: widget.city,
                                        weatherTemp: _weatherTemp,
                                        weatherCondition: _weatherCondition,
                                        isLoadingWeather: _isLoadingWeather,
                                        bg: cardBg,
                                        borderColor: borderColor,
                                        primaryText: primaryTextColor,
                                        secondaryText: secondaryTextColor,
                                        onRefresh: () => _fetchWeather(widget.city, forceRefresh: true),
                                        onTap: _showWeatherForecast,
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    SizedBox(
                                      height: 220,
                                      child: TodoCard(
                                        tasks: filteredTasks,
                                        bg: cardBg,
                                        borderColor: borderColor,
                                        primaryText: primaryTextColor,
                                        secondaryText: secondaryTextColor,
                                        onToggleTask: (index) {
                                          final actualTask = _todoTasks.firstWhere((t) => t.id == filteredTasks[index].id);
                                          setState(() {
                                            actualTask.isDone = !actualTask.isDone;
                                          });
                                          _storageService.saveTodos(_todoTasks);
                                        },
                                        onDeleteTask: (index) {
                                          final actualTask = filteredTasks[index];
                                          setState(() {
                                            _todoTasks.removeWhere((t) => t.id == actualTask.id);
                                          });
                                          _storageService.saveTodos(_todoTasks);
                                        },
                                        onAddTask: _showAddTaskDialog,
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    SizedBox(
                                      height: 180,
                                      child: SystemHealthCard(
                                        bg: cardBg,
                                        borderColor: borderColor,
                                        primaryText: primaryTextColor,
                                        secondaryText: secondaryTextColor,
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    SizedBox(
                                      height: 180,
                                      child: QuickNotesCard(
                                        initialNotes: _quickNotes,
                                        onNotesChanged: (notes) {
                                          _quickNotes = notes;
                                          widget.onQuickNotesChanged(notes);
                                          _storageService.saveQuickNotes(notes);
                                        },
                                        bg: cardBg,
                                        borderColor: borderColor,
                                        primaryText: primaryTextColor,
                                        secondaryText: secondaryTextColor,
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    SizedBox(
                                      height: 200,
                                      child: CryptoStockCard(
                                        bg: cardBg,
                                        borderColor: borderColor,
                                        primaryText: primaryTextColor,
                                        secondaryText: secondaryTextColor,
                                      ),
                                    ),
                                  ],
                                );
                              }
                            },
                          ),
                        ),
                      ),

                      // Bottom Quick Launchers
                      QuickLaunchersBar(
                        borderColor: borderColor,
                        primaryTextColor: primaryTextColor,
                        onOpenTerminal: _openTerminal,
                        onOpenDailyFree: _openDailyFree,
                        onOpenEcoleDirecte: () => _launchExternalUrl('https://ecole-directe.plus/app/0/dashboard'),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
