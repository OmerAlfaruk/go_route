import 'package:flutter/material.dart';

class TrackingScreen extends StatefulWidget {
  final String name;
  const TrackingScreen({super.key, required this.name});

  @override
  State<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends State<TrackingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tracking'),
      ),
      body: Center(
        child: Text('Tracking Screen'),
      ),
    );
  }
}
