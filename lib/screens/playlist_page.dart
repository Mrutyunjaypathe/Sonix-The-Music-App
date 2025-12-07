// lib/screens/playlist_page.dart

import 'package:flutter/material.dart';
import '../widgets/bottom_nav_bar.dart';
import '../theme/theme_model.dart';

// Mock Data Structure for Songs
class PlaylistSong {
  final String title;
  final String artist;
  final String duration;
  final bool isExplicit;
  final bool isPlaying;

  PlaylistSong({
    required this.title,
    required this.artist,
    required this.duration,
    this.isExplicit = false,
    this.isPlaying = false,
  });
}

class PlaylistPage extends StatefulWidget {
  final bool isDarkMode;
  const PlaylistPage({super.key, required this.isDarkMode});

  @override
  State<PlaylistPage> createState() => _PlaylistPageState();
}

class _PlaylistPageState extends State<PlaylistPage> {
  // Mock Data
  final String _playlistTitle = 'Late Night Vibes';
  final String _playlistDescription =
      'A collection of chill electronic and synth-pop tracks for late-night drives and coding sessions.';
  final String _playlistCreator = 'Alex Morgan';
  final String _playlistStats = '85 Songs | 5h 27m';

  final List<PlaylistSong> _songs = [
    PlaylistSong(
      title: 'Midnight City',
      artist: 'M83',
      duration: '4:00',
      isPlaying: true,
    ),
    PlaylistSong(title: 'Levitating', artist: 'Dua Lipa', duration: '3:23'),
    PlaylistSong(
      title: 'Take Me Out',
      artist: 'Franz Ferdinand',
      duration: '3:57',
    ),
    PlaylistSong(
      title: 'The Less I Know The Better',
      artist: 'Tame Impala',
      duration: '3:36',
    ),
    PlaylistSong(title: 'Electric Feel', artist: 'MGMT', duration: '3:49'),
    PlaylistSong(
      title: 'Blinding Lights',
      artist: 'The Weeknd',
      duration: '3:20',
    ),
    PlaylistSong(title: 'River', artist: 'Joni Mitchell', duration: '4:04'),
    PlaylistSong(title: 'Genesis', artist: 'Grimes', duration: '4:15'),
    PlaylistSong(title: 'Kids', artist: 'MGMT', duration: '5:02'),
    PlaylistSong(title: 'Time to Pretend', artist: 'MGMT', duration: '4:21'),
    PlaylistSong(title: 'Tongue Tied', artist: 'Grouplove', duration: '3:38'),
  ];

