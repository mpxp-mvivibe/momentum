import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class QuickNotesCard extends StatefulWidget {
  final String initialNotes;
  final ValueChanged<String> onNotesChanged;
  final Color bg;
  final Color borderColor;
  final Color primaryText;
  final Color secondaryText;

  const QuickNotesCard({
    required this.initialNotes,
    required this.onNotesChanged,
    required this.bg,
    required this.borderColor,
    required this.primaryText,
    required this.secondaryText,
    super.key,
  });

  @override
  State<QuickNotesCard> createState() => _QuickNotesCardState();
}

class _QuickNotesCardState extends State<QuickNotesCard> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialNotes);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: widget.bg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: widget.borderColor, width: 0.5),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(CupertinoIcons.square_pencil, size: 18, color: Color(0xFF007AFF)),
                      const SizedBox(width: 8),
                      Text(
                        'Quick Notes',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: widget.primaryText,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    'Auto-saved',
                    style: TextStyle(
                      fontSize: 11,
                      color: widget.secondaryText.withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Divider(height: 1, thickness: 0.5, color: widget.borderColor),
              const SizedBox(height: 12),
              Expanded(
                child: TextField(
                  controller: _controller,
                  maxLines: null,
                  expands: true,
                  onChanged: widget.onNotesChanged,
                  style: TextStyle(
                    fontSize: 14,
                    color: widget.primaryText,
                    height: 1.4,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Type ephemeral notes here...',
                    hintStyle: TextStyle(color: widget.secondaryText.withValues(alpha: 0.5)),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
