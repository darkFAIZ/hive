import 'package:flutter/material.dart';
import 'package:hive/map_feature/models/map_models.dart';
import 'package:latlong2/latlong.dart';

class MapState {
  // Simulating initial data around the Jabodetabek area
  final ValueNotifier<List<Kos>> kosList = ValueNotifier([
    Kos(id: '1', name: 'Kos Mawar', location: const LatLng(-6.282, 106.702)),
    Kos(id: '2', name: 'Kos Melati', location: const LatLng(-6.275, 106.710)),
  ]);

  final ValueNotifier<List<ThreatArea>> threatAreas = ValueNotifier([
    ThreatArea(
      id: 'a1',
      points: [
        const LatLng(-6.285, 106.695),
        const LatLng(-6.285, 106.705),
        const LatLng(-6.275, 106.705),
        const LatLng(-6.275, 106.695),
      ],
      threatLevel: 0.7, // Leaning towards red
    ),
  ]);

  final ValueNotifier<List<SafePath>> safePaths = ValueNotifier([
    SafePath(
      id: 'p1',
      points: [const LatLng(-6.280, 106.700), const LatLng(-6.278, 106.705)],
      properties: ['lighted', 'crowded'],
    ),
  ]);

  final ValueNotifier<String> searchQuery = ValueNotifier('');
  final ValueNotifier<bool> isAdmin = ValueNotifier(false);
  final ValueNotifier<bool> showThreatAreas = ValueNotifier(false);
  final ValueNotifier<bool> showSafePaths = ValueNotifier(false);

  // Helper method to filter Kos based on search
  List<Kos> get filteredKos {
    if (searchQuery.value.isEmpty) return kosList.value;
    return kosList.value
        .where(
          (k) => k.name.toLowerCase().contains(searchQuery.value.toLowerCase()),
        )
        .toList();
  }
}
