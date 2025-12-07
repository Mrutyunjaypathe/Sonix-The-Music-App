// lib/widgets/live_section.dart

import 'package:flutter/material.dart';

class LiveSection extends StatefulWidget {
  final String title;
  final String subtitle;
  final String tag;
  final int listeners;
  final bool isLive; // Renamed from 'live' and 'isLive' to a single prop for clarity
  final bool isDarkMode;

  const LiveSection({
    super.key,
    required this.title,
    required this.subtitle,
    required this.tag,
    required this.listeners,
    required this.isLive,
    required this.isDarkMode,
  });

  @override
  State<LiveSection> createState() => _LiveSectionState();
}

class _LiveSectionState extends State<LiveSection> {
  bool isHovered = false;

  String _getAlbumCover(String subtitle) {
    if (subtitle.contains('Midnight City')) {
      return 'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=300&h=300&fit=crop'; // Synthwave/Electronic
    } else if (subtitle.contains('Levitating')) {
      return 'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=300&h=300&fit=crop'; // Pop/Dance
    } else if (subtitle.contains('River')) {
      return 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=300&h=300&fit=crop'; // Folk/Nature
    }
    return 'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=300&h=300&fit=crop'; // Default
  }

  @override
  Widget build(BuildContext context) {
    final Color cardColor = widget.isDarkMode ? const Color(0xFF111111) : Colors.white;
    final Color textColor = widget.isDarkMode ? Colors.white : Colors.black;
    final Color subTextColor = widget.isDarkMode ? Colors.white70 : Colors.black54;

    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        // Hover Animation: lifts the card and increases shadow/glow
        transform: Matrix4.translationValues(0, isHovered ? -8 : 0, 0),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isHovered ? 0.3 : 0.1),
              blurRadius: isHovered ? 20 : 10,
              offset: Offset(0, isHovered ? 8 : 4),
            ),
          ],
        ),
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Album Art
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                image: DecorationImage(
                  image: NetworkImage(_getAlbumCover(widget.subtitle)),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          widget.title,
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textColor),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      // Tag
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: widget.isDarkMode ? Colors.white10 : Colors.black12,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Text(
                          widget.tag,
                          style: TextStyle(fontSize: 12, color: subTextColor),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  // Subtitle
                  Text(
                    widget.subtitle,
                    style: TextStyle(fontSize: 14, color: subTextColor),
                  ),
                  const SizedBox(height: 8),
                  // Listeners Info
                  Text(
                    '${widget.listeners} listeners by Alex M.',
                    style: TextStyle(fontSize: 12, color: widget.isDarkMode ? Colors.white54 : Colors.black38),
                  ),
                ],
              ),
            ),
            // Live Status and Play Button
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (widget.isLive)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.8),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Text('LIVE', style: TextStyle(fontSize: 12, color: Colors.white, fontWeight: FontWeight.bold)),
                  )
                else
                  const SizedBox(height: 24), // Maintain vertical alignment
                const SizedBox(height: 12),
                // Play Button
                Icon(
                  widget.isLive ? Icons.play_circle_filled : Icons.play_circle_outlined,
                  size: 48,
                  color: widget.isDarkMode ? Colors.white : Colors.black,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}