import 'package:injectable/injectable.dart';
import 'package:signals/signals.dart';
import '../../../core/storage/shared_prefs_service.dart';
@Injectable()
class OnboardingController {
  final currentPage = signal<int>(0);
  final isCompleted = signal<bool>(false);

  OnboardingController() {
    _loadStatus();
  }

  void _loadStatus() {
    final prefs = SharedPrefsService.instance;
    isCompleted.value = prefs.getBool(StorageKeys.onboardingCompleted) ?? false;
  }

  void nextPage() {
    currentPage.value++;
  }

  Future<void> complete() async {
    final prefs = SharedPrefsService.instance;
    await prefs.setBool(StorageKeys.onboardingCompleted, true);
    isCompleted.value = true;
  }
}
