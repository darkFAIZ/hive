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
            NavigationDestination(icon: Icon(Icons.home), label: 'Maps'),
            NavigationDestination(icon: ImageIcon(AssetImage('assets/images/SeekMe.png')), label: 'SeekMe'),
            NavigationDestination(icon: ImageIcon(AssetImage('assets/images/History.png')), label: 'History'),
            NavigationDestination(icon: ImageIcon(AssetImage('assets/images/BitBee.png')), label: 'BitBee'),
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
