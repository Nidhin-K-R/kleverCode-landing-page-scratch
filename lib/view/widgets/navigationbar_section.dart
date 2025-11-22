import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:klevercode_lms/custom_widgets/navigation_buttons.dart';
import 'package:klevercode_lms/providers/app_providers.dart';

class NavigationbarSection extends ConsumerWidget {
  const NavigationbarSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scroll = ref.watch(AppProviders.scrollProvider);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      height: 70,
      decoration: BoxDecoration(
        color: scroll ? Colors.white : Colors.transparent,
        boxShadow: scroll
            ? [BoxShadow(color: Colors.black12, blurRadius: 10)]
            : [],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(
                  Icons.school,
                  color: scroll ? Colors.blue[700] : Colors.white,
                  size: 32,
                ),
                const SizedBox(width: 10),
                Text(
                  'KleverCode',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: scroll ? Colors.blue[700] : Colors.white,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                NavigationButtons(text: 'Features', index: 0),
                NavigationButtons(text: 'Courses', index: 1),
                NavigationButtons(text: 'Pricing', index: 2),
                NavigationButtons(text: 'About', index: 3),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[700],
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: const Text(
                    'Get Started',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
