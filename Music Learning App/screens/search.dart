import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profile')), // Added AppBar for better navigation
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            const CircleAvatar(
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
              child: const Text('Logout'),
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