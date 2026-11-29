import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AddTaskDialog extends StatefulWidget {
  final bool isDark;
  final Function(String title, DateTime? dueDate) onTaskAdded;

  const AddTaskDialog({
    required this.isDark,
    required this.onTaskAdded,
    super.key,
  });

  @override
  State<AddTaskDialog> createState() => _AddTaskDialogState();
}

class _AddTaskDialogState extends State<AddTaskDialog> {
  final TextEditingController _taskController = TextEditingController();
  int _dueOption = 0; // 0: None, 1: Today, 2: Tomorrow, 3: Next Week

  @override
  void dispose() {
    _taskController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoAlertDialog(
      title: const Text('New Task'),
      content: Padding(
        padding: const EdgeInsets.only(top: 12.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CupertinoTextField(
              controller: _taskController,
              placeholder: 'Task description...',
              style: TextStyle(color: widget.isDark ? Colors.white : Colors.black),
              autofocus: true,
            ),
            const SizedBox(height: 12),
            const Text(
              'Due Date',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey),
            ),
            const SizedBox(height: 6),
            CupertinoSegmentedControl<int>(
              groupValue: _dueOption,
              children: const {
                0: Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4), child: Text('None', style: TextStyle(fontSize: 11))),
                1: Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4), child: Text('Today', style: TextStyle(fontSize: 11))),
                2: Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4), child: Text('Tomorrow', style: TextStyle(fontSize: 11))),
                3: Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4), child: Text('Next Week', style: TextStyle(fontSize: 11))),
              },
              onValueChanged: (val) => setState(() => _dueOption = val),
            ),
          ],
        ),
      ),
      actions: [
        CupertinoDialogAction(
          child: const Text('Cancel'),
          onPressed: () => Navigator.pop(context),
        ),
        CupertinoDialogAction(
          isDefaultAction: true,
          child: const Text('Add'),
          onPressed: () {
            final text = _taskController.text.trim();
            if (text.isNotEmpty) {
              DateTime? dueDate;
              final now = DateTime.now();
              if (_dueOption == 1) {
                dueDate = DateTime(now.year, now.month, now.day);
              } else if (_dueOption == 2) {
                dueDate = DateTime(now.year, now.month, now.day).add(const Duration(days: 1));
              } else if (_dueOption == 3) {
                dueDate = DateTime(now.year, now.month, now.day).add(const Duration(days: 7));
              }
              widget.onTaskAdded(text, dueDate);
            }
            Navigator.pop(context);
          },
        ),
      ],
    );
  }
}
