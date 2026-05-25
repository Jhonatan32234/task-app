import '../../domain/entities/task.dart';
import '../../domain/repositories/tasks_repository.dart';
import '../datasources/tasks_remote_datasource.dart';

/// Implementación concreta del repositorio de tareas
class TasksRepositoryImpl implements TasksRepository {
  final TasksRemoteDataSource remoteDataSource;

  TasksRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Task>> getTasks(String token) async {
    try {
      final response = await remoteDataSource.getTasks(token);
      return response
          .map((json) => Task.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Task> createTask(Task task, String token) async {
    try {
      final response = await remoteDataSource.createTask(
        task.toJson(),
        token,
      );
      return Task.fromJson(response);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Task> updateTask(Task task, String token) async {
    try {
      final response = await remoteDataSource.updateTask(
        task.id,
        task.toJson(),
        token,
      );
      return Task.fromJson(response);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> deleteTask(String taskId, String token) async {
    try {
      await remoteDataSource.deleteTask(taskId, token);
    } catch (e) {
      rethrow;
    }
  }
}