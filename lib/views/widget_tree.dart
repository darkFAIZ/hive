import 'package:flutter/material.dart';
import 'package:hive/data/notifiers.dart';
import 'package:hive/views/pages/history_page.dart';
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
            DrawerHeader(child: Text('HEADER')),
            ListTile(title: Text('Content 1')),
            ListTile(title: Text('Content 2')),
            ElevatedButton(
              onPressed: () {
                debugPrint('Drawer Button Pressed');
              },
              child: Text('Drawer Button'),
            ),
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 255, 212, 144),
        title: ValueListenableBuilder(valueListenable: selectedPageNotifier, builder: (context, value, child) {
          if (value == 2) {
            return Text('History');
          } else {
            return Text('Maps');
          }
        },),
        centerTitle: true,
        actions: [CircleAvatar(backgroundColor: Colors.amber)],
        actionsPadding: EdgeInsets.only(right: 20),
      ),
      body: 
      ValueListenableBuilder(
        valueListenable: selectedPageNotifier,
        builder: (context, value, child) {
          return pages.elementAt(value);
        },
      ),
      bottomNavigationBar: NavBarWidget(),
    );
  }
}
