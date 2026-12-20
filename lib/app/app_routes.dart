import 'package:flutter/material.dart';
import '../features/home/views/welcome_screen.dart';
import '../features/auth/views/login_screen.dart';

class AppRoutes {
  const AppRoutes._();

  static const home = '/';
  static const login = '/login';

  static Map<String, WidgetBuilder> get routes => {
        home: (_) => HomeScreenPage(),
        login: (_) => const LoginScreen(),
      };
}

