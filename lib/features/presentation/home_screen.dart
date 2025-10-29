import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin{
late TabController _tabController;
@override
void initState() {
  super.initState();
  _tabController = TabController(length: 2, vsync: this);
}

@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(

      title: Text("Home"),
      bottom: TabBar(
        controller: _tabController, // ✅ must add controller
        tabs: [
          Tab(
            text: 'Chat',
            icon: Icon(Icons.chat),
          ),
          Tab(text: 'Group',
            icon: Icon(Icons.group),
          ),
        ],
      ),
    ),
    drawer: Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.blue,
            ),
            child: Text(
              'Menu',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
              ),
            ),
          ),
          ListTile(
            leading: Icon(Icons.home),
            title: Text('Home'),
            onTap: () {
              // Handle Home tap
              Navigator.pop(context); // Close the drawer
            },
          ),
          ListTile(
            leading: Icon(Icons.details),
            title: Text('Details'),
            onTap: () {
              // Handle Settings tap
              Navigator.pop(context); // Close the drawer
            },
          ),
          ListTile(
            leading: Icon(Icons.track_changes),
            title: Text('Tracking'),
            onTap: () {
              // Handle Settings tap
              Navigator.pop(context); // Close the drawer
            },
          ),

        ],
      ),
    ),
    body: TabBarView(
      controller: _tabController, // ✅ must match the same controller
      children:  [
        Center(child: Text('Chat Screen')),  // Example content
        Center(child: Text('Group Screen')), // Example content
      ],
    ),
  );
}

@override
void dispose() {
  _tabController.dispose();
  super.dispose();
}
}