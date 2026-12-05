
class TaskModel {
  final int? id;
  final String title;
  final String description;
  final String dueDate;
  final String priority;
  final bool isCompleted;

  TaskModel({
    this.id,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.priority,
    this.isCompleted = false,
  });

  // Task object ko SQLite Map mein convert karna
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'dueDate': dueDate,
      'priority': priority,
      'isCompleted': isCompleted ? 1 : 0,
    };
  }

  // SQLite Map ko Task object mein convert karna
  factory TaskModel.fromMap(Map<String, dynamic> map) {
    return TaskModel(
      id: map['id'] as int?,
      title: map['title'] as String,
      description: map['description'] as String,
      dueDate: map['dueDate'] as String,
      priority: map['priority'] as String,
      isCompleted: map['isCompleted'] == 1,
    );
  }
}
