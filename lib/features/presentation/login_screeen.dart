import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:go_router_tt/app_route_name.dart';
import 'package:go_router_tt/app_router.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: Text('Login Screen')),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              // Navigate to home screen
              context.go('/home');
              //context.goNamed(homeRoute);
              goRouterNotifier.isLoggedIn = true;
            },
            child: Text('Go to Home Screen'),
          ),
        ],
      ),
    );
  }
}
