import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class QuickLaunchersBar extends StatelessWidget {
  final Color borderColor;
  final Color primaryTextColor;
  final VoidCallback onOpenTerminal;
  final VoidCallback onOpenHellcase;
  final VoidCallback onOpenEcoleDirecte;
  final VoidCallback onOpenCsgoSkins;

  const QuickLaunchersBar({
    required this.borderColor,
    required this.primaryTextColor,
    required this.onOpenTerminal,
    required this.onOpenHellcase,
    required this.onOpenEcoleDirecte,
    required this.onOpenCsgoSkins,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 16,
        runSpacing: 12,
        children: [
          _buildLauncherButton(
            context: context,
            icon: Icons.terminal,
            label: 'Terminal',
            onPressed: onOpenTerminal,
          ),
          _buildLauncherButton(
            context: context,
            icon: CupertinoIcons.globe,
            label: 'Hellcase',
            onPressed: onOpenHellcase,
          ),
          _buildLauncherButton(
            context: context,
            icon: CupertinoIcons.compass,
            label: 'ÉcoleDirecte',
            onPressed: onOpenEcoleDirecte,
          ),
          _buildLauncherButton(
            context: context,
            icon: CupertinoIcons.shield_lefthalf_fill,
            label: 'CSGO-Skins',
            onPressed: onOpenCsgoSkins,
          ),
        ],
      ),
    );
  }

  Widget _buildLauncherButton({
    required BuildContext context,
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        foregroundColor: primaryTextColor,
        backgroundColor: Theme.of(context).cardColor,
        side: BorderSide(color: borderColor, width: 1.5),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        elevation: 2,
        shadowColor: Colors.black.withValues(alpha: 0.1),
      ),
      onPressed: onPressed,
      icon: Icon(icon, size: 20, color: const Color(0xFF007AFF)),
      label: Text(
        label,
        style: TextStyle(
          color: primaryTextColor,
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
