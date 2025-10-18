import 'package:flutter/material.dart';
import 'profile_widgets.dart';

class ProfileScreen extends StatefulWidget {
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final TextEditingController _usernameController = TextEditingController();
  String _errorText = '';

  @override
  Widget build(BuildContext context) {
    // Detect screen orientation
    final orientation = MediaQuery.of(context).orientation;
    final orientationText =
    orientation == Orientation.portrait ? 'Portrait' : 'Landscape';

    return Scaffold(
      appBar: AppBar(
        title: Text('Profile Screen'),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              buildProfilePicture(),
              SizedBox(height: 10),
              buildRichText(),
              SizedBox(height: 10),
              buildButtonsRow(),
              SizedBox(height: 10),
              buildDescriptionBox(),
              SizedBox(height: 10),
              TextField(
                controller: _usernameController,
                decoration: InputDecoration(
                  labelText: 'Username',
                  border: OutlineInputBorder(),
                  errorText: _errorText.isEmpty ? null : _errorText,
                ),
              ),
              SizedBox(height: 8),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    if (_usernameController.text.isEmpty) {
                      _errorText = 'Username cannot be empty';
                    } else {
                      _errorText = '';
                    }
                  });
                },
                child: Text('Validate'),
              ),
              Spacer(),
              Text(
                'Orientation: $orientationText',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
