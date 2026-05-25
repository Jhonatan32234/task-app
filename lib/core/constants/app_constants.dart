class AppConstants {
  static const String baseUrl = 'https://1bf8-177-231-70-138.ngrok-free.app/api';

  static const String authLogin = '/auth/login';
  static const String authRegister = '/auth/register';
  static const String tasks = '/tasks';

  // Timeouts
  static const Duration connectTimeout = Duration(seconds: 10);
  static const Duration receiveTimeout = Duration(seconds: 10);
}