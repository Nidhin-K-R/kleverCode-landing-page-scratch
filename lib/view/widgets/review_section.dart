import 'package:flutter/material.dart';
import 'package:klevercode_lms/custom_widgets/review_card.dart';

class ReviewSection extends StatelessWidget {
  const ReviewSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 80),
      color: Colors.grey[50],
      child: Column(
        children: [
          Text(
            'What Our Students Say',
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
                child: ReviewCard(
                  name: 'Sarah Johnson',
                  text:
                      'Amazing platform! The courses are well-structured and easy to follow.',
                ),
              ),
              SizedBox(width: 20),
              Expanded(
                child: ReviewCard(
                  name: 'Mike Chen',
                  text:
                      'I learned so much in just a few weeks. Highly recommend!',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
