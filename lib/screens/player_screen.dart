import 'package:flutter/material.dart';
import 'package:sonix/theme/theme_model.dart';
import '../widgets/bottom_nav_bar.dart';

// --- State for Playback ---
// We'll use a simple StatefulWidget to manage playback state and animation
class PlayerPage extends StatefulWidget {
  final ThemeModel themeModel;
  const PlayerPage({super.key, required this.themeModel});

  @override
  State<PlayerPage> createState() => _PlayerPageState();
}

class _PlayerPageState extends State<PlayerPage> with TickerProviderStateMixin {
  bool _isPlaying = true;
  double _playbackPosition = 0.5;

  late AnimationController _animationController;
  late AnimationController _fadeController;
  late AnimationController _rotationController;
  // A tween for subtle scaling on button press
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<double> _rotationAnimation; 

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    );
    
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(_animationController);
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );
    _rotationAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _rotationController, curve: Curves.linear),
    );
    
    _fadeController.forward();
    if (_isPlaying) {
      _rotationController.repeat();
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    _fadeController.dispose();
    _rotationController.dispose();
    super.dispose();
  }

  void _togglePlayPause() {
    setState(() {
      _isPlaying = !_isPlaying;
      // Animate the button when toggling
      if (_isPlaying) {
        _animationController.reverse();
        _rotationController.repeat();
      } else {
        _animationController.forward();
        _rotationController.stop();
      }
    });
  }

  // Gradient for the primary highlight color
  final LinearGradient _playerGradient = const LinearGradient(
    colors: [Color(0xFF8E24AA), Color(0xFFFF4081)], // A vibrant purple-pink
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  @override
  Widget build(BuildContext context) {
    // Determine colors based on the current theme for dynamic elements
    final bool isDark = widget.themeModel.isDarkMode;
    final Color textColor = isDark ? Colors.white : Colors.black;
    final Color subTextColor = isDark ? Colors.white70 : Colors.black54;

    return Scaffold(
      appBar: AppBar(
        // The "Live" indicator and moon/sun icon
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const Padding(
          padding: EdgeInsets.only(left: 8.0),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(radius: 4, backgroundColor: Colors.red),
              SizedBox(width: 4),
              Text('LIVE', style: TextStyle(color: Colors.red, fontSize: 14)),
            ],
          ),
        ),
        leadingWidth: 80,
        actions: [
          IconButton(
            icon: Icon(
              isDark ? Icons.wb_sunny_outlined : Icons.mode_night_outlined,
              color: textColor,
            ),
            onPressed: widget.themeModel.toggleTheme,
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                  const SizedBox(height: 50),
                  // --- Album Art Area ---
                  _buildAlbumArt(isDark),
                  const SizedBox(height: 50),

                  // --- Song Info ---
                  Text(
                    'M83',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  Text(
                    "Hurry Up, We're Dreaming",
                    style: TextStyle(
                      fontSize: 16,
                      color: subTextColor,
                    ),
                  ),
                  const SizedBox(height: 30),

                  // --- Playback Slider ---
                  _buildPlaybackSlider(isDark),
                  const SizedBox(height: 50),

                  // --- Player Controls ---
                  _buildPlayerControls(),
                  const SizedBox(height: 50),
                  
                  // --- Volume Slider (from second image) ---
                  _buildVolumeSlider(isDark),
                  const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
          
          // --- "Listening Together" Section ---
          _buildListeningTogether(),

        ],
      ),
      bottomNavigationBar: SonixBottomNavigationBar(themeModel: widget.themeModel, currentIndex: 1),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color.fromARGB(255, 187, 107, 245),
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildAlbumArt(bool isDark) {
    return Container(
      width: 250,
      height: 250,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        // This gradient simulates the background glow shown in the image
        gradient: _playerGradient, 
        boxShadow: isDark
            ? [
                BoxShadow(
                  color: Colors.purple.withOpacity(0.4),
                  blurRadius: 50,
                  spreadRadius: 5,
                ),
              ]
            : null,
      ),
      child: Center(
        child: AnimatedBuilder(
          animation: _rotationAnimation,
          builder: (context, child) {
            return Transform.rotate(
              angle: _rotationAnimation.value * 2 * 3.14159,
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: Colors.grey, // Placeholder for actual album image
                  // Placeholder for the inner album art and waves
                  image: const DecorationImage(
                    image: AssetImage('assets/album_art_placeholder.png'), // Add an image here
                    fit: BoxFit.cover,
                  ),
                ),
                // You would overlay wave indicators here with custom painting/widgets
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildPlaybackSlider(bool isDark) {
    return Column(
      children: [
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            overlayColor: Colors.transparent, // Remove hover effect
            activeTrackColor: isDark ? _playerGradient.colors.first : _playerGradient.colors.last,
            inactiveTrackColor: isDark ? Colors.white12 : Colors.black12,
            trackHeight: 4.0,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7.0),
          ),
          child: Slider(
            value: _playbackPosition,
            min: 0.0,
            max: 1.0,
            onChanged: (double value) {
              setState(() {
                _playbackPosition = value;
              });
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('3:13', style: TextStyle(color: isDark ? Colors.white54 : Colors.black54)),
              Text('4:00', style: TextStyle(color: isDark ? Colors.white54 : Colors.black54)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPlayerControls() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Previous Button
        IconButton(
          icon: const Icon(Icons.skip_previous, size: 36),
          color: Colors.white,
          onPressed: () {},
        ),
        const SizedBox(width: 30),

        // Play/Pause Button with Animation
        GestureDetector(
          onTap: _togglePlayPause,
          child: AnimatedBuilder(
            animation: _scaleAnimation,
            builder: (context, child) {
              return Transform.scale(
                scale: _scaleAnimation.value,
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: _playerGradient,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.purple.withOpacity(0.6),
                        blurRadius: 20,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Icon(
                      _isPlaying ? Icons.pause : Icons.play_arrow,
                      size: 40,
                      color: Colors.white,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(width: 30),

        // Next Button
        IconButton(
          icon: const Icon(Icons.skip_next, size: 36),
          color: Colors.white,
          onPressed: () {},
        ),
      ],
    );
  }
  
  Widget _buildVolumeSlider(bool isDark) {
    // This element is present in the second image.
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.volume_up, color: isDark ? Colors.white54 : Colors.black54),
        Expanded(
          child: SliderTheme(
            data: SliderTheme.of(context).copyWith(
              overlayColor: Colors.transparent,
              activeTrackColor: isDark ? _playerGradient.colors.first.withOpacity(0.7) : _playerGradient.colors.last.withOpacity(0.7),
              inactiveTrackColor: isDark ? Colors.white12 : Colors.black12,
              trackHeight: 2.0,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 5.0),
            ),
            child: Slider(
              value: 0.7, // Hardcoded volume value
              min: 0.0,
              max: 1.0,
              onChanged: (double value) {
                // Handle volume change
              },
            ),
          ),
        ),
      ],
    );
  }
  
  Widget _buildListeningTogether() {
    // This section is from the second image
    List<Map<String, String>> listeners = [
      {'initial': 'A', 'name': 'Alex M.', 'role': 'Host'},
      {'initial': 'S', 'name': 'Sarah K.', 'role': ''},
      {'initial': 'M', 'name': 'Mike T.', 'role': ''},
      {'initial': 'E', 'name': 'Emma L.', 'role': ''},
    ];

    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Theme.of(context).bottomNavigationBarTheme.backgroundColor,
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).brightness == Brightness.dark ? Colors.white10 : Colors.black12,
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.people, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'Listening Together',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).textTheme.bodyMedium!.color,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text('4', style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                ),
                child: const Text('Invite'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: listeners.length + 1, // +1 for the '+' button
              itemBuilder: (context, index) {
                if (index < listeners.length) {
                  // Listener Avatar
                  final listener = listeners[index];
                  return Padding(
                    padding: const EdgeInsets.only(right: 16.0),
                    child: Column(
                      children: [
                        _buildListenerAvatar(listener),
                      ],
                    ),
                  );
                } else {
                  // Add Listener Button
                  return _buildAddListenerButton();
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildListenerAvatar(Map<String, String> listener) {
    return Stack(
      children: [
        CircleAvatar(
          radius: 20,
          backgroundColor: Theme.of(context).primaryColor,
          child: Text(
            listener['initial']!,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        if (listener['role'] == 'Host')
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text(
                'Host',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 8,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
      ],
    );
  }
  
  Widget _buildAddListenerButton() {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: _playerGradient, // Use the vibrant gradient
      ),
      child: const Icon(Icons.add, color: Colors.white),
    );
  }


}

// NOTE: You'll need to create a dummy image named 'assets/album_art_placeholder.png' 
// and add the 'assets/' folder to your pubspec.yaml file under the 'assets' section 
// for the image placeholder to work.