// features/paywall/presentation/screens/paywall_screen.dart
import 'package:flutter/material.dart';
import 'package:paywall/features/paywall/presentation/widgets/feature_list.dart';
import 'package:paywall/features/paywall/presentation/widgets/subscription_card.dart';
import 'package:signals/signals_flutter.dart';
import '../../../di/init_di.dart';
import '../controller/paywall_screen_controller.dart';
import '../domain/models/subscription_plan.dart';

class PaywallScreen extends StatefulWidget {
  const PaywallScreen({Key? key}) : super(key: key);

  @override
  State<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends State<PaywallScreen> {
  final _controller = getIt<PaywallController>();

  final List<SubscriptionPlan> _plans = [
    SubscriptionPlan(
      id: 'monthly',
      title: 'Месяц',
      price: 599,
      period: 'месяц',
      pricePerMonth: 599,
      description: 'Ежемесячная подписка',
      isBestValue: false,
    ),
    SubscriptionPlan(
      id: 'yearly',
      title: 'Год',
      price: 3999,
      period: 'год',
      pricePerMonth: 333,
      description: 'Экономия 44%',
      isBestValue: true,
      discount: 44,
    ),
  ];

  @override
  void initState() {
    super.initState();
    // Автоматически выбираем годовую подписку
    _controller.selectPlan(_plans[1]);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _handlePurchase() async {
    await _controller.purchase();

    if (mounted && _controller.isPurchased.value) {
      Navigator.of(context).pushReplacementNamed('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Заголовок
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  const Icon(
                    Icons.workspace_premium,
                    size: 64,
                    color: Color(0xFFFFD700),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Получите Premium',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Разблокируйте все возможности',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),

            // Список преимуществ
            const FeatureList(),

            const SizedBox(height: 24),

            // Карточки подписок
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                children: _plans.map((plan) {
                  return Watch((context) {
                    final isSelected = _controller.selectedPlan.value?.id == plan.id;

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: SubscriptionCard(
                        plan: plan,
                        isSelected: isSelected,
                        onTap: () => _controller.selectPlan(plan),
                      ),
                    );
                  });
                }).toList(),
              ),
            ),

            const Spacer(),

            // Кнопка покупки
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  Watch((context) {
                    final isProcessing = _controller.isProcessing.value;

                    return SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: isProcessing ? null : _handlePurchase,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          disabledBackgroundColor: Colors.grey[300],
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        child: isProcessing
                            ? const SizedBox(
                          height: 24,
                          width: 24,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                            : const Text(
                          'Продолжить',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    );
                  }),

                  const SizedBox(height: 12),

                  // Условия использования
                  Text(
                    'Подписка автоматически продлевается. Отменить можно в любой момент.',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[500],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
