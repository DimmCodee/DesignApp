import 'package:flutter/material.dart';

class CategoriesWidget extends StatelessWidget {
  const CategoriesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> categories = [
      'Graphic',
      'Typography',
      'Web Design',
      'Ilustration',
      'UI|UX',
    ];

    final Map<String, String> categoryImages = {
      'Graphic': 'graphic.png',
      'Typography': 'typography.png',
      'Web Design': 'web_design.png',
      'Ilustration': 'ilustration.png',
      'UI|UX': 'ui_ux.png',
    };

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (int i = 0; i < categories.length; i++)
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 10),
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Image.asset(
                    'assets/images/carts/${categoryImages[categories[i]]}',
                    width: 50,
                    height: 50,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    categories[i],
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            )
        ],
      ),
    );
  }
}
