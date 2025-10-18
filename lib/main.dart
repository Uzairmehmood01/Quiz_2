import 'package:flutter/material.dart';
import 'profile_screen.dart';

void main() {
  runApp(ProfileApp());
}

class ProfileApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ProfileApp',
      debugShowCheckedModeBanner: false,
      home: ProfileScreen(),
    );
  }
}
