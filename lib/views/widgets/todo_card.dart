import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/task_item.dart';

class TodoCard extends StatelessWidget {
  final List<TaskItem> tasks;
  final Color bg;
  final Color borderColor;
  final Color primaryText;
  final Color secondaryText;
  final ValueChanged<int> onToggleTask;
  final ValueChanged<int> onDeleteTask;
  final VoidCallback onAddTask;

  const TodoCard({
    required this.tasks,
    required this.bg,
    required this.borderColor,
    required this.primaryText,
    required this.secondaryText,
    required this.onToggleTask,
    required this.onDeleteTask,
    required this.onAddTask,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final pendingCount = tasks.where((t) => !t.isDone).length;

    return Container(
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: 0.5),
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
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(CupertinoIcons.checkmark_square_fill, size: 18, color: Color(0xFF30D158)), // Apple Green
                      const SizedBox(width: 8),
                      Text(
                        'Tasks ($pendingCount)',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: primaryText,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ],
                  ),
                  InkWell(
                    onTap: onAddTask,
                    borderRadius: BorderRadius.circular(12),
                    child: const Padding(
                      padding: EdgeInsets.all(4.0),
                      child: Icon(CupertinoIcons.add, size: 18, color: Color(0xFF30D158)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Divider(height: 1, thickness: 0.5, color: borderColor),
              const SizedBox(height: 12),
              Expanded(
                child: tasks.isEmpty
                    ? Center(
                        child: Text(
                          'No tasks yet',
                          style: TextStyle(color: secondaryText, fontSize: 14),
                        ),
                      )
                    : ListView.separated(
                        padding: EdgeInsets.zero,
                        itemCount: tasks.length,
                        separatorBuilder: (context, index) => const SizedBox(height: 8),
                        itemBuilder: (context, index) {
                          final task = tasks[index];
                          String? dueString;
                          bool isOverdue = false;
                          if (task.dueDate != null && !task.isDone) {
                            final now = DateTime.now();
                            final today = DateTime(now.year, now.month, now.day);
                            final due = DateTime(task.dueDate!.year, task.dueDate!.month, task.dueDate!.day);
                            if (due.isBefore(today)) {
                              isOverdue = true;
                              dueString = 'Overdue';
                            } else if (due.isAtSameMomentAs(today)) {
                              dueString = 'Today';
                            } else if (due.isAtSameMomentAs(today.add(const Duration(days: 1)))) {
                              dueString = 'Tomorrow';
                            } else {
                              dueString = DateFormat('MMM d').format(task.dueDate!);
                            }
                          }

                          return Row(
                            children: [
                              GestureDetector(
                                onTap: () => onToggleTask(index),
                                child: Icon(
                                  task.isDone
                                      ? CupertinoIcons.checkmark_circle_fill
                                      : CupertinoIcons.circle,
                                  size: 20,
                                  color: task.isDone ? const Color(0xFF30D158) : secondaryText,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: GestureDetector(
                                  onTap: () => onToggleTask(index),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          task.title,
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            color: task.isDone ? secondaryText : primaryText,
                                            decoration: task.isDone ? TextDecoration.lineThrough : TextDecoration.none,
                                            letterSpacing: -0.2,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      if (dueString != null && !task.isDone) ...[
                                        const SizedBox(width: 8),
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: isOverdue ? const Color(0xFFFF453A).withValues(alpha: 0.15) : const Color(0xFF007AFF).withValues(alpha: 0.15),
                                            borderRadius: BorderRadius.circular(4),
                                          ),
                                          child: Text(
                                            dueString,
                                            style: TextStyle(
                                              fontSize: 10,
                                              fontWeight: FontWeight.w600,
                                              color: isOverdue ? const Color(0xFFFF453A) : const Color(0xFF007AFF),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: () => onDeleteTask(index),
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 4.0),
                                  child: Icon(
                                    CupertinoIcons.xmark_circle,
                                    size: 16,
                                    color: secondaryText.withValues(alpha: 0.5),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
