import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mytask/bloc/app_bloc_observer.dart';
import 'package:mytask/bloc/task_bloc.dart';
import 'package:mytask/repository/task_repository.dart';
import 'package:mytask/screens/splash_screen.dart';

void main() {
  Bloc.observer = AppBlocObserver();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [RepositoryProvider(create: (_) => TaskRepository())],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create:
                (context) =>
                    TaskBloc(repository: context.read<TaskRepository>()),
          ),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'MyTask',
          theme: ThemeData(
            primarySwatch: Colors.deepPurple,
            textTheme: GoogleFonts.poppinsTextTheme(),
          ),
          home: const SplashScreen(),
        ),
      ),
    );
  }
}