  // For the sticky header effect
  final ScrollController _scrollController = ScrollController();
  double _scrollOffset = 0.0;
  final double _maxHeaderHeight = 300.0;
  final double _minHeaderHeight = 90.0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_updateScrollOffset);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_updateScrollOffset);
    _scrollController.dispose();
    super.dispose();
  }

  void _updateScrollOffset() {
    setState(() {
      _scrollOffset = _scrollController.offset;
    });
  }

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = Theme.of(context).primaryColor;
    final Color cardColor = widget.isDarkMode
        ? const Color(0xFF111111)
        : Colors.white;
    final Color textColor = widget.isDarkMode ? Colors.white : Colors.black;
    final Color subTextColor = widget.isDarkMode
        ? Colors.white70
        : Colors.black54;

    // Calculate collapse factor (0.0 to 1.0)
    final double collapseFactor =
        (_scrollOffset / (_maxHeaderHeight - _minHeaderHeight)).clamp(0.0, 1.0);
    final double currentHeaderHeight =
        _maxHeaderHeight -
        (_maxHeaderHeight - _minHeaderHeight) * collapseFactor;

    // Gradient colors for the "Play All" button and header glow
    const LinearGradient playButtonGradient = LinearGradient(
      colors: [Color(0xFF8E24AA), Color(0xFFD81B60)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

    return Scaffold(
      body: Stack(
        children: [
          // --- Song List (Scrollable Background) ---
          CustomScrollView(
            controller: _scrollController,
            slivers: [
              // --- Playlist Header (Sliver) ---
              SliverToBoxAdapter(
                child: _buildPlaylistHeader(
                  currentHeaderHeight,
                  collapseFactor,
                  primaryColor,
                  textColor,
                  subTextColor,
                  playButtonGradient,
                ),
              ),

              // --- Song List Items ---
              SliverPadding(
                padding: const EdgeInsets.only(
                  bottom: 100.0,
                ), // Space for bottom bar
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final song = _songs[index];
                    return _buildSongTile(
                      song,
                      textColor,
                      subTextColor,
                      primaryColor,
                    );
                  }, childCount: _songs.length),
                ),
              ),
            ],
          ),

          // --- Sticky Top Header/App Bar ---
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: _buildStickyHeader(collapseFactor, textColor, subTextColor),
          ),
        ],
      ),
      bottomNavigationBar: SonixBottomNavigationBar(
        themeModel: ThemeModel()
          ..setThemeMode(widget.isDarkMode ? ThemeMode.dark : ThemeMode.light),
        currentIndex: 1,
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

  Widget _buildPlaylistHeader(
    double currentHeaderHeight,
    double collapseFactor,
    Color primaryColor,
    Color textColor,
    Color subTextColor,
    LinearGradient playButtonGradient,
  ) {
    return Container(
      height: currentHeaderHeight,
      padding: const EdgeInsets.only(top: 80, left: 20, right: 20, bottom: 10),
      decoration: BoxDecoration(
        color: widget.isDarkMode ? const Color(0xFF1A1A1A) : Colors.grey[100],
      ),
      child: Opacity(
        // Fade out elements as header collapses
        opacity: (1.0 - collapseFactor * 1.5).clamp(0.0, 1.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Album Art Placeholder
              Center(
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    gradient: playButtonGradient,
                  ),
                  child: const Icon(
                    Icons.music_note,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
              ),
              const SizedBox(height: 4),

              // Playlist Details
              Text(
                _playlistTitle,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
              Text(
                '$_playlistStats',
                style: TextStyle(
                  fontSize: 9,
                  color: subTextColor.withOpacity(0.7),
                ),
              ),
              const SizedBox(height: 4),

              // Play All Button
              _buildPlayAllButton(playButtonGradient),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStickyHeader(
    double collapseFactor,
    Color textColor,
    Color subTextColor,
  ) {
    // Determine background color based on scroll and theme
    final Color backgroundColor =
        (widget.isDarkMode ? Colors.black : Colors.white).withOpacity(
          collapseFactor,
        );

    // Determine opacity of the title. Start transparent, become opaque.
    final double titleOpacity = (collapseFactor - 0.5) * 2.0;

    return Container(
      height: _minHeaderHeight,
      padding: const EdgeInsets.only(top: 50, left: 16, right: 16),
      decoration: BoxDecoration(color: backgroundColor),
      child: Row(
        children: [
          IconButton(
            icon: Icon(Icons.arrow_back_ios, color: textColor),
            onPressed: () => Navigator.pop(context),
          ),

          Expanded(
            child: Opacity(
              opacity: titleOpacity.clamp(0.0, 1.0),
              child: Text(
                _playlistTitle,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),

          // Action Buttons
          Icon(Icons.share_outlined, color: subTextColor, size: 24),
          const SizedBox(width: 8),
          Icon(Icons.more_vert, color: subTextColor, size: 24),
        ],
      ),
    );
  }

  Widget _buildPlayAllButton(LinearGradient gradient) {
    return Container(
      width: double.infinity,
      height: 40,
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(20),
      ),
      child: ElevatedButton.icon(
        onPressed: () {},
        icon: const Icon(
          Icons.play_arrow_rounded,
          color: Colors.white,
          size: 20,
        ),
        label: const Text(
          'Play All',
          style: TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          padding: EdgeInsets.zero,
        ),
      ),
    );
  }

  Widget _buildSongTile(
    PlaylistSong song,
    Color textColor,
    Color subTextColor,
    Color primaryColor,
  ) {
    return Container(
      color: song.isPlaying
          ? primaryColor.withOpacity(0.1)
          : Colors.transparent,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: [
          // Play/Music Icon
          Icon(
            song.isPlaying ? Icons.volume_up : Icons.music_note_outlined,
            color: song.isPlaying
                ? primaryColor
                : subTextColor.withOpacity(0.7),
            size: 20,
          ),
          const SizedBox(width: 16),

          // Song Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  song.title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: song.isPlaying ? primaryColor : textColor,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  song.artist,
                  style: TextStyle(fontSize: 14, color: subTextColor),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),

          // Duration and Options
          Text(
            song.duration,
            style: TextStyle(
              fontSize: 14,
              color: subTextColor.withOpacity(0.7),
            ),
          ),
          const SizedBox(width: 12),
          Icon(Icons.more_vert, color: subTextColor.withOpacity(0.7), size: 20),
        ],
      ),
    );
  }
}
