// features/home/controller/home_controller.dart
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:signals/signals.dart';

import '../../../../core/storage/shared_prefs_service.dart';
@Injectable()
class GeneralController {
  final isLoading = signal<bool>(false);
  final items = signal<List<Map<String, dynamic>>>([]);

  Future<void> loadContent() async {
    isLoading.value = true;

    // Эмуляция загрузки данных
    await Future.delayed(const Duration(seconds: 1));

    // Тестовые данные
    items.value = [
      {
        'title': 'Мои проекты',
        'description': 'Управление вашими проектами',
        'icon': Icons.folder,
        'color': Colors.blue,
      },
      {
        'title': 'Аналитика',
        'description': 'Статистика и отчеты',
        'icon': Icons.analytics,
        'color': Colors.purple,
      },
      {
        'title': 'Настройки',
        'description': 'Персонализация приложения',
        'icon': Icons.settings,
        'color': Colors.orange,
      },
      {
        'title': 'Справка',
        'description': 'Помощь и поддержка',
        'icon': Icons.help_outline,
        'color': Colors.green,
      },
      {
        'title': 'Уведомления',
        'description': 'Управление уведомлениями',
        'icon': Icons.notifications,
        'color': Colors.red,
      },
    ];

    isLoading.value = false;
  }

  Future<void> logout() async {
    final prefs = SharedPrefsService.instance;
    await prefs.setBool(StorageKeys.onboardingCompleted, false);
    await prefs.setBool(StorageKeys.hasActiveSubscription, false);
    await prefs.remove(StorageKeys.selectedPlan);
  }

  void dispose() {
    isLoading.dispose();
    items.dispose();
  }
}
