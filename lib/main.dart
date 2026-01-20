import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sqflite/sqflite.dart';
import 'data/database/database_helper.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'data/repositories/essay_repository_impl.dart';
import 'data/repositories/material_repository_impl.dart';
import 'data/repositories/quiz_repository_impl.dart';
import 'data/repositories/user_repository_impl.dart';
import 'domain/repositories/auth_repository.dart';
import 'domain/repositories/essay_repository.dart';
import 'domain/repositories/material_repository.dart';
import 'domain/repositories/quiz_repository.dart';
import 'domain/repositories/user_repository.dart';
import 'domain/usecases/create_quiz_usecase.dart';
import 'domain/usecases/create_user_usecase.dart';
import 'domain/usecases/delete_user_usecase.dart';
import 'domain/usecases/get_all_users_usecase.dart';
import 'domain/usecases/login_usecase.dart';
import 'domain/usecases/submit_quiz_usecase.dart';
import 'domain/usecases/update_user_usecase.dart';
import 'presentation/blocs/admin/admin_user_bloc.dart';
import 'presentation/blocs/auth/auth_bloc.dart';
import 'presentation/blocs/auth/auth_event.dart';
import 'presentation/blocs/essay/essay_bloc.dart';
import 'presentation/blocs/material/material_bloc.dart';
import 'presentation/blocs/quiz/quiz_bloc.dart';
import 'presentation/pages/login_page.dart';
import 'presentation/theme/app_theme.dart';
import 'services/file_service.dart';
import 'services/navigation_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Services & DB
  final dbHelper = DatabaseHelper.instance;
  // Ensure DB is ready
  await dbHelper.database;

  runApp(MyApp(dbHelper: dbHelper));
}

class MyApp extends StatelessWidget {
  final DatabaseHelper dbHelper;

  const MyApp({super.key, required this.dbHelper});

  @override
  Widget build(BuildContext context) {
    // Repositories
    final authRepository = AuthRepositoryImpl(dbHelper);
    final userRepository = UserRepositoryImpl(dbHelper);
    final materialRepository = MaterialRepositoryImpl(dbHelper);
    final quizRepository = QuizRepositoryImpl(dbHelper);
    final essayRepository = EssayRepositoryImpl(dbHelper);

    // UseCases (kept for reference, some used in blocs directly if refactored)
    final getAllUsersUseCase = GetAllUsersUseCase(userRepository);
    final updateUserUseCase = UpdateUserUseCase(userRepository);
    final deleteUserUseCase = DeleteUserUseCase(userRepository);

    // Services
    final fileService = FileService();

    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<AuthRepository>(create: (_) => authRepository),
        RepositoryProvider<UserRepository>(create: (_) => userRepository),
        RepositoryProvider<MaterialRepository>(create: (_) => materialRepository),
        RepositoryProvider<QuizRepository>(create: (_) => quizRepository),
        RepositoryProvider<EssayRepository>(create: (_) => essayRepository),
        RepositoryProvider<FileService>(create: (_) => fileService),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => AuthBloc(authRepository: authRepository)..add(AppStarted()),
          ),
          BlocProvider(
            create: (context) => AdminUserBloc(
              getAllUsersUseCase: getAllUsersUseCase,
              updateUserUseCase: updateUserUseCase,
              deleteUserUseCase: deleteUserUseCase,
            ),
          ),
          BlocProvider(
            create: (context) => MaterialBloc(
              repository: materialRepository,
            ),
          ),
          BlocProvider(
            create: (context) => QuizBloc(
              repository: quizRepository,
            ),
          ),
          BlocProvider(
            create: (context) => EssayBloc(
              repository: essayRepository,
            ),
          ),
        ],
        child: MaterialApp(
          title: 'EduGo LMS',
          theme: AppTheme.lightTheme,
          navigatorKey: NavigationService.navigatorKey,
          home: const LoginPage(),
          debugShowCheckedModeBanner: false,
        ),
      ),
    );
  }
}