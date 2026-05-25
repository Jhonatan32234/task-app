import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await remoteDataSource.login(email, password);

      final user = User.fromJson(response['user'] as Map<String, dynamic>);
      final token = response['token'] as String;

      return {
        'user': user,
        'token': token,
      };
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> register(String name, String email, String password) async {
    try {
      final response = await remoteDataSource.register(name, email, password);

      final user = User.fromJson(response['user'] as Map<String, dynamic>);
      final token = response['token'] as String;

      return {
        'user': user,
        'token': token,
      };
    } catch (e) {
      rethrow;
    }
  }
}