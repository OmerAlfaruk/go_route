import 'package:flutter/material.dart';

class DetailScreen extends StatefulWidget {
  final String name;
  final int age;
  final Function(String) updateName;
  const DetailScreen({super.key, required this.name, required this.age, required this.updateName});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> with RouteAware{
  late RouteObserver _routeObserver;
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      debugPrint('product details init state');
      _routeObserver = RouteObserver();
      _routeObserver.subscribe(this, ModalRoute.of(context)!);
    });


    super.initState();
  }
  @override
  void dispose() {
    _routeObserver.unsubscribe(this);
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detail Screen'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: Text('Name: ${widget.name}, Age: ${widget.age}')),
          SizedBox(height: 20,),
          ElevatedButton(
            onPressed: () {
// Update the name when button is pressed
              widget.updateName('Updated Name');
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

  @override
  void didPop() {

    super.didPop();
    debugPrint('product details did pop');
  }
}
