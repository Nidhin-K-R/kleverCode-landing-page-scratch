import 'package:flutter/material.dart';
import 'package:klevercode_lms/custom_widgets/footer_card.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 80),
      color: Colors.grey[900],
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.school, color: Colors.white, size: 32),
                      const SizedBox(width: 10),
                      const Text(
                        'KleverCode',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Transform your future with quality education',
                    style: TextStyle(color: Colors.grey[400]),
                  ),
                ],
              ),
              FooterCard(
                title: 'Product',
                items: ['Features', 'Pricing', 'Courses', 'About'],
              ),
              FooterCard(
                title: 'Resources',
                items: ['Blog', 'Help Center', 'Community', 'Contact'],
              ),
              FooterCard(
                title: 'Legal',
                items: ['Privacy Policy', 'Terms of Service', 'Cookie Policy'],
              ),
            ],
          ),
          const SizedBox(height: 40),
          Divider(color: Colors.grey[700]),
          const SizedBox(height: 20),
          Text(
            '© 2025 KleverCode. All rights reserved.',
            style: TextStyle(color: Colors.grey[400]),
          ),
        ],
      ),
    );
  }
}
