import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:klevercode_lms/providers/app_providers.dart';

class NavigationButtons extends ConsumerWidget {
  final String text;
  final int index;
  const NavigationButtons({super.key, required this.text, required this.index});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scroll = ref.watch(AppProviders.scrollProvider);
    final buttonBorder = ref.watch(AppProviders.outlinrButtonProvider);
    final isActive = buttonBorder == index;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextButton(
            style: ButtonStyle(
              overlayColor: WidgetStatePropertyAll(Colors.transparent),
            ),
            onHover: (value) {
              ref.read(AppProviders.outlinrButtonProvider.notifier).state =
                  value ? index : -1;
            },

            onPressed: () {},
            child: Text(
              text,
              style: TextStyle(
                color: scroll ? Colors.grey[800] : Colors.white,
                fontSize: 16,
              ),
            ),
          ),
          SizedBox(height: 4),
          AnimatedContainer(
            duration: Duration(milliseconds: 200),
            height: 2,
            width: isActive ? 30 : 0,
            color: scroll ? Colors.blue : Colors.white,
          ),
        ],
      ),
    );
  }
}
