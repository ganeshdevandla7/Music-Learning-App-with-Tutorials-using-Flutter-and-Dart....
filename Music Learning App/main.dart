import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Music Learning App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.blue),
        useMaterial3: true,
      ),
      home: SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// Simple Audio Player without conflicts
class SimpleAudioPlayer {
  static final AudioPlayer _player = AudioPlayer();
  static bool _isPlaying = false;
  static String? _currentUrl;

  static Future<void> play(String url) async {
    try {
      if (_currentUrl != url) {
        await _player.play(UrlSource(url));
        _currentUrl = url;
      } else if (!_isPlaying) {
        await _player.resume();
      }
      _isPlaying = true;
    } catch (e) {
      print('Error playing audio: $e');
    }
  }

  static Future<void> pause() async {
    await _player.pause();
    _isPlaying = false;
  }

  static Future<void> stop() async {
    await _player.stop();
    _isPlaying = false;
    _currentUrl = null;
  }

  static bool get isPlaying => _isPlaying;
}

// Songs List
final List<Map<String, dynamic>> songs = [
  {
    'id': '1',
    'title': 'Guitar Lesson 1 - Basic Chords',
    'artist': 'Music Tutorial',
    'url': 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3',
    'duration': '5:30',
  },
  {
    'id': '2',
    'title': 'Piano Scales Practice',
    'artist': 'Music Tutorial',
    'url': 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3',
    'duration': '4:15',
  },
  {
    'id': '3',
    'title': 'Drum Rhythm Basics',
    'artist': 'Music Tutorial',
    'url': 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-3.mp3',
    'duration': '6:20',
  },
  {
    'id': '4',
    'title': 'Vocal Warmup Exercises',
    'artist': 'Music Tutorial',
    'url': 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-4.mp3',
    'duration': '3:45',
  },
];

// Splash Screen
class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToHome();
  }

  _navigateToHome() async {
    await Future.delayed(Duration(seconds: 2));
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.music_note, size: 80, color: Colors.white),
            SizedBox(height: 20),
            Text(
              'Music Learn',
              style: TextStyle(
                fontSize: 32,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Login Screen
class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Welcome Back',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 40),
            TextField(
              controller: _emailController,
              decoration: InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => HomeScreen()),
                );
              },
              child: Text('Login', style: TextStyle(fontSize: 18)),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
              ),
            ),
            SizedBox(height: 20),
            TextButton(
              onPressed: () {},
              child: Text('Create Account'),
            ),
          ],
        ),
      ),
    );
  }
}

// Main Home Screen with Navigation
class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    HomeContent(),
    PlaylistListScreen(),
    SearchScreen(),
    FavoritesScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Music Learn'),
        actions: [
          IconButton(icon: Icon(Icons.notifications), onPressed: () {}),
        ],
      ),
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.library_music), label: 'Playlists'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favorites'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

// Home Content
class HomeContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Featured Tutorials', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          SizedBox(height: 20),
          _buildTutorialCard('Guitar Basics', 'Learn basic chords', context, 0),
          _buildTutorialCard('Piano Fundamentals', 'Start with scales', context, 1),
          _buildTutorialCard('Drum Patterns', 'Basic rhythms', context, 2),
          _buildTutorialCard('Vocal Training', 'Breathing exercises', context, 3),
        ],
      ),
    );
  }

  Widget _buildTutorialCard(String title, String subtitle, BuildContext context, int songIndex) {
    return Card(
      child: ListTile(
        leading: Icon(Icons.music_video, size: 40),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: Icon(Icons.play_arrow),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => NowPlayingScreen(song: songs[songIndex])),
          );
        },
      ),
    );
  }
}

