// core/router/app_router.dart
import 'package:flutter/material.dart';
import '../../features/general_screen/presentation/general_screen.dart';
import '../../features/onboarding/presentation/onboarding_screen.dart';
import '../../features/paywall/presentation/paywall_screen.dart';
import '../storage/shared_prefs_service.dart';
import '../storage/storage_keys.dart';

class AppRouter {
  static String getInitialRoute() {
    final prefs = SharedPrefsService.instance;

    // Проверяем подписку
    final hasSubscription = prefs.getBool(StorageKeys.hasActiveSubscription) ?? false;
    if (hasSubscription) {
      return '/home';
    }

    // Проверяем онбординг
    final onboardingCompleted = prefs.getBool(StorageKeys.onboardingCompleted) ?? false;
    if (onboardingCompleted) {
      return '/paywall';
    }

    // По умолчанию - онбординг
    return '/';
  }

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      case '/paywall':
        return MaterialPageRoute(builder: (_) => const PaywallScreen());
      case '/home':
        return MaterialPageRoute(builder: (_) => const GeneralScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('Route not found: ${settings.name}')),
          ),
        );
    }
  }
}
