import 'package:flutter/material.dart';

class CartAppBar extends StatelessWidget {
  const CartAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          // Efek shadow di bawah AppBar
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          // Tombol back yang pakai Navigator.pop
          InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            borderRadius: BorderRadius.circular(30),
            child: const Padding(
              padding: EdgeInsets.all(8.0),
              child: Icon(
                Icons.arrow_back,
                color: Colors.black,
                size: 26,
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Teks "Cart" dengan ikon
          Row(
            children: [
              const Icon(
                Icons.shopping_cart,
                color: Colors.black,
                size: 24,
              ),
              const SizedBox(width: 6),
              Text(
                'Cart',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  fontFamily: 'Roboto', // Ganti font family jika mau
                ),
              ),
            ],
          ),
          const Spacer(),
          // Popup Menu Button
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, size: 28, color: Colors.black),
            onSelected: (value) {
              if (value == 'Settings') {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Settings selected')),
                );
              } else if (value == 'Help') {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Help selected')),
                );
              }
            },
            itemBuilder: (BuildContext context) => [
              const PopupMenuItem(
                value: 'Settings',
                child: Text('Settings'),
              ),
              const PopupMenuItem(
                value: 'Help',
                child: Text('Help'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
