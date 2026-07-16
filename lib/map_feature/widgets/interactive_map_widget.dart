import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../state/map_state.dart';
import '../models/map_models.dart';

class InteractiveMapWidget extends StatelessWidget {
  final MapState mapState;

  const InteractiveMapWidget({super.key, required this.mapState});

  // Helper method to show a dialog and get the Kos name
  void _showAddKosDialog(BuildContext context, LatLng point) {
    final TextEditingController nameController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add New Kos'),
          content: TextField(
            controller: nameController,
            autofocus: true,
            decoration: const InputDecoration(
              hintText: 'Enter Kos name',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.trim().isNotEmpty) {
                  // 1. Create the new Kos object
                  final newKos = Kos(
                    id: DateTime.now().millisecondsSinceEpoch
                        .toString(), // Simple unique ID
                    name: nameController.text.trim(),
                    location: point,
                  );

                  // 2. Update the ValueNotifier with a NEW list to trigger a rebuild
                  mapState.kosList.value = [...mapState.kosList.value, newKos];

                  Navigator.pop(context);
                }
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  Color _getPathColor(List<String> properties) {
    // Convert everything to lowercase for safe checking
    final props = properties.map((e) => e.toLowerCase()).toList();

    if (props.contains('dirty') || props.contains('danger')) {
      return Colors.brown.withValues(alpha: 0.8);
    }
    if (props.contains('lighted')) {
      return Colors.amber.withValues(alpha: 0.9);
    }
    if (props.contains('crowded')) {
      return Colors.green.withValues(alpha: 0.8);
    }

    // Default fallback color
    return Colors.blueAccent.withValues(alpha: 0.8);
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: mapState.kosList,
      builder: (context, kosData, child) {
        return FlutterMap(
          options: MapOptions(
            initialCenter: const LatLng(-6.28, 106.7),
            initialZoom: 14.0,
            onTap: (tapPosition, point) {
              // Trigger the dialog when tapped in Admin mode
              if (mapState.isAdmin.value) {
                _showAddKosDialog(context, point);
              }
            },
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.example.hive',
            ),
            ValueListenableBuilder<List<ThreatArea>>(
              valueListenable: mapState.threatAreas,
              builder: (context, areas, child) {
                return PolygonLayer(
                  polygons: areas
                      .map(
                        (area) => Polygon(
                          points: area.points,
                          color: area.areaColor,
                          borderColor: area.areaColor.withValues(alpha: 1.0),
                          borderStrokeWidth: 2,
                        ),
                      )
                      .toList(),
                );
              },
            ),
            ValueListenableBuilder<bool>(
              valueListenable: mapState.showSafePaths,
              builder: (context, showPaths, child) {
                if (!showPaths) return const SizedBox.shrink();

                return ValueListenableBuilder<List<SafePath>>(
                  valueListenable: mapState.safePaths,
                  builder: (context, paths, child) {
                    return PolylineLayer(
                      polylines: paths
                          .map(
                            (path) => Polyline(
                              points: path.points,
                              color: _getPathColor(
                                path.properties,
                              ), // Dynamic color applied here
                              strokeWidth: 4.0,
                            ),
                          )
                          .toList(),
                    );
                  },
                );
              },
            ),
            // 1. Minimalist Base Map (CartoDB Positron)
            TileLayer(
              urlTemplate:
                  'https://{s}.basemaps.cartocdn.com/light_all/{z}/{x}/{y}.png',
              subdomains: const ['a', 'b', 'c', 'd'], // Carto uses subdomains
              userAgentPackageName: 'com.example.hive',
            ),

            // 2. Conditionally Rendered Threat Areas
            ValueListenableBuilder<bool>(
              valueListenable: mapState.showThreatAreas,
              builder: (context, showAreas, child) {
                if (!showAreas) {
                  return const SizedBox.shrink(); // Hide layer if false
                }

                return ValueListenableBuilder<List<ThreatArea>>(
                  valueListenable: mapState.threatAreas,
                  builder: (context, areas, child) {
                    return PolygonLayer(
                      polygons: areas
                          .map(
                            (area) => Polygon(
                              points: area.points,
                              color: area.areaColor,
                              borderColor: area.areaColor.withValues(alpha: 1.0),
                              borderStrokeWidth:
                                  1, // Reduced stroke width for cleaner look
                            ),
                          )
                          .toList(),
                    );
                  },
                );
              },
            ),

            // 3. Conditionally Rendered Safe Paths
            ValueListenableBuilder<bool>(
              valueListenable: mapState.showSafePaths,
              builder: (context, showPaths, child) {
                if (!showPaths) return const SizedBox.shrink();

                return ValueListenableBuilder<List<SafePath>>(
                  valueListenable: mapState.safePaths,
                  builder: (context, paths, child) {
                    return PolylineLayer(
                      polylines: paths
                          .map(
                            (path) => Polyline(
                              points: path.points,
                              color: Colors.blueAccent.withValues(
                                alpha: 0.8,
                              ), // Softer color
                              strokeWidth: 3.0, // Slightly thinner line
                            ),
                          )
                          .toList(),
                    );
                  },
                );
              },
            ),
            // The markers will now automatically update when kosList changes
            MarkerLayer(
              markers: mapState.filteredKos
                  .map(
                    (kos) => Marker(
                      point: kos.location,
                      width: 40,
                      height: 40,
                      child: const Icon(
                        Icons.home,
                        color: Colors.blue,
                        size: 30,
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        );
      },
    );
  }
}
