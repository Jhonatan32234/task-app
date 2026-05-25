import '../../../../core/constants/app_constants.dart';
import '../../../../core/network/api_client.dart';

class AuthRemoteDataSource {
  final ApiClient client;

  AuthRemoteDataSource({required this.client});

  Future<Map<String, dynamic>> login(String email, String password) async {
    final response = await client.post(
      AppConstants.authLogin,
      body: {
        'email': email,
        'password': password,
      },
    );

    return response as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> register(String name, String email, String password) async {
    final response = await client.post(
      AppConstants.authRegister,
      body: {
        'name': name,
        'email': email,
        'password': password,
      },
    );

    return response as Map<String, dynamic>;
  }
}