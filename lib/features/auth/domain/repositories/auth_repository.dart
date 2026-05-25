import '../entities/user.dart';

/// Contrato/Interfaz del repositorio de autenticación
/// Esto permite desacoplar el dominio de la implementación concreta
abstract class AuthRepository {
  /// Inicia sesión y retorna un mapa con 'user' y 'token'
  Future<Map<String, dynamic>> login(String email, String password);

  /// Registra un nuevo usuario y retorna un mapa con 'user' y 'token'
  Future<Map<String, dynamic>> register(String name, String email, String password);
}