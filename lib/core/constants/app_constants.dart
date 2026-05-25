class AppConstants {
  // Cambia esta URL por la de tu API desplegada
  static const String baseUrl = 'https://31e4-177-231-71-234.ngrok-free.app/api'; // Para emulador Android
  // static const String baseUrl = 'http://localhost:3000/api'; // Para iOS simulator
  // static const String baseUrl = 'https://tu-api-desplegada.com/api'; // Producción

  static const String authLogin = '/auth/login';
  static const String authRegister = '/auth/register';
  static const String tasks = '/tasks';

  // Timeouts
  static const Duration connectTimeout = Duration(seconds: 10);
  static const Duration receiveTimeout = Duration(seconds: 10);
}