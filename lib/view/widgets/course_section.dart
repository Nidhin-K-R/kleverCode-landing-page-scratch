import 'package:flutter/material.dart';
import 'package:klevercode_lms/custom_widgets/course_card.dart';

class CourseSection extends StatelessWidget {
  const CourseSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 80),
      child: Column(
        children: [
          Text(
            'Popular Courses',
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
                child: const CourseCard(
                  title: 'Web Development',
                  lessons: '50 Lessons',
                  rating: '4.8',
                  index: 10,
                ),
              ),
              SizedBox(width: 20),
              Expanded(
                child: const CourseCard(
                  title: 'Flutter Development',
                  lessons: '45 Lessons',
                  rating: '4.9',
                  index: 20,
                ),
              ),
              SizedBox(width: 20),
              Expanded(
                child: const CourseCard(
                  title: 'UI/UX Design',
                  lessons: '35 Lessons',
                  rating: '4.7',
                  index: 30,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
