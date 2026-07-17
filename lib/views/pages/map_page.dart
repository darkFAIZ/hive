import 'package:flutter/material.dart';
import 'package:hive/state/map_state.dart';
import 'package:hive/views/pages/report_page.dart';
import 'package:hive/views/widgets/interactive_map_widget.dart';
import 'package:hive/views/widgets/search_bar_widget.dart';

class MapPage extends StatefulWidget {
  final MapState mapState;
  const MapPage({super.key, required this.mapState});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  // Instantiate the state once for the lifecycle of this page
  MapState get _mapState => widget.mapState;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        InteractiveMapWidget(mapState: _mapState),
        SearchBarWidget(mapState: _mapState),
        Positioned(
          bottom: 16,
          left: 16,
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.92),
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Path Filters',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                ),
                const SizedBox(height: 6),
                _FilterChip(
                  label: 'Not Lighted',
                  color: Colors.indigo.shade700,
                  notifier: _mapState.showNotLightedPaths,
                ),
                _FilterChip(
                  label: 'Crowded',
                  color: Colors.green.shade600,
                  notifier: _mapState.showCrowdedPaths,
                ),
                _FilterChip(
                  label: 'Dirty',
                  color: Colors.brown.shade600,
                  notifier: _mapState.showDirtyPaths,
                ),
              ],
            ),
          ),
        ),
        Positioned(
          bottom: 16,
          right: 16,
          child: ValueListenableBuilder(
            valueListenable: _mapState.isAdmin,
            builder: (context, value, child) {
              return FloatingActionButton(
                backgroundColor: Colors.transparent,
                elevation: 0,
                child: Image.asset(
                  'assets/images/report.png',
                  width: 60,
                  height: 60,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return ReportPage();
                      },
                    ),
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
}

class _FilterChip extends StatelessWidget {
  final String label;
  final Color color;
  final ValueNotifier<bool> notifier;
  const _FilterChip({
    required this.label,
    required this.color,
    required this.notifier,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: notifier,
      builder: (context, active, _) => GestureDetector(
        onTap: () => notifier.value = !active,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(vertical: 2),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: active ? color.withValues(alpha: 0.15) : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: active ? color : Colors.grey.shade300,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: active ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
