import 'package:flutter/material.dart';
import 'package:go_router_tt/app_router.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  @override
  void initState() {
    super.initState();

    // Initialize any necessary state or variables here
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Setting')),
      body: Column(
        children: [
          Center(child: Text('Setting Screen')),

          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              goRouterNotifier.isLoggedIn = false;
            },
            child: Text('Logout'),
          ),
        ],
      ),
    );
  }
}
