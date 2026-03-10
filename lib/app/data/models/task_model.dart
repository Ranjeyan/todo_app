enum TaskPriority { high, medium, low }

extension TaskPriorityExt on TaskPriority {
  String get label {
    switch (this) {
      case TaskPriority.high:
        return 'high';
      case TaskPriority.medium:
        return 'medium';
      case TaskPriority.low:
        return 'low';
    }
  }

  static TaskPriority fromString(String? value) {
    switch (value) {
      case 'high':
        return TaskPriority.high;
      case 'low':
        return TaskPriority.low;
      default:
        return TaskPriority.medium;
    }
  }
}

class TaskModel {
  final String id;
  final String text;
  final bool completed;
  final TaskPriority priority;
  final DateTime createdAt;

  TaskModel({
    required this.id,
    required this.text,
    required this.completed,
    required this.priority,
    required this.createdAt,
  });

  factory TaskModel.fromJson(String id, Map<String, dynamic> json) {
    return TaskModel(
      id: id,
      text: json['text'] as String? ?? '',
      completed: json['completed'] as bool? ?? false,
      priority: TaskPriorityExt.fromString(json['priority'] as String?),
      createdAt: json['createdAt'] != null
          ? DateTime.fromMillisecondsSinceEpoch(json['createdAt'] as int)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
        'text': text,
        'completed': completed,
        'priority': priority.label,
        'createdAt': createdAt.millisecondsSinceEpoch,
      };

  TaskModel copyWith({
    String? id,
    String? text,
    bool? completed,
    TaskPriority? priority,
    DateTime? createdAt,
  }) {
    return TaskModel(
      id: id ?? this.id,
      text: text ?? this.text,
      completed: completed ?? this.completed,
      priority: priority ?? this.priority,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
