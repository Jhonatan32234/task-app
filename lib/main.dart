import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/network/api_client.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/data/datasources/auth_remote_datasource.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/presentation/viewmodels/auth_viewmodel.dart';
import 'features/auth/presentation/views/login_screen.dart';
import 'features/tasks/data/datasources/tasks_remote_datasource.dart'; // Importante
import 'features/tasks/data/repositories/tasks_repository_impl.dart';
import 'features/tasks/presentation/viewmodels/tasks_viewmodel.dart';
import 'features/tasks/presentation/views/task_list_screen.dart';

void main() {
  // 1. Inicializar dependencias base
  final apiClient = ApiClient();
  
  // 2. Inicializar DataSources
  final authRemoteDataSource = AuthRemoteDataSource(client: apiClient);
  final tasksRemoteDataSource = TasksRemoteDataSource(client: apiClient);
  
  // 3. Inicializar Repositorios
  final authRepository = AuthRepositoryImpl(remoteDataSource: authRemoteDataSource);
  final tasksRepository = TasksRepositoryImpl(remoteDataSource: tasksRemoteDataSource);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthViewModel(authRepository: authRepository),
        ),
        ChangeNotifierProxyProvider<AuthViewModel, TasksViewModel>(
          create: (_) => TasksViewModel(tasksRepository: tasksRepository),
          update: (_, auth, tasks) {
            // Pasamos el token al ApiClient y al ViewModel cuando cambia la sesión
            apiClient.setToken(auth.token);
            return tasks!..updateToken(auth.token);
          },
        ),
      ],
      child: const TaskManagerApp(),
    ),
  );
}

class TaskManagerApp extends StatelessWidget {
  const TaskManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task Manager',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: Consumer<AuthViewModel>(
        builder: (context, authViewModel, _) {
          if (authViewModel.isAuthenticated) {
            return const TasksListScreen();
          }
          return const LoginScreen();
        },
      ),
    );
  }
}
