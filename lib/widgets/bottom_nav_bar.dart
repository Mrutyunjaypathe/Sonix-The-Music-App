// lib/widgets/bottom_nav_bar.dart

import 'package:flutter/material.dart';
import '../navigation/app_routes.dart';
import '../theme/theme_model.dart';

class SonixBottomNavigationBar extends StatelessWidget {
  final ThemeModel themeModel;
  final int currentIndex;
  const SonixBottomNavigationBar({super.key, required this.themeModel, this.currentIndex = 0});

  @override
  Widget build(BuildContext context) {
    // Determine the background color from the theme model
    final bool isDark = themeModel.isDarkMode;
    final Color navBarColor = isDark
        ? const Color(0xFF111111) // Darker than background, like in the image
        : Colors.white;
    final Color selectedColor = Theme.of(context).primaryColor;
    final Color unselectedColor = isDark ? Colors.white70 : Colors.black54;

    // Use BottomAppBar to support the Floating Action Button's notch
    return BottomAppBar(
      color: navBarColor,
      shape: const CircularNotchedRectangle(),
      notchMargin: 8.0,
      height: 60,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          // Home
          _buildNavItem(Icons.home, 'Home', currentIndex == 0 ? selectedColor : unselectedColor, () {
            if (currentIndex != 0) {
              AppRoutes.navigateToHome(context, themeModel);
            }
          }),
          // Playlist
          _buildNavItem(Icons.queue_music, 'Playlist', currentIndex == 1 ? selectedColor : unselectedColor, () {
            AppRoutes.navigateToPlaylist(context);
          }),
          const SizedBox(width: 48), // The space for the FAB
          // Friends
          _buildNavItem(Icons.people_alt_outlined, 'Friends', currentIndex == 2 ? selectedColor : unselectedColor, () {
            AppRoutes.navigateToFriends(context);
          }),
          // Profile
          _buildNavItem(Icons.person_outline, 'Profile', currentIndex == 3 ? selectedColor : unselectedColor, () {
            AppRoutes.navigateToProfile(context);
          }),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, Color color, VoidCallback onPressed) {
    return Expanded(
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          padding: const EdgeInsets.all(8),
          child: Icon(icon, color: color, size: 24),
        ),
      ),
    );
  }
}