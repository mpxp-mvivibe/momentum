import 'dart:convert';

class TaskItem {
  final String id;
  final String title;
  bool isDone;
  DateTime? dueDate;

  TaskItem({
    required this.id,
    required this.title,
    this.isDone = false,
    this.dueDate,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'isDone': isDone,
        'dueDate': dueDate?.toIso8601String(),
      };

  factory TaskItem.fromJson(Map<String, dynamic> json) => TaskItem(
        id: json['id'] as String? ?? DateTime.now().millisecondsSinceEpoch.toString(),
        title: json['title'] as String? ?? '',
        isDone: json['isDone'] as bool? ?? false,
        dueDate: json['dueDate'] != null ? DateTime.tryParse(json['dueDate'] as String) : null,
      );

  String toStorageString() {
    return jsonEncode(toJson());
  }

  factory TaskItem.fromStorageString(String raw) {
    try {
      if (raw.startsWith('{')) {
        final map = jsonDecode(raw) as Map<String, dynamic>;
        return TaskItem.fromJson(map);
      }
    } catch (_) {}
    // Fallback for legacy format: title|isDone|id
    final parts = raw.split('|');
    return TaskItem(
      title: parts[0],
      isDone: parts.length > 1 ? parts[1] == '1' : false,
      id: parts.length > 2 ? parts[2] : DateTime.now().millisecondsSinceEpoch.toString(),
    );
  }
}
