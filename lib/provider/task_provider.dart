
import 'package:flutter/material.dart';

import '../Database/database_helper.dart';
import '../Models/task_model.dart';

class TaskProvider extends ChangeNotifier {
  final DatabaseHelper _database = DatabaseHelper.instance;

  // All tasks
  List<TaskModel> _tasks = [];

  List<TaskModel> get tasks => _tasks;

  // Loading status
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  // Error message
  String? _error;

  String? get error => _error;

  // LOAD TASKS FROM DATABASE
  Future<void> loadTasks() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _tasks = await _database.getAllTasks();
    } catch (e) {
      _error = 'Unable to load tasks: $e';
    }

    _isLoading = false;
    notifyListeners();
  }

  // ADD TASK
  Future<void> addTask(TaskModel task) async {
    try {
      final id = await _database.insertTask(task);

      final newTask = TaskModel(
        id: id,
        title: task.title,
        description: task.description,
        dueDate: task.dueDate,
        priority: task.priority,
        isCompleted: task.isCompleted,
      );

      _tasks.insert(0, newTask);
      notifyListeners();
    } catch (e) {
      _error = 'Unable to add task: $e';
      notifyListeners();
      rethrow;
    }
  }

  // UPDATE TASK
  Future<void> updateTask(TaskModel task) async {
    try {
      await _database.updateTask(task);

      final index = _tasks.indexWhere((item) => item.id == task.id);

      if (index != -1) {
        _tasks[index] = task;
        notifyListeners();
      }
    } catch (e) {
      _error = 'Unable to update task: $e';
      notifyListeners();
      rethrow;
    }
  }

  // DELETE TASK
  Future<void> deleteTask(int id) async {
    try {
      await _database.deleteTask(id);

      _tasks.removeWhere((task) => task.id == id);
      notifyListeners();
    } catch (e) {
      _error = 'Unable to delete task: $e';
      notifyListeners();
      rethrow;
    }
  }

  // CHANGE TASK STATUS
  Future<void> toggleTaskStatus(TaskModel task) async {
    final updatedTask = TaskModel(
      id: task.id,
      title: task.title,
      description: task.description,
      dueDate: task.dueDate,
      priority: task.priority,
      isCompleted: !task.isCompleted,
    );

    await updateTask(updatedTask);
  }
}
