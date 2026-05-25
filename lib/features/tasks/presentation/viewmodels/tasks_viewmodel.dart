import 'package:flutter/material.dart';
import '../../domain/entities/task.dart';
import '../../domain/repositories/tasks_repository.dart';

class TasksViewModel extends ChangeNotifier {
  final TasksRepository _tasksRepository;

  TasksViewModel({required TasksRepository tasksRepository}) : _tasksRepository = tasksRepository;

  List<Task> _tasks = [];
  bool _isLoading = false;
  String? _errorMessage;
  String? _token;

  List<Task> get tasks => _tasks;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // Método para actualizar el token desde el AuthViewModel
  void updateToken(String? token) {
    if (_token != token) {
      _token = token;
      // Si el token cambia, podemos recargar las tareas
      if (_token != null) {
        fetchTasks();
      }
    }
  }

  Future<void> fetchTasks() async {
    if (_token == null) return;
    _setLoading(true);
    _clearError();
    try {
      _tasks = await _tasksRepository.getTasks(_token!);
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  Future<void> createTask(Task task) async {
    if (_token == null) return;
    _setLoading(true);
    _clearError();
    try {
      final newTask = await _tasksRepository.createTask(task, _token!);
      _tasks.add(newTask);
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  Future<void> updateTask(Task updatedTask) async {
    if (_token == null) return;
    _setLoading(true);
    _clearError();
    try {
      final task = await _tasksRepository.updateTask(updatedTask, _token!);
      final index = _tasks.indexWhere((t) => t.id == task.id);
      if (index != -1) {
        _tasks[index] = task;
        notifyListeners();
      }
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  Future<void> deleteTask(String taskId) async {
    if (_token == null) return;
    _setLoading(true);
    _clearError();
    try {
      await _tasksRepository.deleteTask(taskId, _token!);
      _tasks.removeWhere((t) => t.id == taskId);
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}