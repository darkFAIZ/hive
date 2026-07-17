import 'package:flutter/material.dart';
import 'package:hive/data/notifiers.dart';
import 'package:hive/state/map_state.dart';
import 'package:hive/views/pages/history_page.dart';
import 'package:hive/views/pages/login_page.dart';
import 'package:hive/views/pages/map_page.dart';
import 'package:hive/views/pages/seek_me_page.dart';
import 'package:hive/views/widgets/nav_bar_widget.dart';

class WidgetTree extends StatefulWidget {
  const WidgetTree({super.key});

  @override
  State<WidgetTree> createState() => _WidgetTreeState();
}

class _WidgetTreeState extends State<WidgetTree> {
  final MapState _mapState = MapState();
  late final List<Widget> pages;

  @override
  void initState() {
    super.initState();
    pages = [
      MapPage(mapState: _mapState),
      SeekMePage(mapState: _mapState),
      HistoryPage(),
    ];
  }

  @override
  void dispose() {
    _mapState.kosList.dispose();
    _mapState.threatAreas.dispose();
    _mapState.safePaths.dispose();
    _mapState.searchQuery.dispose();
    _mapState.isAdmin.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: Column(
          children: [
            DrawerHeader(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [Icon(Icons.settings), Text('Settings')],
              ),
            ),
            ListTile(title: Text('Privacy Policy'), onTap: () {}),
            ListTile(title: Text('About'), onTap: () {}),
            ListTile(title: Text('Help & Support'), onTap: () {}),
            ListTile(title: Text('Favourite'), onTap: () {}),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
              ),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return LoginPage();
                    },
                  ),
                );
              },
              child: Text('Logout'),
            ),
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 255, 212, 144),
        title: ValueListenableBuilder(
          valueListenable: selectedPageNotifier,
          builder: (context, value, child) {
            if (value == 2) {
              return Text('History');
            } else {
              return Text('HIVE');
            }
          },
        ),
        centerTitle: true,
        actions: [
          CircleAvatar(backgroundImage: AssetImage('assets/images/alex.jpeg')),
        ],
        actionsPadding: EdgeInsets.only(right: 20),
      ),
      bottomNavigationBar: NavBarWidget(mapState: _mapState),
      body: ValueListenableBuilder(
        valueListenable: selectedPageNotifier,
        builder: (context, value, child) {
          return pages.elementAt(value);
        },
      ),
    );
  }
}
