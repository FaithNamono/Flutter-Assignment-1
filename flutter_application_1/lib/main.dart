import 'package:flutter/material.dart';

void main() {
  runApp(ProfileCardApp());
}

class ProfileCardApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile Card',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: ProfileCardScreen(),
    );
  }
}

class ProfileCardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile Card'),
        backgroundColor: Colors.blue[800],
        elevation: 4,
      ),
      body: Center(
        child: Card(
          elevation: 8,
          margin: EdgeInsets.all(20),
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Profile Picture
                CircleAvatar(
                  radius: 60,
                  backgroundImage: AssetImage(
                    'assets/images/profile.jpg',
                  ),
                ),
                SizedBox(height: 20),
                
                // Name
                Text(
                  'Namono Faith',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[800],
                  ),
                ),
                SizedBox(height: 8),
                
                // Title
                Text(
                  'Student',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey[600],
                    fontStyle: FontStyle.italic,
                  ),
                ),
                SizedBox(height: 24),
                
                // Contact Details
                ContactDetail(
                  icon: Icons.email,
                  detail: 'faithnamono4@gmail.com',
                ),
                SizedBox(height: 12),
                
                ContactDetail(
                  icon: Icons.phone,
                  detail: '+256 740 256465',
                ),
                SizedBox(height: 12),
                
                ContactDetail(
                  icon: Icons.location_on,
                  detail: 'Kampala, Uganda',
                ),
                SizedBox(height: 20),
                
                // Social Media Icons
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SocialIcon(icon: Icons.facebook),
                    SizedBox(width: 16),
                    SocialIcon(icon: Icons.link),
                    SizedBox(width: 16),
                    SocialIcon(icon: Icons.work),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ContactDetail extends StatelessWidget {
  final IconData icon;
  final String detail;

  const ContactDetail({
    Key? key,
    required this.icon,
    required this.detail,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          icon,
          color: Colors.blue[600],
          size: 20,
        ),
        SizedBox(width: 12),
        Text(
          detail,
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey[700],
          ),
        ),
      ],
    );
  }
}

class SocialIcon extends StatelessWidget {
  final IconData icon;

  const SocialIcon({
    Key? key,
    required this.icon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: Colors.blue[50],
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        color: Colors.blue[600],
        size: 20,
      ),
    );
  }
}