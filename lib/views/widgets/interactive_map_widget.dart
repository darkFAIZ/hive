import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../state/map_state.dart';
import '../../models/map_models.dart';

class InteractiveMapWidget extends StatelessWidget {
  final MapState mapState;

  const InteractiveMapWidget({super.key, required this.mapState});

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
                  final newKos = Kos(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    name: nameController.text.trim(),
                    location: point,
                  );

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

  Color _colorForTag(PathTag tag) => switch (tag) {
    PathTag.notLighted => Colors.indigo.shade700,
    PathTag.crowded => Colors.green.shade600,
    PathTag.dirty => Colors.brown.shade600,
  };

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

            // single path layer:
            ValueListenableBuilder<List<SafePath>>(
              valueListenable: mapState.safePaths,
              builder: (context, allPaths, child) => AnimatedBuilder(
                animation: Listenable.merge([
                  mapState.showSafePaths,
                  mapState.showNotLightedPaths,
                  mapState.showCrowdedPaths,
                  mapState.showDirtyPaths,
                ]),
                builder: (context, _) {
                  final visible = mapState.filteredPaths(allPaths);
                  return PolylineLayer(
                    polylines: visible.map((path) {
                      final tag = path.primaryTag;
                      return Polyline(
                        points: path.points,
                        color: _colorForTag(tag),
                        strokeWidth: tag == PathTag.dirty ? 3.0 : 4.5,
                        pattern: tag == PathTag.dirty
                            ? StrokePattern.dashed(segments: const [8, 6])
                            : const StrokePattern.solid(),
                      );
                    }).toList(),
                  );
                },
              ),
            ),

            // single threat layer:
            ValueListenableBuilder<bool>(
              valueListenable: mapState.showThreatAreas,
              builder: (context, showAreas, child) {
                if (!showAreas) return const SizedBox.shrink();
                return ValueListenableBuilder<List<ThreatArea>>(
                  valueListenable: mapState.threatAreas,
                  builder: (context, areas, child) => PolygonLayer(
                    polygons: areas
                        .map(
                          (area) => Polygon(
                            points: area.smoothedPoints,
                            color: area.areaColor,
                            borderColor: area.borderColor,
                            borderStrokeWidth: 2.5,
                          ),
                        )
                        .toList(),
                  ),
                );
              },
            ),

            // Public Facilities (Hospitals & Police)
            ValueListenableBuilder<List<Facility>>(
              valueListenable: mapState.facilities,
              builder: (context, facilityList, child) {
                return MarkerLayer(
                  markers: facilityList.map((facility) {
                    final isHospital = facility.type == FacilityType.hospital;
                    return Marker(
                      point: facility.location,
                      width: 40,
                      height: 40,
                      // Tap logic can be added here later if you want popups
                      child: Icon(
                        isHospital ? Icons.local_hospital : Icons.local_police,
                        color: isHospital ? Colors.red : Colors.blueGrey[800],
                        size: 28,
                      ),
                    );
                  }).toList(),
                );
              },
            ),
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
