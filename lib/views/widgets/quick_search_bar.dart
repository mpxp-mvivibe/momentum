import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class QuickSearchBar extends StatelessWidget {
  final ValueChanged<String> onSearchChanged;
  final Color bg;
  final Color borderColor;
  final Color primaryText;
  final Color secondaryText;

  const QuickSearchBar({
    required this.onSearchChanged,
    required this.bg,
    required this.borderColor,
    required this.primaryText,
    required this.secondaryText,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 4.0),
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor, width: 0.5),
        ),
        child: TextField(
          onChanged: onSearchChanged,
          style: TextStyle(fontSize: 13, color: primaryText),
          decoration: InputDecoration(
            hintText: 'Search tasks and notes (Cmd+Shift+M for settings)...',
            hintStyle: TextStyle(fontSize: 13, color: secondaryText.withValues(alpha: 0.6)),
            prefixIcon: Icon(CupertinoIcons.search, size: 16, color: secondaryText),
            border: InputBorder.none,
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          ),
        ),
      ),
    );
  }
}
