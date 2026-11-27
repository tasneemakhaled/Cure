import 'package:cure_app/core/routing/app_routes.dart';
import 'package:cure_app/features/Onboarding/presentation/views/onboarding_view.dart';
import 'package:cure_app/features/Splash/presentation/views/splash_view.dart';
import 'package:flutter/material.dart';

abstract final class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(
          builder: (context) {
            return SplashView();
          },
        );
      case AppRoutes.onboarding:
        return MaterialPageRoute(
          builder: (context) {
            return OnboardingView();
          },
        );
      default:
        return MaterialPageRoute(
          builder: (context) {
            return SplashView();
          },
        );
    }
  }
}
