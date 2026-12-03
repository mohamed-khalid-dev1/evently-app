import 'package:evently_app/core/routes/app_route_name.dart';
import 'package:evently_app/features/auth/screens/forget_password_screen.dart';
import 'package:evently_app/features/auth/screens/login_screen.dart';
import 'package:evently_app/features/auth/screens/register_screen.dart';
import 'package:evently_app/features/layout/screens/layout_screen.dart';
import 'package:evently_app/features/onboarding/screens/onboarding_screen.dart';
import 'package:evently_app/features/splash/screens/splash_screen.dart';
import 'package:flutter/material.dart';

class RouteGen {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteName.splash:
        return PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) {
            return SplashScreen();
          },
        );
      case RouteName.onboarding:
        return PageRouteBuilder(
          transitionDuration: Duration(seconds: 1),
          pageBuilder: (context, animation, secondaryAnimation) {
            return OnboardingScreen();
          },
        );
      case RouteName.login:
        return PageRouteBuilder(
          transitionDuration: Duration(seconds: 1),
          pageBuilder: (context, animation, secondaryAnimation) {
            return LoginScreen();
          },
        );
      case RouteName.register:
        return PageRouteBuilder(
          transitionDuration: Duration(seconds: 1),
          pageBuilder: (context, animation, secondaryAnimation) {
            return RegisterScreen();
          },
        );
      case RouteName.forgetPassword:
        return PageRouteBuilder(
          transitionDuration: Duration(seconds: 1),
          pageBuilder: (context, animation, secondaryAnimation) {
            return ForgetPasswordScreen();
          },
        );
      case RouteName.layout:
        return PageRouteBuilder(
          transitionDuration: Duration(seconds: 1),
          pageBuilder: (context, animation, secondaryAnimation) {
            return LayoutScreen();
          },
        );
      default:
        return PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) {
            return NotFoundScreen();
          },
        );
    }
  }
}

class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}
