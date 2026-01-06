// core/storage/shared_prefs_service.dart
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsService {
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static SharedPreferences get instance => _prefs!;
}

// core/storage/storage_keys.dart
class StorageKeys {
  static const String onboardingCompleted = 'onboarding_completed';
  static const String hasActiveSubscription = 'has_subscription';
  static const String selectedPlan = 'selected_plan';
}
