import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'bloc/todo_bloc.dart';
import 'bloc/theme_cubit.dart';
import 'pages/catatan/home_page.dart';
import 'pages/catatan/edit_page.dart';
import 'pages/catatan/content_page.dart';
import 'pages/login/loginpage.dart';
import 'firebase_service/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  // Inisialisasi NotificationService setelah Firebase init
  await NotificationService.init();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => TodoBloc()),
        BlocProvider(create: (_) => ThemeCubit()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeData>(
      builder: (context, theme) {
        return MaterialApp(
          theme: theme,
          initialRoute: '/login', // Awali dengan halaman login
          routes: {
            '/login': (context) => LoginPage(), // Halaman login
            '/home': (context) => const HomePage(), // Halaman catatan
            '/edit': (context) => const EditPage(),
            '/content': (context) {
              final args =
                  ModalRoute.of(context)!.settings.arguments
                      as Map<String, dynamic>;
              return ContentPage(
                title: args['title'] ?? '',
                content: args['content'] ?? '',
              );
            },
          },
        );
      },
    );
  }
}
