import 'package:flutter/material.dart';
import 'package:hive/map_feature/views/map_page.dart';

class WidgetTree extends StatelessWidget {
  const WidgetTree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Map'),
        centerTitle: true,
        actions: [CircleAvatar(minRadius: 20)],
        actionsPadding: EdgeInsets.only(right: 10.0),
      ),
      drawer: Drawer(child: ListTile()),
      body: MapPage(),
      bottomNavigationBar: NavigationBar(
        destinations: [
          NavigationDestination(icon: Icon(Icons.map), label: 'Map'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
