// features/onboarding/presentation/screens/onboarding_screen.dart
import 'package:flutter/material.dart';
import 'package:paywall/di/init_di.dart';
import 'package:paywall/features/onboarding/presentation/widgets/onboarding_content.dart';
import 'package:signals/signals_flutter.dart';

import '../controller/onboarding_screen_controller.dart';
import '../domain/onboarding_item.dart';


class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = getIt<OnboardingController>();
  final _pageController = PageController();

  final List<OnboardingItem> _pages = [
    OnboardingItem(
      title: 'Добро пожаловать',
      description: 'Откройте для себя новые возможности с нашим приложением',
      icon: Icons.rocket_launch,
      color: Colors.blue,
    ),
    OnboardingItem(
      title: 'Простота использования',
      description: 'Интуитивный интерфейс для максимального комфорта',
      icon: Icons.touch_app,
      color: Colors.purple,
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    _controller.currentPage.value = index;
  }

  Future<void> _onContinue() async {
    final currentPage = _controller.currentPage.value;

    if (currentPage < _pages.length - 1) {
      // Переход на следующую страницу
      _pageController.animateToPage(
        currentPage + 1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      // Завершение онбординга
      await _controller.complete();
      if (mounted) {
        Navigator.of(context).pushReplacementNamed('/paywall');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // PageView с контентом
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: _onPageChanged,
                itemCount: _pages.length,
                itemBuilder: (context, index) {
                  return OnboardingContent(item: _pages[index]);
                },
              ),
            ),

            // Индикаторы и кнопка
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [


                  // Кнопка "Продолжить"
                  Watch((context) {
                    final isLastPage = _controller.currentPage.value == _pages.length - 1;

                    return SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: _onContinue,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        child: Text(
                          isLastPage ? 'Начать' : 'Продолжить',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
