import '../../../../core/constants/app_constants.dart';
import '../../../../core/network/api_client.dart';

class TasksRemoteDataSource {
  final ApiClient client;

  TasksRemoteDataSource({required this.client});

  /// Obtiene la lista de tareas desde el servidor
  Future<List<dynamic>> getTasks(String token) async {
    final response = await client.get(
      AppConstants.tasks,
      token: token,
    );
    return response as List<dynamic>;
  }

  /// Crea una nueva tarea en el servidor
  Future<Map<String, dynamic>> createTask(Map<String, dynamic> taskData, String token) async {
    final response = await client.post(
      AppConstants.tasks,
      body: taskData,
      token: token,
    );
    return response as Map<String, dynamic>;
  }

  /// Actualiza una tarea existente en el servidor
  Future<Map<String, dynamic>> updateTask(String taskId, Map<String, dynamic> taskData, String token) async {
    final response = await client.put(
      '${AppConstants.tasks}/$taskId',
      body: taskData,
      token: token,
    );
    return response as Map<String, dynamic>;
  }

  /// Elimina una tarea del servidor
  Future<void> deleteTask(String taskId, String token) async {
    await client.delete(
      '${AppConstants.tasks}/$taskId',
      token: token,
    );
  }
}