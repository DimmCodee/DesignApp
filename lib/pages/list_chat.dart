import 'package:flutter/material.dart';

class ChatListPage extends StatelessWidget {
  final List<Map<String, String>> chats = [
    {
      'name': 'Zhafranium',
      'message': 'Halo, ada yang bisa dibantu?',
      'time': '13:00',
      'avatar': 'assets/images/items/zhafra.jpg'
    },
    {
      'name': 'Dimash Uuer',
      'message': 'Oke, terima kasih!',
      'time': '12:30',
      'avatar': 'assets/images/items/oidunn.jpg'
    },
    {
      'name': 'OhWallie',
      'message': 'Okay,  Thanks a lot',
      'time': '12:30',
      'avatar': 'assets/images/items/ohwalae.jpg'
    },
  ];

  ChatListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80),
        child: AppBar(
          backgroundColor: const Color(0xFF7E62F6),
          elevation: 4,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
          ),
          title: const Text(
            'Chat List',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: chats.length,
        itemBuilder: (context, index) {
          final chat = chats[index];
          return GestureDetector(
            onTap: () {
              Navigator.pushNamed(
                context,
                '/ChatDetail',
                arguments: chat['name'],
              );
            },
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundImage: AssetImage(chat['avatar']!),
                  radius: 25,
                ),
                title: Text(
                  chat['name']!,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF333333),
                  ),
                ),
                subtitle: Text(
                  chat['message']!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.grey),
                ),
                trailing: Text(
                  chat['time']!,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
