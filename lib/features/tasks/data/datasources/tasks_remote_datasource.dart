import '../../../../core/constants/app_constants.dart';
import '../../../../core/network/api_client.dart';

class TasksRemoteDataSource {
  final ApiClient client;

  TasksRemoteDataSource({required this.client});

  Future<List<dynamic>> getTasks(String token) async {
    final response = await client.get(
      AppConstants.tasks,
      token: token,
    );
    return response as List<dynamic>;
  }

  Future<Map<String, dynamic>> createTask(Map<String, dynamic> taskData, String token) async {
    final response = await client.post(
      AppConstants.tasks,
      body: taskData,
      token: token,
    );
    return response as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> updateTask(String taskId, Map<String, dynamic> taskData, String token) async {
    final response = await client.put(
      '${AppConstants.tasks}/$taskId',
      body: taskData,
      token: token,
    );
    return response as Map<String, dynamic>;
  }

  Future<void> deleteTask(String taskId, String token) async {
    await client.delete(
      '${AppConstants.tasks}/$taskId',
      token: token,
    );
  }
}