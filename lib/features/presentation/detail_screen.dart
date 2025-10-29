import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  final String name;
  final int age;
  final Function(String) updateName;
  const DetailScreen({super.key, required this.name, required this.age, required this.updateName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detail Screen'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: Text('Name: $name, Age: $age')),
          SizedBox(height: 20,),
          ElevatedButton(
            onPressed: () {
              // Update the name when button is pressed
              updateName('Updated Name');
            },
            child: Text('Update Name'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text('Go Back'),
          ),
        ],
      ),

    );
  }
}
