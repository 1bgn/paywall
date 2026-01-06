// features/paywall/presentation/widgets/feature_list.dart
import 'package:flutter/material.dart';

class FeatureList extends StatelessWidget {
  const FeatureList({Key? key}) : super(key: key);

  final List<Map<String, dynamic>> _features = const [
    {
      'icon': Icons.check_circle,
      'text': 'Без рекламы',
    },
    {
      'icon': Icons.check_circle,
      'text': 'Полный доступ к контенту',
    },
    {
      'icon': Icons.check_circle,
      'text': 'Приоритетная поддержка',
    },
    {
      'icon': Icons.check_circle,
      'text': 'Эксклюзивные функции',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        children: _features.map((feature) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              children: [
                Icon(
                  feature['icon'] as IconData,
                  size: 24,
                  color: Colors.green,
                ),
                const SizedBox(width: 12),
                Text(
                  feature['text'] as String,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
