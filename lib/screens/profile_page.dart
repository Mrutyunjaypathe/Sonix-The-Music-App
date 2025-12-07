// lib/screens/profile_page.dart

import 'package:flutter/material.dart';
import '../widgets/bottom_nav_bar.dart';
import '../theme/theme_model.dart';

// Data model for Recent Activity
class Activity {
  final String action;
  final String session;
  final String song;
  final IconData icon;
  final String timeAgo;
  final Color iconColor;

  Activity({
    required this.action,
    required this.session,
    required this.song,
    required this.icon,
    required this.timeAgo,
    required this.iconColor,
  });
}

class ProfilePage extends StatelessWidget {
  final bool isDarkMode;
  ProfilePage({super.key, required this.isDarkMode});

  // Mock Data for the page
  final String _userName = 'Alex Morgan';
  final String _bio = 'Creating vibes and sharing music moments with friends. Always discovering new sounds!';
  final List<String> _genres = ['Electronic', 'Indie Pop', 'Alternative Rock', 'Lo-Fi Hip Hop'];
  final Map<String, dynamic> _stats = const {
    'rooms_hosted': 15,
    'rooms_joined': 47,
    'hours_listened': '127h',
    'friends': 23,
  };
  final List<Activity> _recentActivity = [
    Activity(
      action: 'Hosted',
      session: '"Late Night Vibes"',
      song: 'Midnight City • M83',
      icon: Icons.music_note,
      timeAgo: '2 hours ago',
      iconColor: const Color(0xFF9C27B0), // Purple
    ),
    Activity(
      action: 'Joined',
      session: '"Workout Beats"',
      song: 'Levitating • Dua Lipa',
      icon: Icons.people,
      timeAgo: '1 day ago',
      iconColor: Colors.blueAccent,
    ),
    Activity(
      action: 'Liked',
      session: '"Study Session"',
      song: 'River • Joni Mitchell',
      icon: Icons.favorite,
      timeAgo: '2 days ago',
      iconColor: Colors.redAccent,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = Theme.of(context).primaryColor;
    final Color cardColor = isDarkMode ? const Color(0xFF111111) : Colors.white;
    final Color textColor = isDarkMode ? Colors.white : Colors.black;
    final Color subTextColor = isDarkMode ? Colors.white70 : Colors.black54;

    // Use a custom gradient for the header background effect
    const LinearGradient headerGradient = LinearGradient(
      colors: [Color.fromARGB(255, 26, 19, 29), Color.fromARGB(255, 181, 30, 81)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          // --- 1. Header and Profile Info ---
          _buildProfileHeader(primaryColor, textColor, subTextColor, headerGradient),

          // --- 2. Stats Grid ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
            child: _buildStatsGrid(cardColor, textColor, subTextColor),
          ),

          // --- 3. Recent Activity Section ---
          _buildRecentActivitySection(cardColor, textColor, subTextColor, primaryColor),

          // --- 4. Call to Action Buttons (Create Room / Find Friends) ---
          _buildCallToActions(primaryColor),
          
          const SizedBox(height: 80), // Space for the floating bottom navigation
          ],
        ),
      ),
      bottomNavigationBar: SonixBottomNavigationBar(
        themeModel: ThemeModel()..setThemeMode(isDarkMode ? ThemeMode.dark : ThemeMode.light),
        currentIndex: 3,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color.fromARGB(255, 187, 107, 245),
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildProfileHeader(Color primaryColor, Color textColor, Color subTextColor, LinearGradient gradient) {
    return Container(
      padding: const EdgeInsets.only(top: 50, left: 24, right: 24, bottom: 24),
      decoration: BoxDecoration(
        gradient: gradient,
        // Add subtle shadow for distinction
        boxShadow: [
          BoxShadow(
            color: Colors.purple.withOpacity(0.3),
            blurRadius: 30,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Row: Avatar and Actions
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Avatar
              CircleAvatar(
                radius: 30,
                backgroundImage: const NetworkImage('https://picsum.photos/150/150?random=7'),
                backgroundColor: Colors.white,
              ),
              const SizedBox(width: 16),
              // Name and Since
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(_userName, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: textColor)),
                    Text('Music lover since 2019', style: TextStyle(fontSize: 14, color: subTextColor)),
                  ],
                ),
              ),
              // Share and Settings Icons
              Row(
                children: [
                  IconButton(icon: Icon(Icons.share_outlined, color: subTextColor), onPressed: () {}),
                  IconButton(icon: Icon(Icons.settings, color: subTextColor), onPressed: () {}),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),

          // About Section in Box
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDarkMode ? const Color(0xFF111111) : Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('About', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textColor)),
                    Icon(Icons.edit_outlined, color: subTextColor, size: 20),
                  ],
                ),
                const SizedBox(height: 12),
                Text(_bio, style: TextStyle(fontSize: 14, color: subTextColor)),
                const SizedBox(height: 16),
                // Genre Tags inside the box
                Wrap(
                  spacing: 8.0,
                  runSpacing: 4.0,
                  children: _genres.map((genre) => _buildGenreTag(genre, primaryColor, subTextColor)).toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildGenreTag(String tag, Color primaryColor, Color subTextColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: primaryColor.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        tag,
        style: TextStyle(
          fontSize: 12,
          color: primaryColor,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildStatsGrid(Color cardColor, Color textColor, Color subTextColor) {
    return LayoutBuilder(
      builder: (context, constraints) {
        int crossAxisCount = constraints.maxWidth > 600 ? 4 : 2;
        double aspectRatio = constraints.maxWidth > 600 ? 1.5 : 1.8;
        return GridView.count(
          shrinkWrap: true,
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 16.0,
          mainAxisSpacing: 16.0,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: aspectRatio,
          children: [
        _buildStatCard(
          cardColor,
          textColor,
          subTextColor,
          '${_stats['rooms_hosted']}',
          'Rooms Hosted',
          Icons.meeting_room_outlined,
        ),
        _buildStatCard(
          cardColor,
          textColor,
          subTextColor,
          '${_stats['rooms_joined']}',
          'Rooms Joined',
          Icons.group_outlined,
        ),
        _buildStatCard(
          cardColor,
          textColor,
          subTextColor,
          '${_stats['hours_listened']}',
          'Hours Listened',
          Icons.access_time_outlined,
        ),
        _buildStatCard(
          cardColor,
          textColor,
          subTextColor,
          '${_stats['friends']}',
          'Friends',
          Icons.favorite_outline,
        ),
          ],
        );
      },
    );
  }

  Widget _buildStatCard(Color cardColor, Color textColor, Color subTextColor, String value, String label, IconData icon) {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(15),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
          Row(
            children: [
              Icon(icon, size: 16, color: subTextColor),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(fontSize: 14, color: subTextColor),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRecentActivitySection(Color cardColor, Color textColor, Color subTextColor, Color primaryColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Recent Activity',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textColor),
              ),
              Text(
                'See All',
                style: TextStyle(fontSize: 14, color: primaryColor),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Activity List
          Container(
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              children: _recentActivity.map((activity) => _buildActivityTile(activity, textColor, subTextColor)).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityTile(Activity activity, Color textColor, Color subTextColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
      child: Row(
        children: [
          // Icon
          Icon(activity.icon, color: activity.iconColor, size: 24),
          const SizedBox(width: 12),
          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    style: TextStyle(fontSize: 16, color: subTextColor),
                    children: [
                      TextSpan(
                        text: activity.action,
                        style: TextStyle(fontWeight: FontWeight.bold, color: textColor),
                      ),
                      TextSpan(text: ' ${activity.session}'),
                    ],
                  ),
                ),
                Text(activity.song, style: TextStyle(fontSize: 13, color: subTextColor.withOpacity(0.7))),
              ],
            ),
          ),
          // Time Ago
          Text(activity.timeAgo, style: TextStyle(fontSize: 13, color: subTextColor)),
        ],
      ),
    );
  }

  Widget _buildCallToActions(Color primaryColor) {
    // Gradient for the primary button
    const LinearGradient createRoomGradient = LinearGradient(
      colors: [Color.fromARGB(255, 150, 60, 245), Color.fromARGB(255, 221, 137, 245)],
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    );

    return Padding(
      padding: const EdgeInsets.only(top: 24.0, left: 16, right: 16),
      child: Row(
        children: [
          // Create Room Button
          Expanded(
            child: Container(
              height: 50,
              decoration: BoxDecoration(
                gradient: createRoomGradient,
                borderRadius: BorderRadius.circular(25),
              ),
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add_circle_outline, color: Colors.white),
                label: const Text('Create Room', style: TextStyle(color: Colors.white, fontSize: 16)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                  padding: EdgeInsets.zero,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Find Friends Button
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: Icon(Icons.person_add_alt_1_outlined, color: primaryColor),
              label: Text('Find Friends', style: TextStyle(color: primaryColor, fontSize: 16)),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                side: BorderSide(color: primaryColor, width: 2),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                padding: EdgeInsets.zero,
              ),
            ),
          ),
        ],
      ),
    );
  }
}