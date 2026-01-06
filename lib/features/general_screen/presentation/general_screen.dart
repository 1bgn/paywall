// features/home/presentation/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:paywall/di/init_di.dart';
import 'package:paywall/features/general_screen/presentation/widgets/content_card.dart';
import 'package:signals/signals_flutter.dart';
import 'controller/general_controller.dart';

class GeneralScreen extends StatefulWidget {
  const GeneralScreen({Key? key}) : super(key: key);

  @override
  State<GeneralScreen> createState() => _GeneralScreenState();
}

class _GeneralScreenState extends State<GeneralScreen> {
  final _controller = getIt<GeneralController>();

  @override
  void initState() {
    super.initState();
    _controller.loadContent();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _handleLogout() async {
    await _controller.logout();
    if (mounted) {
      Navigator.of(context).pushNamedAndRemoveUntil(
        '/',
            (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          'Главная',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.black87),
            onPressed: () {
              // Открыть настройки
            },
          ),
        ],
      ),
      body: Watch((context) {
        final isLoading = _controller.isLoading.value;
        final items = _controller.items.value;

        if (isLoading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (items.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.inbox_outlined,
                  size: 80,
                  color: Colors.grey[400],
                ),
                const SizedBox(height: 16),
                Text(
                  'Пока ничего нет',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: () => _controller.loadContent(),
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: items.length + 1, // +1 для кнопки выхода
            itemBuilder: (context, index) {
              // Последний элемент - кнопка выхода
              if (index == items.length) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: Center(
                    child: TextButton.icon(
                      onPressed: _handleLogout,
                      icon: const Icon(Icons.logout, color: Colors.red),
                      label: const Text(
                        'Выйти',
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                );
              }

              final item = items[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: ContentCard(
                  title: item['title'] as String,
                  description: item['description'] as String,
                  icon: item['icon'] as IconData,
                  color: item['color'] as Color,
                  onTap: () {
                    // Обработка нажатия
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Открыто: ${item['title']}'),
                        duration: const Duration(seconds: 1),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Добавить новый элемент'),
              duration: Duration(seconds: 1),
            ),
          );
        },
        backgroundColor: Colors.blue,
        child: const Icon(Icons.add),
      ),
    );
  }
}
