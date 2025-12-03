import 'package:flutter/material.dart';
import 'package:nxtbit_client_application/app/router/router_constants.dart';
import 'package:nxtbit_client_application/src/presentation/view/splash_screen/splash_screen.dart';
import 'package:nxtbit_client_application/src/presentation/view/welcome_screen/welcome_screen.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouterConstants.splashRoute:
        return MaterialPageRoute<SplashScreen>(
          builder: (context) => const SplashScreen(),
        );
      case RouterConstants.welcomeRoute:
        return MaterialPageRoute<WelcomeScreen>(
          builder: (context) => const WelcomeScreen(),
        );
    }
    return MaterialPageRoute<Scaffold>(
      builder: (_) => Scaffold(
        body: Center(child: Text('No route defined for ${settings.name}')),
      ),
    );
  }
}
