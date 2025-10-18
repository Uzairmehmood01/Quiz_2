import 'package:flutter/material.dart';

/// Profile Picture - using Asset Image
Widget buildProfilePicture() {
  return CircleAvatar(
    radius: 50,
    backgroundImage: AssetImage('assets/profile.jpg'), // ✅ Make sure this image exists
  );
}

/// RichText: Bold name + smaller email
Widget buildRichText() {
  return RichText(
    textAlign: TextAlign.center,
    text: TextSpan(
      style: TextStyle(color: Colors.black),
      children: [
        TextSpan(
          text: 'John Doe\n',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        TextSpan(
          text: 'john.doe@example.com',
          style: TextStyle(fontSize: 14, color: Colors.grey),
        ),
      ],
    ),
  );
}

/// Row with ElevatedButton and TextButton
Widget buildButtonsRow() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      ElevatedButton(
        onPressed: () {},
        child: Text('Follow'),
      ),
      SizedBox(width: 10),
      TextButton(
        onPressed: () {},
        child: Text('Message'),
      ),
    ],
  );
}

/// Description in colored Container
Widget buildDescriptionBox() {
  return Container(
    padding: EdgeInsets.all(12),
    color: Colors.blue.shade50,
    child: Text(
      'Hi! I am a Flutter developer exploring basic widgets and layouts.',
      style: TextStyle(fontSize: 14),
    ),
  );
}
