import 'package:flutter/material.dart';
import 'package:hive/state/map_state.dart';
import 'package:hive/views/pages/report_page.dart';
import 'package:hive/views/widgets/interactive_map_widget.dart';
import 'package:hive/views/widgets/search_bar_widget.dart';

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
    return Stack(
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
        Positioned(
          bottom: 16,
          right: 16,
          child: ValueListenableBuilder(
            valueListenable: _mapState.isAdmin,
            builder: (context, value, child) {
              return FloatingActionButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) {
                      return ReportPage();
                    }),
                  );
                },
              );
            },
          ),
        ),
        // Positioned(
        //   bottom: 16,
        //   right: 16,
        //   child: ValueListenableBuilder<bool>(
        //     valueListenable: _mapState.isAdmin,
        //     builder: (context, isAdmin, child) {
        //       return FloatingActionButton.extended(
        //         onPressed: () {
        //           _mapState.isAdmin.value = !isAdmin;
        //           ScaffoldMessenger.of(context).showSnackBar(
        //             SnackBar(
        //               content: Text(
        //                 isAdmin
        //                     ? 'Exited Admin Mode'
        //                     : 'Entered Admin Mode. Tap map to add Kos.',
        //               ),
        //             ),
        //           );
        //         },
        //         backgroundColor: isAdmin ? Colors.red : Colors.blue,
        //         icon: Icon(isAdmin ? Icons.admin_panel_settings : Icons.person),
        //         label: Text(isAdmin ? 'Admin Mode' : 'User Mode'),
        //       );
        //     },
        //   ),
        // )
      ],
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
