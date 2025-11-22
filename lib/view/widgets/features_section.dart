import 'package:flutter/material.dart';
import 'package:klevercode_lms/custom_widgets/features_card.dart';

class FeaturesSection extends StatelessWidget {
  const FeaturesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 80),
      child: Column(
        children: [
          Text(
            'Why Choose KleverCode?',
            style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: Colors.grey[800],
            ),
          ),
          const SizedBox(height: 50),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: FeaturesCard(
                  icon: Icons.video_library,
                  title: 'Video Courses',
                  description:
                      'Access thousands of video lessons from expert instructors',
                  index: 0,
                ),
              ),
              SizedBox(width: 20),
              Expanded(
                child: FeaturesCard(
                  icon: Icons.assessment,
                  title: 'Progress Tracking',
                  description:
                      'Monitor your learning progress with detailed analytics',
                  index: 1,
                ),
              ),
              SizedBox(width: 20),
              Expanded(
                child: FeaturesCard(
                  icon: Icons.verified,
                  title: 'Certificates',
                  description: 'Earn certificates upon course completion',
                  index: 2,
                ),
              ),
              SizedBox(width: 20),
              Expanded(
                child: FeaturesCard(
                  icon: Icons.people,
                  title: 'Community',
                  description:
                      'Connect with learners and instructors worldwide',
                  index: 3,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
