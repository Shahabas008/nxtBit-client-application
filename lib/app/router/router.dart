import 'package:flutter/material.dart';
import 'package:nxtbit_client_application/app/router/router_constants.dart';
import 'package:nxtbit_client_application/src/presentation/view/login_screen/login_screen.dart';
import 'package:nxtbit_client_application/src/presentation/view/onboarding_screen/onboarding_screen.dart';
import 'package:nxtbit_client_application/src/presentation/view/otp_screen/otp_screen.dart';
import 'package:nxtbit_client_application/src/presentation/view/sign_up.dart/sign_up.dart';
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
      case RouterConstants.onBoardingRoute:
        return MaterialPageRoute<OnBoardingScreen>(
          builder: (context) => const OnBoardingScreen(),
        );
      case RouterConstants.loginRoute:
        return MaterialPageRoute<LoginScreen>(
          builder: (context) => const LoginScreen(),
        );
      case RouterConstants.signUpRoute:
        return MaterialPageRoute<SignUpScreen>(
          builder: (context) => const SignUpScreen(),
        );
      case RouterConstants.otpRoute:
        return MaterialPageRoute<OTPScreen>(
          builder: (context) => const OTPScreen(),
        );
    }
    return MaterialPageRoute<Scaffold>(
      builder: (_) => Scaffold(
        body: Center(child: Text('No route defined for ${settings.name}')),
      ),
    );
  }
}
