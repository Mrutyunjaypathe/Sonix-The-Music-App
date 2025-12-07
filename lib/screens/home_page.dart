// lib/screens/home_page.dart

import 'package:flutter/material.dart';
import '../widgets/user_card.dart';
import '../widgets/live_section.dart';
import '../widgets/discover_card.dart';
import '../widgets/bottom_nav_bar.dart';
import '../theme/theme_model.dart';

class SonixHomePage extends StatelessWidget {
  final bool isDarkMode;
  final VoidCallback toggleTheme;
  final ThemeModel themeModel;

  const SonixHomePage({
    super.key,
    required this.isDarkMode,
    required this.toggleTheme,
    required this.themeModel,
  });

  @override
  Widget build(BuildContext context) {
    // The main background color will now automatically be applied via the ThemeData
    final Color textColor = isDarkMode ? Colors.white : Colors.black;
    final Color subTextColor = isDarkMode ? Colors.white70 : Colors.black54;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Top Header Section (Banner & Info) ---
            _buildHeaderSection(context, textColor, subTextColor),
            const SizedBox(height: 24),

            // --- Create Room & Quick Join Buttons ---
            _buildActionButtons(context, isDarkMode),
            const SizedBox(height: 24),

            // --- User Cards Section ---
            _buildUserCards(isDarkMode),
            const SizedBox(height: 24),

            // --- Live Sessions Section ---
            _buildLiveSessions(isDarkMode),
            const SizedBox(height: 24),

            // --- Discover Weekly Card ---
            DiscoverCard(isDarkMode: isDarkMode),
            const SizedBox(height: 100), // Spacing for FAB
          ],
        ),
      ),
      // --- Floating Action Button and Bottom Bar ---
      bottomNavigationBar: SonixBottomNavigationBar(
        themeModel: themeModel,
        currentIndex: 0,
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

  Widget _buildHeaderSection(
    BuildContext context,
    Color textColor,
    Color subTextColor,
  ) {
    return Stack(
      children: [
        // Banner Image Container
        Container(
          height: 300,
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(20),
            ),
            image: DecorationImage(
              image: AssetImage('images/banner.png'),
              fit: BoxFit.cover,
              alignment: Alignment.center,
            ),
          ),
        ),
        // Gradient Overlay for text readability
        Container(
          height: 300,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(20),
            ),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black.withOpacity(0.0),
                Colors.black.withOpacity(0.9),
              ],
            ),
          ),
        ),
        // Theme Toggle Button
        Positioned(
          top: 50,
          right: 20,
          child: IconButton(
            onPressed: toggleTheme,
            icon: Icon(
              isDarkMode ? Icons.light_mode : Icons.dark_mode,
              color: Colors.white,
              size: 28,
            ),
          ),
        ),
        // Header Text Info
        Positioned(
          bottom: 20,
          left: 20,
          right: 20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Welcome to Sonix',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Listen together, feel together',
                style: TextStyle(fontSize: 18, color: Colors.white70),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  const Icon(Icons.people, color: Colors.white70),
                  const SizedBox(width: 4),
                  const Text(
                    '12.5K online',
                    style: TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(width: 16),
                  const Icon(Icons.meeting_room, color: Colors.white70),
                  const SizedBox(width: 4),
                  const Text(
                    '85 rooms active',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons(BuildContext context, bool isDarkMode) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        children: [
          // Create Room Button
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color.fromARGB(255, 150, 60, 245),
                    Color.fromARGB(255, 221, 137, 245),
                  ],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(25),
              ),
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add, color: Colors.white),
                label: const Text(
                  'Create Room',
                  style: TextStyle(color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Quick Join Button
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: Icon(
                Icons.login,
                color: isDarkMode ? Colors.white70 : Colors.black54,
              ),
              label: Text(
                'Quick Join',
                style: TextStyle(
                  color: isDarkMode ? Colors.white70 : Colors.black54,
                ),
              ),
              style: OutlinedButton.styleFrom(
                side: BorderSide(
                  color: isDarkMode ? Colors.white12 : Colors.black12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserCards(bool isDarkMode) {
    return SizedBox(
      height: 120,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        children: [
          UserCard(
            initial: 'E',
            name: 'Emma',
            status: 'Blinding Lights',
            color: const Color.fromARGB(255, 145, 112, 237),
            isDarkMode: isDarkMode,
          ),
          UserCard(
            initial: 'J',
            name: 'Josh',
            status: 'Good 4 U',
            color: const Color.fromARGB(255, 87, 85, 238),
            isDarkMode: isDarkMode,
          ),
          UserCard(
            initial: 'M',
            name: 'Maya',
            status: 'Offline',
            color: const Color.fromARGB(255, 115, 113, 230),
            isDarkMode: isDarkMode,
          ),
          UserCard(
            initial: 'S',
            name: 'Sarah',
            status: 'Happier',
            color: const Color.fromARGB(255, 230, 113, 115),
            isDarkMode: isDarkMode,
          ),
        ],
      ),
    );
  }

  Widget _buildLiveSessions(bool isDarkMode) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Live Sessions',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: isDarkMode ? Colors.white : Colors.black,
            ),
          ),
          const SizedBox(height: 16),
          LiveSection(
            title: 'Late Night Vibes',
            subtitle: 'Midnight City • M83',
            tag: 'Electronic',
            listeners: 12,
            isLive: true,
            isDarkMode: isDarkMode,
          ),
          const SizedBox(height: 16),
          LiveSection(
            title: 'Workout Beats',
            subtitle: 'Levitating • Dua Lipa',
            tag: 'Pop',
            listeners: 8,
            isLive: true,
            isDarkMode: isDarkMode,
          ),
          const SizedBox(height: 16),
          LiveSection(
            title: 'Study Session',
            subtitle: 'River • Joni Mitchell',
            tag: 'Folk',
            listeners: 25,
            isLive: false,
            isDarkMode: isDarkMode,
          ),
        ],
      ),
    );
  }
}
