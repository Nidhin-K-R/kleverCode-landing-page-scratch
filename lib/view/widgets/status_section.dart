import 'package:flutter/material.dart';
import 'package:klevercode_lms/custom_widgets/status_card.dart';

class StatusSection extends StatelessWidget {
  const StatusSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 60),
      color: Colors.blue[50],
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          const StatusCard(number: '1000+', label: 'Active Students'),
          const StatusCard(number: '50+', label: 'Courses'),
          const StatusCard(number: '50+', label: 'Expert Instructors'),
          const StatusCard(number: '95%', label: 'Success Rate'),
        ],
      ),
    );
  }
}
