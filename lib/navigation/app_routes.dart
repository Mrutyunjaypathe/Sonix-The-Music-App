// lib/navigation/app_routes.dart

import 'package:flutter/material.dart';
import '../screens/home_page.dart';
import '../screens/friends_page.dart';
import '../screens/player_screen.dart';
import '../screens/profile_page.dart';
import '../screens/playlist_page.dart';
import '../theme/theme_model.dart';

class AppRoutes {
  static const String home = '/home';
  static const String friends = '/friends';
  static const String player = '/player';
  static const String profile = '/profile';
  static const String playlist = '/playlist';

  static Route<dynamic> generateRoute(RouteSettings settings, ThemeModel themeModel) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(
          builder: (_) => SonixHomePage(
            isDarkMode: themeModel.isDarkMode,
            toggleTheme: themeModel.toggleTheme,
            themeModel: themeModel,
          ),
        );
      case friends:
        return MaterialPageRoute(
          builder: (_) => FriendsPage(
            isDarkMode: themeModel.isDarkMode,
          ),
        );
      case player:
        return MaterialPageRoute(
          builder: (_) => PlayerPage(
            themeModel: themeModel,
          ),
        );
      case profile:
        return MaterialPageRoute(
          builder: (_) => ProfilePage(
            isDarkMode: themeModel.isDarkMode,
          ),
        );
      case playlist:
        return MaterialPageRoute(
          builder: (_) => PlaylistPage(
            isDarkMode: themeModel.isDarkMode,
          ),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => SonixHomePage(
            isDarkMode: themeModel.isDarkMode,
            toggleTheme: themeModel.toggleTheme,
            themeModel: themeModel,
          ),
        );
    }
  }

  static void navigateToHome(BuildContext context, ThemeModel themeModel) {
    Navigator.pushReplacementNamed(context, home);
  }

  static void navigateToFriends(BuildContext context) {
    Navigator.pushNamed(context, friends);
  }

  static void navigateToPlayer(BuildContext context) {
    Navigator.pushNamed(context, player);
  }

  static void navigateToProfile(BuildContext context) {
    Navigator.pushNamed(context, profile);
  }

  static void navigateToPlaylist(BuildContext context) {
    Navigator.pushNamed(context, playlist);
  }
}