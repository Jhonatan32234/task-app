import '../entities/task.dart';

abstract class TasksRepository {
  Future<List<Task>> getTasks(String token);

  Future<Task> createTask(Task task, String token);

  Future<Task> updateTask(Task task, String token);

  Future<void> deleteTask(String taskId, String token);
}