// lib/widgets/user_card.dart

import 'package:flutter/material.dart';

class UserCard extends StatelessWidget {
  final String initial;
  final String name;
  final String status;
  final Color color;
  final bool isDarkMode;

  const UserCard({
    super.key,
    required this.initial,
    required this.name,
    required this.status,
    required this.color,
    required this.isDarkMode,
  });

  String _getImageUrl(String initial) {
    switch (initial) {
      case 'E': return 'https://picsum.photos/120/120?random=1';
      case 'J': return 'https://picsum.photos/120/120?random=2';
      case 'M': return 'https://picsum.photos/120/120?random=3';
      case 'S': return 'https://picsum.photos/120/120?random=4';
      default: return 'https://picsum.photos/120/120?random=5';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        children: [
          CircleAvatar(
            backgroundImage: NetworkImage(_getImageUrl(initial)),
            backgroundColor: color,
            radius: 30,
          ),
          const SizedBox(height: 8),
          Text(
            name,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: isDarkMode ? Colors.white : Colors.black,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            status,
            style: TextStyle(fontSize: 12, color: isDarkMode ? Colors.white54 : Colors.black54),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}