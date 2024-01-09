import 'package:flutter/material.dart';
import 'package:wahaj/View/account/loginScreen.dart';
import 'package:wahaj/View/account/signupScreen.dart';
import 'package:wahaj/View/account/verifyOTP.dart';
import 'package:wahaj/View/home/home.dart';
import 'package:wahaj/View/intro/sliderScreen.dart';
import 'package:wahaj/View/splashScreen.dart';
import 'package:wahaj/models/enum.dart';

class AppRoutes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/home':
        return MaterialPageRoute(builder: (_) => const HomePage());
      case '/splash':
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case '/slider':
        return MaterialPageRoute(builder: (_) => const SliderScreen());
      case '/login':
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case '/signup':
        return MaterialPageRoute(builder: (_) => const SignupScreen());
      case '/verifyOTP':
        return MaterialPageRoute(builder: (_) => const VerifyOTPCode(status: OTPVerificationStatus.noAction,));

      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(builder: (_) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Error'),
        ),
        body: const Center(
          child: Text('ERROR'),
        ),
      );
    });
  }
}
