import 'package:flutter/material.dart';
import 'package:hive/data/notifiers.dart';
import 'package:hive/views/pages/ai_page.dart';

class NavBarWidget extends StatefulWidget {
  const NavBarWidget({super.key});

  @override
  State<NavBarWidget> createState() => _NavBarWidgetState();
}

class _NavBarWidgetState extends State<NavBarWidget> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: selectedPageNotifier,
      builder: (context, value, child) {
        return NavigationBar(
          backgroundColor: Color.fromARGB(255, 255, 212, 144),
          destinations: [
            NavigationDestination(icon: Icon(Icons.map), label: 'Maps'),
            NavigationDestination(icon: Icon(Icons.person), label: 'SeekMe'),
            NavigationDestination(icon: Icon(Icons.person), label: 'History'),
            NavigationDestination(icon: Icon(Icons.settings), label: 'BitBee'),
          ],
          onDestinationSelected: (value) {
            if (value == 3) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return AiPage();
                  },
                ),
              );
            } else {
                selectedPageNotifier.value = value;
            }
          },
          selectedIndex: value,
        );
      },
    );
  }
}
