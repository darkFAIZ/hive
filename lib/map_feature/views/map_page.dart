import 'package:flutter/material.dart';
import 'package:hive/map_feature/state/map_state.dart';
import 'package:hive/map_feature/widgets/interactive_map_widget.dart';
import 'package:hive/map_feature/widgets/search_bar_widget.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  // Instantiate the state once for the lifecycle of this page
  final MapState _mapState = MapState();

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
        title: Text('Maps'),
        centerTitle: true,
        actions: [CircleAvatar(backgroundColor: Colors.amber)],
        actionsPadding: EdgeInsets.only(right: 20),
      ),
      body: Stack(
        children: [
          InteractiveMapWidget(mapState: _mapState),
          SearchBarWidget(mapState: _mapState),
          Positioned(
            bottom: 16,
            left: 16,
            child: ValueListenableBuilder<bool>(
              valueListenable: _mapState.showSafePaths,
              builder: (context, showPaths, child) {
                if (!showPaths) return const SizedBox.shrink();

                return Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.9),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Path Types',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                      SizedBox(height: 4),
                      _LegendItem(color: Colors.black45, text: 'Not Lighted'),
                      _LegendItem(color: Colors.green, text: 'Crowded'),
                      _LegendItem(color: Colors.brown, text: 'Dirty'),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: ValueListenableBuilder<bool>(
        valueListenable: _mapState.isAdmin,
        builder: (context, isAdmin, child) {
          return FloatingActionButton.extended(
            onPressed: () {
              _mapState.isAdmin.value = !isAdmin;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    isAdmin
                        ? 'Exited Admin Mode'
                        : 'Entered Admin Mode. Tap map to add Kos.',
                  ),
                ),
              );
            },
            backgroundColor: isAdmin ? Colors.red : Colors.blue,
            icon: Icon(isAdmin ? Icons.admin_panel_settings : Icons.person),
            label: Text(isAdmin ? 'Admin Mode' : 'User Mode'),
          );
        },
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: Color.fromARGB(255, 255, 212, 144),
        destinations: [
          NavigationDestination(icon: Icon(Icons.map), label: 'Maps'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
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
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({required this.color, required this.text});

  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Text(text, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
