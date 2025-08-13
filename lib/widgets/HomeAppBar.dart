import 'package:flutter/material.dart';
import 'package:badges/badges.dart' as badges;

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          const Icon(
            Icons.sort,
            size: 30,
            color: Color(0xFF7E62F6),
          ),
          const Padding(
            padding: EdgeInsets.only(left: 20),
            child: Text(
              'Ecommerce',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF7E62F6),
              ),
            ),
          ),

          const Spacer(),

          // Tombol ke List Chat
          IconButton(
            icon: const Icon(Icons.chat_bubble_outline,
                size: 28, color: Color(0xFF7E62F6)),
            onPressed: () {
              Navigator.pushNamed(context, '/listChat');
            },
          ),

          const SizedBox(width: 10),

          // Badge Cart
          badges.Badge(
            badgeStyle: const badges.BadgeStyle(
              badgeColor: Color(0xFF7E62F6),
              padding: EdgeInsets.all(8),
            ),
            badgeContent: const Text(
              '9',
              style: TextStyle(color: Colors.white),
            ),
            child: InkWell(
              onTap: () {
                Navigator.pushNamed(context, '/CartPage');
              },
              child: const Icon(
                Icons.shopping_cart,
                size: 30,
                color: Color(0xFF7E62F6),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
