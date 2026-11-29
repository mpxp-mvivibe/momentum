import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'sparkle_update_dialog.dart';

class SettingsDialog extends StatefulWidget {
  final int currentThemeMode;
  final String currentCity;
  final int currentAccentColor;
  final double currentGlassOpacity;
  final int currentDashboardMode;
  final String currentFontFamily;
  final bool currentSoundHaptics;
  final bool currentTouchId;

  final ValueChanged<int> onThemeChanged;
  final ValueChanged<String> onCityChanged;
  final ValueChanged<int> onAccentColorChanged;
  final ValueChanged<double> onGlassOpacityChanged;
  final ValueChanged<int> onDashboardModeChanged;
  final ValueChanged<String> onFontFamilyChanged;
  final ValueChanged<bool> onSoundHapticsChanged;
  final ValueChanged<bool> onTouchIdChanged;

  const SettingsDialog({
    required this.currentThemeMode,
    required this.currentCity,
    required this.currentAccentColor,
    required this.currentGlassOpacity,
    required this.currentDashboardMode,
    required this.currentFontFamily,
    required this.currentSoundHaptics,
    required this.currentTouchId,
    required this.onThemeChanged,
    required this.onCityChanged,
    required this.onAccentColorChanged,
    required this.onGlassOpacityChanged,
    required this.onDashboardModeChanged,
    required this.onFontFamilyChanged,
    required this.onSoundHapticsChanged,
    required this.onTouchIdChanged,
    super.key,
  });

  @override
  State<SettingsDialog> createState() => _SettingsDialogState();
}

class _SettingsDialogState extends State<SettingsDialog> {
  late int _selectedTheme;
  late TextEditingController _cityController;
  late int _selectedAccent;
  late double _glassOpacity;
  late int _dashboardMode;
  late String _fontFamily;
  late bool _soundHaptics;
  late bool _touchId;

  @override
  void initState() {
    super.initState();
    _selectedTheme = widget.currentThemeMode;
    _cityController = TextEditingController(text: widget.currentCity);
    _selectedAccent = widget.currentAccentColor;
    _glassOpacity = widget.currentGlassOpacity;
    _dashboardMode = widget.currentDashboardMode;
    _fontFamily = widget.currentFontFamily;
    _soundHaptics = widget.currentSoundHaptics;
    _touchId = widget.currentTouchId;
  }

