// features/paywall/controller/paywall_controller.dart
import 'package:injectable/injectable.dart';
import 'package:signals/signals.dart';
import '../../../core/storage/shared_prefs_service.dart';
import '../../../core/storage/storage_keys.dart';
import '../domain/models/subscription_plan.dart';
@Injectable()
class PaywallController {
  final selectedPlan = signal<SubscriptionPlan?>(null);
  final isProcessing = signal<bool>(false);
  final isPurchased = signal<bool>(false);

  PaywallController() {
    _loadPurchaseStatus();
  }

  void _loadPurchaseStatus() {
    final prefs = SharedPrefsService.instance;
    isPurchased.value = prefs.getBool(StorageKeys.hasActiveSubscription) ?? false;
  }

  void selectPlan(SubscriptionPlan plan) {
    selectedPlan.value = plan;
  }

  Future<void> purchase() async {
    if (selectedPlan.value == null) return;

    isProcessing.value = true;

    // Эмуляция покупки (задержка 2 секунды)
    await Future.delayed(const Duration(seconds: 2));

    final prefs = SharedPrefsService.instance;
    await prefs.setBool(StorageKeys.hasActiveSubscription, true);
    await prefs.setString(StorageKeys.selectedPlan, selectedPlan.value!.id);

    isPurchased.value = true;
    isProcessing.value = false;
  }

  void dispose() {
    selectedPlan.dispose();
    isProcessing.dispose();
    isPurchased.dispose();
  }
}
