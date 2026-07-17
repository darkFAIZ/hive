import 'package:flutter/material.dart';
import 'package:hive/data/notifiers.dart';
import 'package:hive/views/pages/history_page.dart';
import 'package:hive/views/pages/login_page.dart';
import 'package:hive/views/pages/map_page.dart';
import 'package:hive/views/pages/seek_me_page.dart';
import 'package:hive/views/widgets/nav_bar_widget.dart';

List<Widget> pages = [MapPage(), SeekMePage(), HistoryPage()];

class WidgetTree extends StatelessWidget {
  const WidgetTree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: Column(
          children: [
            DrawerHeader(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,children: [Icon(Icons.settings), Text('Settings')],
              ),
            ),
            ListTile(title: Text('Privacy Policy')),
            ListTile(title: Text('About')),
            ListTile(title: Text('Help & Support')),
            ListTile(title: Text('Favourite')),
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
              return Text('Maps');
            }
          },
        ),
        centerTitle: true,
        actions: [
          CircleAvatar(backgroundImage: AssetImage('assets/images/alex.jpeg')),
        ],
        actionsPadding: EdgeInsets.only(right: 20),
      ),
      body: ValueListenableBuilder(
        valueListenable: selectedPageNotifier,
        builder: (context, value, child) {
          return pages.elementAt(value);
        },
      ),
      bottomNavigationBar: NavBarWidget(),
    );
  }
}
