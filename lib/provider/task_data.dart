import 'dart:collection';
import 'package:flutter/material.dart';

// 1. Membuat Class Task dengan properti: String name dan bool isDone
class Task {
  String name;
  bool isDone;

  Task({required this.name, this.isDone = false});
}

class TaskData extends ChangeNotifier {
  // 1. Ubah List<String> menjadi List<Task>
  final List<Task> _tasks = [];

  // Getter juga harus diubah tipenya menjadi Task
  UnmodifiableListView<Task> get tasks => UnmodifiableListView(_tasks);

  int get taskCount => _tasks.length;

  void addTask(String newTaskName) {
    // Tambahkan sebagai objek Task
    _tasks.add(Task(name: newTaskName));
    notifyListeners();
  }

  // 2. Menambahkan method toggleTask(int index)
  void toggleTask(int index) {
    _tasks[index].isDone = !_tasks[index].isDone;
    notifyListeners();
  }

  void deleteTask(int index) {
    _tasks.removeAt(index);
    notifyListeners();
  }
}