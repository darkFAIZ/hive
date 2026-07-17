import 'package:flutter/material.dart';
import 'package:hive/models/map_models.dart';
import 'package:latlong2/latlong.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class MapState {
  // Simulating initial data around the Jabodetabek area
  final ValueNotifier<List<Kos>> kosList = ValueNotifier([
    Kos(id: '1', name: 'Kos Mawar', location: const LatLng(-6.282, 106.702)),
    Kos(id: '2', name: 'Kos Melati', location: const LatLng(-6.275, 106.710)),
  ]);

  final ValueNotifier<List<Facility>> facilities = ValueNotifier([]);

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
  final ValueNotifier<bool> showReport = ValueNotifier(false);

  MapState() {
    // Call the fetch method as soon as the state is initialized
    _fetchPublicFacilities();
  }

  // Helper method to filter Kos based on search
  List<Kos> get filteredKos {
    if (searchQuery.value.isEmpty) return kosList.value;
    return kosList.value
        .where(
          (k) => k.name.toLowerCase().contains(searchQuery.value.toLowerCase()),
        )
        .toList();
  }

  Future<void> _fetchPublicFacilities() async {
    // 1. 'nwr' means Node, Way, or Relation (points, lines, or polygons)
    // 2. 'out center' tells the API to calculate the exact middle coordinate of large buildings
    const String query = '''
      [out:json];
      (
        nwr["amenity"="hospital"](around:5000,-6.28,106.7);
        nwr["amenity"="police"](around:5000,-6.28,106.7);
      );
      out center;
    ''';

    final url = Uri.parse('https://overpass-api.de/api/interpreter');

    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          // Overpass strictly blocks generic traffic. You MUST provide a custom User-Agent.
          'User-Agent': 'HiveApp/1.0 (student.uniji.ac.id)',
        },
        // Explicitly encode the query into the format the server demands
        body: 'data=${Uri.encodeQueryComponent(query)}',
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<Facility> fetchedFacilities = [];

        for (var element in data['elements']) {
          // If it's a node, lat/lon are direct. If it's a way/building, they are inside 'center'
          final double? lat = element['lat'] ?? element['center']?['lat'];
          final double? lon = element['lon'] ?? element['center']?['lon'];

          if (lat != null && lon != null) {
            final tags = element['tags'] ?? {};
            final isHospital = tags['amenity'] == 'hospital';

            fetchedFacilities.add(
              Facility(
                name:
                    tags['name'] ??
                    (isHospital ? 'Hospital' : 'Police Station'),
                location: LatLng(lat, lon),
                type: isHospital ? FacilityType.hospital : FacilityType.police,
              ),
            );
          }
        }

        // Debug print to prove data is arriving
        debugPrint(
          'Fetched ${fetchedFacilities.length} facilities from Overpass API',
        );

        // Update state to trigger UI rebuild
        facilities.value = fetchedFacilities;
      } else {
        debugPrint('API Error: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint("Failed to fetch facilities: $e");
    }
  }
}
