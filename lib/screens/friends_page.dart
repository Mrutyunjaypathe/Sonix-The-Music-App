// lib/screens/friends_page.dart

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../widgets/bottom_nav_bar.dart';
import '../theme/theme_model.dart';

// Data models for the friend lists (Updated with canAdd for Suggested list)
class Friend {
  final String initial;
  final String fullName;
  final String handle;
  final int mutualCount;
  final bool isOnline;
  final String? currentlyListening;
  final String? playlist;
  final bool canAdd; // New property for suggested list

  Friend({
    required this.initial,
    required this.fullName,
    required this.handle,
    required this.mutualCount,
    required this.isOnline,
    this.currentlyListening,
    this.playlist,
    this.canAdd = false, // Default to false
  });
}

class FriendsPage extends StatefulWidget {
  final bool isDarkMode;
  const FriendsPage({super.key, required this.isDarkMode});

  @override
  State<FriendsPage> createState() => _FriendsPageState();
}

class _FriendsPageState extends State<FriendsPage> {
  int _selectedTabIndex = 0;
  int? _hoveredActivityIndex;
  int? _hoveredFriendIndex;

  final List<String> _tabs = ['Friends (3)', 'Pending (1)', 'Suggested (1)'];

  // --- Mock Data Definitions ---

  // Friends List (for Tab 0)
  final List<Friend> _friendsList = [
    Friend(initial: 'E', fullName: 'Emma Wilson', handle: '@emmaw', mutualCount: 5, isOnline: true),
    Friend(initial: 'J', fullName: 'Josh Chen', handle: '@joshc', mutualCount: 3, isOnline: true),
    Friend(initial: 'M', fullName: 'Maya Patel', handle: '@mayap', mutualCount: 8, isOnline: false),
  ];

  // Pending List (for Tab 1)
  final List<Friend> _pendingList = [
    Friend(initial: 'S', fullName: 'Sarah K.', handle: '@sarahk', mutualCount: 1, isOnline: false),
  ];

  // Suggested List (for Tab 2)
  final List<Friend> _suggestedList = [
    Friend(initial: 'S', fullName: 'Sarah Kim', handle: '@sarahk', mutualCount: 1, isOnline: false, canAdd: true),
  ];

  // Online Activity List (Top Section, only visible on Tab 0)
  final List<Friend> _onlineActivity = [
    Friend(
      initial: 'E',
      fullName: 'Emma Wilson',
      handle: '@emmaw',
      mutualCount: 5,
      isOnline: true,
      currentlyListening: 'Blinding Lights • The Weeknd',
      playlist: 'Midnight Vibes',
    ),
    Friend(
      initial: 'J',
      fullName: 'Josh Chen',
      handle: '@joshc',
      mutualCount: 3,
      isOnline: true,
      currentlyListening: 'Good 4 U • Olivia Rodrigo',
      playlist: 'Pop Hits',
    ),
  ];

  // Helper method to get the list corresponding to the selected tab
  List<Friend> _getCurrentFriendList() {
    switch (_selectedTabIndex) {
      case 0:
        return _friendsList;
      case 1:
        return _pendingList;
      case 2:
        return _suggestedList;
      default:
        return [];
    }
  }

  // Helper method to get different image IDs based on initials
  String _getImageId(String initial) {
    switch (initial) {
      case 'E': return '1';
      case 'J': return '2';
      case 'M': return '3';
      case 'S': return '4';
      default: return '5';
    }
  }

  // Helper method to get album covers for songs
  String _getSongAlbumCover(String song) {
    if (song.contains('Blinding Lights')) {
      return 'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=50&h=50&fit=crop'; // Synthwave
    } else if (song.contains('Good 4 U')) {
      return 'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=50&h=50&fit=crop'; // Pop
    }
    return 'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=50&h=50&fit=crop'; // Default
  }

