import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:klevercode_lms/providers/app_providers.dart';

class CourseCard extends ConsumerWidget {
  final String title;
  final String lessons;
  final String rating;
  final int index;
  const CourseCard({
    super.key,
    required this.title,
    required this.lessons,
    required this.rating,
    required this.index,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final containerProvider = ref.watch(AppProviders.containerProvider);
    final isActive = containerProvider == index;
    return MouseRegion(
      onEnter: (_) =>
          ref.read(AppProviders.containerProvider.notifier).state = index,
      onExit: (_) =>
          ref.read(AppProviders.containerProvider.notifier).state = null,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        height: isActive ? 330 : 300,
        width: isActive ? 330 : 300,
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 180,
              decoration: BoxDecoration(
                color: Colors.blue[100],
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(15),
                ),
              ),
              child: Center(
                child: Icon(
                  Icons.play_circle_outline,
                  size: 80,
                  color: Colors.blue[700],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[800],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(Icons.book, size: 16, color: Colors.grey[600]),
                      const SizedBox(width: 5),
                      Text(lessons, style: TextStyle(color: Colors.grey[600])),
                      const SizedBox(width: 20),
                      Icon(Icons.star, size: 16, color: Colors.amber),
                      const SizedBox(width: 5),
                      Text(rating, style: TextStyle(color: Colors.grey[600])),
                    ],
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
