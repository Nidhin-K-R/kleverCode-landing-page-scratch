import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:klevercode_lms/providers/app_providers.dart';
import 'package:klevercode_lms/view/widgets/course_section.dart';
import 'package:klevercode_lms/view/widgets/cta_section.dart';
import 'package:klevercode_lms/view/widgets/features_section.dart';
import 'package:klevercode_lms/view/widgets/footer_section.dart';
import 'package:klevercode_lms/view/widgets/hero_section.dart';
import 'package:klevercode_lms/view/widgets/navigationbar_section.dart';
import 'package:klevercode_lms/view/widgets/review_section.dart';
import 'package:klevercode_lms/view/widgets/status_section.dart';

class Landingpage extends ConsumerWidget {
  const Landingpage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ScrollController scrollController = ScrollController();
    final scroll = ref.watch(AppProviders.scrollProvider);
    scrollController.addListener(() {
      if (scrollController.offset > 50 && !scroll) {
        ref.read(AppProviders.scrollProvider.notifier).state = true;
      } else if (scrollController.offset < 50 && scroll) {
        ref.read(AppProviders.scrollProvider.notifier).state = false;
      }
    });
    return Scaffold(
      body: Scrollbar(
        controller: scrollController,
        thumbVisibility: true,
        child: Stack(
          children: [
            SingleChildScrollView(
              //scrollDirection: Axis.vertical,
              controller: scrollController,
              child: Column(
                children: [
                  const HeroSection(),
                  const FeaturesSection(),
                  const StatusSection(),
                  const CourseSection(),
                  const ReviewSection(),
                  const CtaSection(),
                  SizedBox(height: 40),
                  const FooterSection(),
                ],
              ),
            ),
            const NavigationbarSection(),
          ],
        ),
      ),
    );
  }
}
