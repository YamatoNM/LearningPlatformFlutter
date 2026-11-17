import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'repositories/course_repository.dart';
import 'cubits/course_cubit.dart';
import 'screens/main_shell.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (context) => CourseRepository(),
      child: BlocProvider(
        create: (context) => CourseCubit(
          repository: context.read<CourseRepository>(),
        )..loadAppData(),
        child: MaterialApp(
          title: 'Learning Platform - Lab 3',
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
