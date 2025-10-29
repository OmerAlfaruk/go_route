import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BaseScreen extends StatefulWidget {
  final StatefulNavigationShell navigationShell;

  const BaseScreen({super.key, required this.navigationShell});

  @override
  State<BaseScreen> createState() => _BaseScreenState();
}

class _BaseScreenState extends State<BaseScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.navigationShell,

      bottomNavigationBar: BottomNavigationBar(
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(
              Icons.home,
              color:
                  widget.navigationShell.currentIndex == 0
                      ? Colors.greenAccent
                      : Colors.black,
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.shop,
              color:
                  widget.navigationShell.currentIndex == 1
                      ? Colors.greenAccent
                      : Colors.black,
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.production_quantity_limits,
              color:
                  widget.navigationShell.currentIndex == 2
                      ? Colors.greenAccent
                      : Colors.black,
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.settings,
              color:
                  widget.navigationShell.currentIndex == 3
                      ? Colors.greenAccent
                      : Colors.black,
            ),
            label: '',
          ),
        ],
        currentIndex: widget.navigationShell.currentIndex,

        selectedItemColor: Colors.greenAccent,

        onTap: _onItemTapped,
      ),
    );
  }

  void _onItemTapped(int index) {
    widget.navigationShell.goBranch(
      index,
      initialLocation: index == widget.navigationShell.currentIndex,
    );
  }
}
