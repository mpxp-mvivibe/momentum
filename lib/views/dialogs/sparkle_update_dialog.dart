import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SparkleUpdateDialog extends StatelessWidget {
  final bool isDark;

  const SparkleUpdateDialog({required this.isDark, super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoAlertDialog(
      title: const Text('Software Update (Sparkle)'),
      content: Padding(
        padding: const EdgeInsets.only(top: 12.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(CupertinoIcons.checkmark_seal_fill, size: 48, color: Color(0xFF007AFF)),
            const SizedBox(height: 12),
            Text(
              'Momentum v1.0.0 is up to date.',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : Colors.black,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'You are running the latest version of Momentum dashboard.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                color: isDark ? Colors.white70 : Colors.black54,
              ),
            ),
          ],
        ),
      ),
      actions: [
        CupertinoDialogAction(
          isDefaultAction: true,
          child: const Text('OK'),
          onPressed: () => Navigator.pop(context),
        ),
      ],
    );
  }
}