  @override
  void dispose() {
    _cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = _selectedTheme == 1;

    return CupertinoAlertDialog(
      title: const Text('Momentum Settings'),
      content: SizedBox(
        width: 320,
        height: 380,
        child: Padding(
          padding: const EdgeInsets.only(top: 12.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'APPEARANCE & THEME',
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey),
                ),
                const SizedBox(height: 8),
                Center(
                  child: CupertinoSegmentedControl<int>(
                    groupValue: _selectedTheme,
                    children: const {
                      0: Padding(padding: EdgeInsets.symmetric(horizontal: 14, vertical: 6), child: Text('Light', style: TextStyle(fontSize: 12))),
                      1: Padding(padding: EdgeInsets.symmetric(horizontal: 14, vertical: 6), child: Text('Dark', style: TextStyle(fontSize: 12))),
                    },
                    onValueChanged: (val) {
                      setState(() => _selectedTheme = val);
                      widget.onThemeChanged(val);
                    },
                  ),
                ),
                const SizedBox(height: 12),
                const Text('Accent Color', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildColorDot(0, const Color(0xFF007AFF), 'Blue'),
                    _buildColorDot(1, const Color(0xFF5856D6), 'Purple'),
                    _buildColorDot(2, const Color(0xFF30D158), 'Green'),
                    _buildColorDot(3, const Color(0xFFFF9F0A), 'Orange'),
                  ],
                ),
                const SizedBox(height: 12),
                const Text('Font Family', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                const SizedBox(height: 6),
                CupertinoSegmentedControl<String>(
                  groupValue: _fontFamily,
                  children: const {
                    'Inter': Padding(padding: EdgeInsets.all(4), child: Text('Inter', style: TextStyle(fontSize: 11))),
                    'Roboto': Padding(padding: EdgeInsets.all(4), child: Text('Roboto', style: TextStyle(fontSize: 11))),
                    'Monospace': Padding(padding: EdgeInsets.all(4), child: Text('Mono', style: TextStyle(fontSize: 11))),
                  },
                  onValueChanged: (val) {
                    setState(() => _fontFamily = val);
                    widget.onFontFamilyChanged(val);
                  },
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Glassmorphism Opacity', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                    Text('${(_glassOpacity * 100).toInt()}%', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
                CupertinoSlider(
                  value: _glassOpacity,
                  min: 0.6,
                  max: 0.98,
                  divisions: 19,
                  onChanged: (val) {
                    setState(() => _glassOpacity = val);
                    widget.onGlassOpacityChanged(val);
                  },
                ),
                const SizedBox(height: 12),
                const Text(
                  'DASHBOARD LAYOUT',
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey),
                ),
                const SizedBox(height: 6),
                CupertinoSegmentedControl<int>(
                  groupValue: _dashboardMode,
                  children: const {
                    0: Padding(padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4), child: Text('Expanded', style: TextStyle(fontSize: 11))),
                    1: Padding(padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4), child: Text('Compact', style: TextStyle(fontSize: 11))),
                  },
                  onValueChanged: (val) {
                    setState(() => _dashboardMode = val);
                    widget.onDashboardModeChanged(val);
                  },
                ),
                const SizedBox(height: 16),
                const Text(
                  'LOCATION & SERVICES',
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey),
                ),
                const SizedBox(height: 6),
                CupertinoTextField(
                  controller: _cityController,
                  placeholder: 'City for Weather',
                  style: TextStyle(color: isDark ? Colors.white : Colors.black),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                ),
                const SizedBox(height: 16),
                const Text(
                  'SECURITY & FEEDBACK',
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Sound & Haptic Feedback', style: TextStyle(fontSize: 13)),
                    CupertinoSwitch(
                      value: _soundHaptics,
                      onChanged: (val) {
                        setState(() => _soundHaptics = val);
                        widget.onSoundHapticsChanged(val);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Touch ID Secure Vault', style: TextStyle(fontSize: 13)),
                    CupertinoSwitch(
                      value: _touchId,
                      onChanged: (val) {
                        setState(() => _touchId = val);
                        widget.onTouchIdChanged(val);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Center(
                  child: CupertinoButton(
                    padding: EdgeInsets.zero,
                    child: const Text('Check for Software Updates...', style: TextStyle(fontSize: 13, color: Color(0xFF007AFF))),
                    onPressed: () {
                      showCupertinoDialog(
                        context: context,
                        builder: (context) => SparkleUpdateDialog(isDark: isDark),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        CupertinoDialogAction(
          child: const Text('Cancel'),
          onPressed: () => Navigator.pop(context),
        ),
        CupertinoDialogAction(
          isDefaultAction: true,
          child: const Text('Save'),
          onPressed: () {
            final newCity = _cityController.text.trim();
            if (newCity.isNotEmpty) {
              widget.onCityChanged(newCity);
            }
            Navigator.pop(context);
          },
        ),
      ],
    );
  }

  Widget _buildColorDot(int index, Color color, String label) {
    final isSelected = _selectedAccent == index;
    return GestureDetector(
      onTap: () {
        setState(() => _selectedAccent = index);
        widget.onAccentColorChanged(index);
      },
      child: Column(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected ? Colors.white : Colors.transparent,
                width: 2.5,
              ),
              boxShadow: isSelected ? [const BoxShadow(color: Colors.black26, blurRadius: 4)] : [],
            ),
          ),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(fontSize: 10, color: isSelected ? color : Colors.grey)),
        ],
      ),
    );
  }
}
