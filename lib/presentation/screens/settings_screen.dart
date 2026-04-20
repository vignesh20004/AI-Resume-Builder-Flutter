import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.palette),
            title: Text("Theme"),
            subtitle: Text("Light / Dark"),
          ),
          ListTile(
            leading: Icon(Icons.api),
            title: Text("API Settings"),
            subtitle: Text("Configure OpenAI / backend URL"),
          ),
          ListTile(
            leading: Icon(Icons.info),
            title: Text("About"),
            subtitle: Text("AI Resume Builder App"),
          ),
        ],
      ),
    );
  }
}