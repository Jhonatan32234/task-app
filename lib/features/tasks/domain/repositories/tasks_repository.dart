import '../entities/task.dart';

/// Contrato/Interfaz del repositorio de tareas
abstract class TasksRepository {
  /// Obtiene todas las tareas del usuario
  Future<List<Task>> getTasks(String token);

  /// Crea una nueva tarea
  Future<Task> createTask(Task task, String token);

  /// Actualiza una tarea existente
  Future<Task> updateTask(Task task, String token);

  /// Elimina una tarea por su ID
  Future<void> deleteTask(String taskId, String token);
}