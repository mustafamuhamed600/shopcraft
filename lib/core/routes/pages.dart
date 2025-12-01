import 'package:flutter/material.dart';
import 'package:shopping_app/core/routes/routes_name.dart';
import 'package:shopping_app/screens/home_screen.dart';
import 'package:shopping_app/screens/signin_screen.dart';
import 'package:shopping_app/screens/signup_screen.dart';
import 'package:shopping_app/screens/welcome_screen.dart';

class AppRoute {
  static Route<dynamic> generate(RouteSettings? settings) {
    switch (settings?.name) {
      case RoutesName.welcome:
        return MaterialPageRoute(builder: (_) => WelcomeScreen());

      case RoutesName.signIn:
        return MaterialPageRoute(builder: (_) => SignInScreen());

      case RoutesName.signUp:
        return MaterialPageRoute(builder: (_) => SignUpScreen());

      case RoutesName.home:
        return MaterialPageRoute(builder: (_) => HomeScreen());

      default:
        return MaterialPageRoute(
          builder: (_) =>
              Scaffold(body: Center(child: Text('Route not found!'))),
        );
    }
  }
}
