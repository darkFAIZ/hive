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
      body: Stack(
        children: [
          InteractiveMapWidget(mapState: _mapState),
          SearchBarWidget(mapState: _mapState),
        ],
      ),
      floatingActionButton: ValueListenableBuilder<bool>(
        valueListenable: _mapState.isAdmin,
        builder: (context, isAdmin, child) {
          return FloatingActionButton.extended(
            onPressed: () {
              _mapState.isAdmin.value = !isAdmin;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(isAdmin ? 'Exited Admin Mode' : 'Entered Admin Mode. Tap map to add Kos.')),
              );
            },
            backgroundColor: isAdmin ? Colors.red : Colors.blue,
            icon: Icon(isAdmin ? Icons.admin_panel_settings : Icons.person),
            label: Text(isAdmin ? 'Admin Mode' : 'User Mode'),
          );
        },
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