  // Helper for Avatar with Online/Offline Indicator
  Widget _buildAvatarWithIndicator(Friend friend, Color primaryColor) {
    // Hide the online indicator on the pending screen as per the image
    final bool showIndicator = _selectedTabIndex != 1; 
    
    return Stack(
      children: [
        CircleAvatar(
          radius: 20,
          backgroundImage: NetworkImage('https://picsum.photos/80/80?random=${_getImageId(friend.initial)}'),
          backgroundColor: primaryColor.withOpacity(0.8),
        ),
        if (showIndicator)
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: friend.isOnline ? Colors.green : Colors.grey, // Green for online, Grey for offline
                shape: BoxShape.circle,
                border: Border.all(
                  color: widget.isDarkMode ? Colors.black : Colors.white, // Border to stand out on card
                  width: 1.5,
                ),
              ),
            ),
          )
      ],
    );
  }

  // --- BUILD METHODS ---

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = Theme.of(context).primaryColor;
    final Color cardColor = widget.isDarkMode ? const Color(0xFF111111) : Colors.white;
    final Color textColor = widget.isDarkMode ? Colors.white : Colors.black;
    final Color subTextColor = widget.isDarkMode ? Colors.white70 : Colors.black54;

    // Get the current list to display based on selected tab
    final List<Friend> currentList = _getCurrentFriendList();

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
        children: [
        // --- Full Width Lottie Animation Header ---
        Container(
          height: 200,
          width: double.infinity,
          margin: const EdgeInsets.only(top: 50.0),
          child: Stack(
            children: [
              // Header animation
              Lottie.asset(
                'assets/animation/Ancient_Man.json',
                repeat: true,
                animate: true,
                fit: BoxFit.contain,
                width: double.infinity,
                height: 200,
              ),
              // Profile Icon Button positioned on top right
              Positioned(
                top: 16,
                right: 16,
                child: CircleAvatar(
                  backgroundImage: const NetworkImage('https://picsum.photos/80/80?random=6'),
                  backgroundColor: primaryColor,
                ),
              ),
            ],
          ),
        ),

        // --- Search Bar ---
        Padding(
          padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 20.0, top: 10.0),
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search friends...',
              hintStyle: TextStyle(color: subTextColor),
              prefixIcon: Icon(Icons.search, color: subTextColor),
              // Only show "Online" count in Search bar when on the Friends tab (Index 0)
              suffixIcon: _selectedTabIndex == 0
                  ? Container(
                      margin: const EdgeInsets.only(right: 12),
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.green[700],
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const Text('2 Online', style: TextStyle(color: Colors.white, fontSize: 12)),
                    )
                  : null,
              fillColor: cardColor,
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
            ),
            style: TextStyle(color: textColor),
          ),
        ),

        // --- Friends Activity List (Only show in "Friends" tab) ---
        if (_selectedTabIndex == 0)
          _buildActivityList(_onlineActivity, cardColor, textColor, subTextColor, primaryColor),

        const SizedBox(height: 16),

        // --- Tab Bar (Friends, Pending, Suggested) ---
        _buildTabBar(primaryColor, textColor),

        // --- Friends List (Dynamic Content) ---
        ...currentList.asMap().entries.map((entry) => _buildFriendTile(entry.value, cardColor, textColor, subTextColor, primaryColor, entry.key)),
        const SizedBox(height: 80),
        ],
        ),
      ),
      bottomNavigationBar: SonixBottomNavigationBar(
        themeModel: ThemeModel()..setThemeMode(widget.isDarkMode ? ThemeMode.dark : ThemeMode.light),
        currentIndex: 2,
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


  Widget _buildActivityList(List<Friend> friends, Color cardColor, Color textColor, Color subTextColor, Color primaryColor) {
    return Column(
      children: friends.asMap().entries.map((entry) {
        final int index = entry.key;
        final Friend friend = entry.value;
        final bool isHovered = _hoveredActivityIndex == index;
        
        return MouseRegion(
          onEnter: (_) => setState(() => _hoveredActivityIndex = index),
          onExit: (_) => setState(() => _hoveredActivityIndex = null),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
            transform: isHovered ? Matrix4.translationValues(0, -2, 0) : Matrix4.identity(),
            decoration: BoxDecoration(
              color: isHovered ? (widget.isDarkMode ? Colors.grey[800] : Colors.grey[100]) : cardColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isHovered ? Theme.of(context).primaryColor.withOpacity(0.5) : (widget.isDarkMode ? Colors.grey.withOpacity(0.3) : Colors.grey.withOpacity(0.2)),
                width: isHovered ? 2 : 1,
              ),
              boxShadow: isHovered ? [
                BoxShadow(
                  color: Theme.of(context).primaryColor.withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ] : null,
            ),
          child: Row(
            children: [
              // Avatar
              _buildAvatarWithIndicator(friend, primaryColor),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Name and Handle
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Text(
                        '${friend.fullName} ${friend.handle}',
                        style: TextStyle(fontWeight: FontWeight.bold, color: textColor),
                      ),
                    ),
                    const SizedBox(height: 4),
                    // Listening Activity
                    Row(
                      children: [
                        Container(
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(3),
                            image: DecorationImage(
                              image: NetworkImage(_getSongAlbumCover(friend.currentlyListening ?? '')),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Text(
                              friend.currentlyListening ?? '',
                              style: TextStyle(fontSize: 14, color: subTextColor),
                            ),
                          ),
                        ),
                      ],
                    ),
                    // Playlist Context
                    Text(
                      'in "${friend.playlist}"',
                      style: TextStyle(fontSize: 12, color: primaryColor.withOpacity(0.8), fontStyle: FontStyle.italic),
                    ),
                  ],
                ),
              ),
              // Music and Chat Icons
              Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: primaryColor.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(Icons.headphones_rounded, color: primaryColor, size: 20),
                  ),
                  const SizedBox(width: 8),
                  Icon(Icons.chat_bubble_outline, color: subTextColor, size: 20),
                ],
              ),
            ],
          ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildTabBar(Color primaryColor, Color textColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: List.generate(_tabs.length, (index) {
          final isSelected = index == _selectedTabIndex;
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedTabIndex = index; // State change triggers list rebuild
              });
            },
            child: Padding(
              padding: const EdgeInsets.only(right: 20.0), // Spacing between tabs
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _tabs[index],
                    style: TextStyle(
                      color: isSelected ? textColor : textColor.withOpacity(0.5),
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  // Animated Tab Indicator
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    height: 3,
                    width: isSelected ? 80 : 0,
                    decoration: BoxDecoration(
                      color: primaryColor,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildFriendTile(Friend friend, Color cardColor, Color textColor, Color subTextColor, Color primaryColor, int index) {
    // Determine if the tile needs an 'Add' button or a 'Chat' icon/no action
    final bool showAddButton = friend.canAdd && _selectedTabIndex == 2;
    final bool isHovered = _hoveredFriendIndex == index;
    
    return MouseRegion(
      onEnter: (_) => setState(() => _hoveredFriendIndex = index),
      onExit: (_) => setState(() => _hoveredFriendIndex = null),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        transform: isHovered ? Matrix4.translationValues(0, -2, 0) : Matrix4.identity(),
        decoration: BoxDecoration(
          color: isHovered ? (widget.isDarkMode ? Colors.grey[800] : Colors.grey[100]) : cardColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isHovered ? Theme.of(context).primaryColor.withOpacity(0.5) : (widget.isDarkMode ? Colors.grey.withOpacity(0.3) : Colors.grey.withOpacity(0.2)),
            width: isHovered ? 2 : 1,
          ),
          boxShadow: isHovered ? [
            BoxShadow(
              color: Theme.of(context).primaryColor.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ] : null,
        ),
      child: Row(
        children: [
          // Avatar
          _buildAvatarWithIndicator(friend, primaryColor),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Name and Handle
                Text(
                  friend.fullName,
                  style: TextStyle(fontWeight: FontWeight.bold, color: textColor),
                ),
                Text(
                  friend.handle,
                  style: TextStyle(fontSize: 12, color: subTextColor),
                ),
                const SizedBox(height: 4),
                // Mutual Friends and Status
                Row(
                  children: [
                    Text(
                      '${friend.mutualCount} mutual',
                      style: TextStyle(fontSize: 12, color: subTextColor.withOpacity(0.7)),
                    ),
                    const SizedBox(width: 8),
                    // Show Online/Offline only on Friends (0) and Suggested (2)
                    if (_selectedTabIndex != 1) 
                      Text(
                        friend.isOnline ? 'Online' : 'Offline',
                        style: TextStyle(
                          fontSize: 12,
                          color: friend.isOnline ? Colors.green : subTextColor.withOpacity(0.7),
                          fontWeight: friend.isOnline ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          // Actions: Add Button or Chat Icon
          if (showAddButton)
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                minimumSize: const Size(60, 32),
                padding: const EdgeInsets.symmetric(horizontal: 10),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: const Text('Add', style: TextStyle(color: Colors.white, fontSize: 14)),
            )
          else if (_selectedTabIndex == 0) // Only show Chat icon on Friends list
            Icon(Icons.chat_bubble_outline, color: subTextColor, size: 20)
          else 
            const SizedBox(width: 20), // Placeholder to align the elements

        ],
      ),
      ),
    );
  }
}