// Playlist List Screen
class PlaylistListScreen extends StatelessWidget {
  final List<Map<String, String>> playlists = [
    {'title': 'Beginner Guitar', 'songs': '12 tutorials'},
    {'title': 'Piano Classics', 'songs': '8 tutorials'},
    {'title': 'Drum Basics', 'songs': '10 tutorials'},
    {'title': 'Vocal Warmups', 'songs': '15 tutorials'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Playlists')),
      body: ListView.builder(
        itemCount: playlists.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: Icon(Icons.playlist_play, size: 40),
              title: Text(playlists[index]['title']!),
              subtitle: Text(playlists[index]['songs']!),
              trailing: Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PlaylistDetailScreen(playlist: playlists[index]),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

// Playlist Detail Screen
class PlaylistDetailScreen extends StatelessWidget {
  final Map<String, String> playlist;

  PlaylistDetailScreen({required this.playlist});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(playlist['title']!)),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all(20),
            child: Row(
              children: [
                Icon(Icons.playlist_play, size: 60),
                SizedBox(width: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(playlist['title']!, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    Text(playlist['songs']!),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: songs.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(child: Text('${index + 1}')),
                  title: Text(songs[index]['title']),
                  subtitle: Text(songs[index]['duration']),
                  trailing: Icon(Icons.play_arrow),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => NowPlayingScreen(song: songs[index])),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// Now Playing Screen
class NowPlayingScreen extends StatefulWidget {
  final Map<String, dynamic>? song;

  const NowPlayingScreen({this.song, Key? key}) : super(key: key);

  @override
  _NowPlayingScreenState createState() => _NowPlayingScreenState();
}

class _NowPlayingScreenState extends State<NowPlayingScreen> {
  bool _isPlaying = false;
  int _currentSongIndex = 0;

  @override
  void initState() {
    super.initState();
    _setupAudio();
  }

  void _setupAudio() {
    if (widget.song != null) {
      _currentSongIndex = songs.indexWhere((s) => s['id'] == widget.song!['id']);
      if (_currentSongIndex == -1) _currentSongIndex = 0;
    }
    _playCurrentSong();
  }

  void _playCurrentSong() async {
    try {
      await SimpleAudioPlayer.play(songs[_currentSongIndex]['url']);
      setState(() {
        _isPlaying = true;
      });
    } catch (e) {
      print('Error playing song: $e');
      // Fallback - just show UI as playing
      setState(() {
        _isPlaying = true;
      });
    }
  }

  void _playPause() async {
    if (_isPlaying) {
      await SimpleAudioPlayer.pause();
      setState(() {
        _isPlaying = false;
      });
    } else {
      await SimpleAudioPlayer.play(songs[_currentSongIndex]['url']);
      setState(() {
        _isPlaying = true;
      });
    }
  }

  void _playNext() {
    setState(() {
      _currentSongIndex = (_currentSongIndex + 1) % songs.length;
    });
    _playCurrentSong();
  }

  void _playPrevious() {
    setState(() {
      _currentSongIndex = (_currentSongIndex - 1) % songs.length;
      if (_currentSongIndex < 0) _currentSongIndex = songs.length - 1;
    });
    _playCurrentSong();
  }

  @override
  Widget build(BuildContext context) {
    final currentSong = songs[_currentSongIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text('Now Playing'),
        actions: [
          IconButton(
            icon: Icon(Icons.graphic_eq),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => EqualizerScreen()),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.music_note, size: 200, color: Colors.blue),
                  SizedBox(height: 30),
                  Text(currentSong['title'],
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center),
                  SizedBox(height: 10),
                  Text(currentSong['artist'] ?? 'Unknown Artist',
                      style: TextStyle(fontSize: 16, color: Colors.grey)),
                  SizedBox(height: 10),
                  Text(currentSong['duration'],
                      style: TextStyle(fontSize: 14, color: Colors.grey)),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              children: [
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      icon: Icon(Icons.skip_previous, size: 40),
                      onPressed: _playPrevious,
                    ),
                    IconButton(
                      icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow, size: 50),
                      onPressed: _playPause,
                    ),
                    IconButton(
                      icon: Icon(Icons.skip_next, size: 40),
                      onPressed: _playNext,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    SimpleAudioPlayer.stop();
    super.dispose();
  }
}

// Equalizer Screen
class EqualizerScreen extends StatefulWidget {
  @override
  _EqualizerScreenState createState() => _EqualizerScreenState();
}

class _EqualizerScreenState extends State<EqualizerScreen> {
  double _bass = 0.5;
  double _treble = 0.5;
  double _mid = 0.5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Equalizer')),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            _buildEQSlider('Bass', _bass, (value) => setState(() => _bass = value)),
            _buildEQSlider('Mid', _mid, (value) => setState(() => _mid = value)),
            _buildEQSlider('Treble', _treble, (value) => setState(() => _treble = value)),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {},
              child: Text('Reset to Default'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEQSlider(String label, double value, Function(double) onChanged) {
    return Column(
      children: [
        Text(label, style: TextStyle(fontSize: 16)),
        Slider(
          value: value,
          onChanged: onChanged,
        ),
      ],
    );
  }
}

// Search Screen
class SearchScreen extends StatefulWidget {
  @override
  _SearchScreenState createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  final List<String> _recentSearches = ['Guitar', 'Piano', 'Drums', 'Vocals'];
  final List<String> _categories = ['Instruments', 'Genres', 'Artists', 'Tutorials'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Search')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search tutorials...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            Text('Categories', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Wrap(
              spacing: 10,
              children: _categories.map((category) => Chip(label: Text(category))).toList(),
            ),
            SizedBox(height: 20),
            Text('Recent Searches', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Expanded(
              child: ListView.builder(
                itemCount: _recentSearches.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Icon(Icons.history),
                    title: Text(_recentSearches[index]),
                    onTap: () {},
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Favorites Screen
class FavoritesScreen extends StatelessWidget {
  final List<Map<String, String>> favorites = [
    {'title': 'Guitar Lesson 1', 'type': 'Tutorial'},
    {'title': 'Piano Scales', 'type': 'Exercise'},
    {'title': 'Drum Basics', 'type': 'Tutorial'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Favorites')),
      body: favorites.isEmpty
          ? Center(child: Text('No favorites yet'))
          : ListView.builder(
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: Icon(Icons.favorite, color: Colors.red),
              title: Text(favorites[index]['title']!),
              subtitle: Text(favorites[index]['type']!),
              trailing: Icon(Icons.play_arrow),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => NowPlayingScreen()),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

// Profile Screen
class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profile')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(
              radius: 50,
              child: Icon(Icons.person, size: 50),
            ),
            SizedBox(height: 20),
            Text('John Doe', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text('Beginner Musician'),
            SizedBox(height: 30),
            _buildSettingsItem('Account Settings', Icons.person, context),
            _buildSettingsItem('Notification Settings', Icons.notifications, context),
            _buildSettingsItem('Privacy', Icons.security, context),
            _buildSettingsItem('Help & Support', Icons.help, context),
            _buildSettingsItem('About', Icons.info, context),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {},
              child: Text('Logout'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                minimumSize: Size(double.infinity, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsItem(String title, IconData icon, BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        trailing: Icon(Icons.arrow_forward),
        onTap: () {
          // Add navigation or functionality here
        },
      ),
    );
  }
}
