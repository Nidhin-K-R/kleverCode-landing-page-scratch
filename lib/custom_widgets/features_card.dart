import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:klevercode_lms/providers/app_providers.dart';

class FeaturesCard extends ConsumerWidget {
  final IconData icon;
  final String title;
  final String description;
  final int index;

  const FeaturesCard({
    super.key,
    required this.title,
    required this.icon,
    required this.description,
    required this.index,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final containerValue = ref.watch(AppProviders.containerProvider);
    final isActive = containerValue == index;
    return MouseRegion(
      onEnter: (_) =>
          ref.read(AppProviders.containerProvider.notifier).state = index,
      onExit: (_) =>
          ref.read(AppProviders.containerProvider.notifier).state = null,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        height: isActive ? 310 : 280,
        width: isActive ? 280 : 250,
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(isActive ? 0.5 : 0.2),
              spreadRadius: isActive ? 4 : 2,
              blurRadius: isActive ? 20 : 10,
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 60, color: Colors.blue[700]),
            const SizedBox(height: 20),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,

                color: Colors.grey[800],
              ),
            ),
            const SizedBox(height: 10),
            Text(
              description,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
