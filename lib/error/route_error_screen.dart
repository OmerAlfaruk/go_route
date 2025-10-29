import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RouteErrorScreen extends StatelessWidget {
  const RouteErrorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Error')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Center(
            child: Text('An error occurred while navigating to the route.'),
          ),
          ElevatedButton(
            onPressed: () {
              context.go('/login');
            },
            child: Text('go back'),
          ),
        ],
      ),
    );
  }
}
