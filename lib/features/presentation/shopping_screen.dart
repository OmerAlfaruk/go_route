import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ShoppingScreen extends StatefulWidget {
  const ShoppingScreen({super.key});

  @override
  State<ShoppingScreen> createState() => _ShoppingScreenState();
}

class _ShoppingScreenState extends State<ShoppingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Shopping'),
      ),
      body: Column(
        children: [
          Center(
            child: Text('Shopping Screen'),
          ),
          ElevatedButton(
            onPressed: () => context.push('/tracking/some_name'),
            child: Text('Go to Tracking Screen'),
          ),
        ],
      ),
    );
  }
}