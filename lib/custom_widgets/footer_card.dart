import 'package:flutter/material.dart';

class FooterCard extends StatelessWidget {
  final String title;
  final List<String> items;
  const FooterCard({super.key, required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 15),
        ...items.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Text(item, style: TextStyle(color: Colors.grey[400])),
          ),
        ),
      ],
    );
  }
}
