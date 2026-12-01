import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/network/api_client.dart';
import 'data/datasources/course_local_data_source.dart';
import 'data/datasources/course_remote_data_source.dart';
import 'data/repositories/course_repository_impl.dart';
import 'domain/repositories/course_repository.dart';
import 'domain/usecases/enroll_course_usecase.dart';
import 'domain/usecases/get_app_data_usecase.dart';
import 'presentation/blocs/course_cubit.dart';
import 'presentation/screens/main_shell.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Core Infrastructure & Data Sources
    final apiClient = ApiClient();
    final localDataSource = CourseLocalDataSource();
    final remoteDataSource = CourseRemoteDataSource(
      apiClient: apiClient,
      localDataSource: localDataSource,
    );

    // 2. Data Repository Implementation & Domain Repository Contract
    final ICourseRepository repository = CourseRepositoryImpl(
      remoteDataSource: remoteDataSource,
    );

    // 3. Domain Use Cases
    final getAppDataUseCase = GetAppDataUseCase(repository);
    final enrollCourseUseCase = EnrollCourseUseCase(repository);

    return RepositoryProvider<ICourseRepository>.value(
      value: repository,
      child: BlocProvider(
        create: (context) => CourseCubit(
          getAppDataUseCase: getAppDataUseCase,
          enrollCourseUseCase: enrollCourseUseCase,
        )..fetchAppData(),
        child: MaterialApp(
          title: 'Learning Platform - Lab 4',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xff3a46f0),
              primary: const Color(0xff3a46f0),
              secondary: const Color(0xffff6f00),
              surface: Colors.white,
            ),
            scaffoldBackgroundColor: const Color(0xfff8f9fc),
          ),
          home: const AnnotatedRegion<SystemUiOverlayStyle>(
            value: SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness: Brightness.dark,
            ),
            child: MainShell(),
          ),
        ),
      ),
    );
  }
}
