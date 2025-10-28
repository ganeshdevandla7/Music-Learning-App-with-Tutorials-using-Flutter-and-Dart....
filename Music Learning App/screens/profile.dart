import 'package:flutter/material.dart';
import 'nowplaying.dart';

class PlaylistDetailScreen extends StatelessWidget {
  final Map<String, String> playlist;

  PlaylistDetailScreen({required this.playlist});

  final List<Map<String, String>> tutorials = [
    {'title': 'Lesson 1: Introduction', 'duration': '5:30'},
    {'title': 'Lesson 2: Basic Chords', 'duration': '8:15'},
    {'title': 'Lesson 3: Strumming Patterns', 'duration': '7:45'},
  ];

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
              itemCount: tutorials.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(child: Text('${index + 1}')),
                  title: Text(tutorials[index]['title']!),
                  subtitle: Text(tutorials[index]['duration']!),
                  trailing: Icon(Icons.play_arrow),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => NowPlayingScreen()),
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