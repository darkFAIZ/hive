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
    // Crowded path — bends along a main road
    SafePath(
      id: 'p1',
      points: [
        LatLng(-6.282891021568776, 106.69977770916172),
        LatLng(-6.282814183364141, 106.69961482174281),
        LatLng(-6.28269206547986, 106.69942018508125),
        LatLng(-6.282476643973672, 106.69912201828053),
        LatLng(-6.282281804063259, 106.69883213389095),
        LatLng(-6.281993379623726, 106.69853336103479),
        LatLng(-6.281770233155922, 106.6983799091569),
        LatLng(-6.281614877972361, 106.69830886662155),
        LatLng(-6.2814905937921335, 106.69822645728054),
      ],
      properties: ['crowded'],
    ),

    // Not-lighted path — cuts through a back alley
    SafePath(
      id: 'p2',
      points: [
        LatLng(-6.282679545451184, 106.69999836963142),
        LatLng(-6.282487870529447, 106.70012345051497),
        LatLng(-6.2822599326928055, 106.70027980161939),
        LatLng(-6.282083798841557, 106.70041009420639),
        LatLng(-6.281804056720014, 106.70057165701431),
        LatLng(-6.281653824777878, 106.70062898575259),
        LatLng(-6.281446608234808, 106.70066025597347),
        LatLng(-6.281342999932339, 106.70066546767694),
        LatLng(-6.281234211192544, 106.70066025597347),
        LatLng(-6.2812083091082975, 106.7006498325665),
        LatLng(-6.28119276784232, 106.70067067938099),
        LatLng(-6.280705808403942, 106.70062377404967),
      ],
      properties: ['not_lighted'],
    ),

    // Dirty path — winds past the threat area edge
    SafePath(
      id: 'p3',
      points: [
        LatLng(-6.2831251525943435, 106.69986718034248),
        LatLng(-6.2833172265800465, 106.69987570540457),
        LatLng(-6.283472580487213, 106.69988991384137),
        LatLng(-6.283627934347993, 106.69990128059081),
        LatLng(-6.283746568174092, 106.69994390590125),
        LatLng(-6.283817183533928, 106.69999505627378),
        LatLng(-6.283893448111787, 106.7001968160765),
        LatLng(-6.283978186518511, 106.7004525679391),
        LatLng(-6.284116592553158, 106.70081914560882),
        LatLng(-6.284223927819983, 106.70105216397252),
      ],
      properties: ['dirty'],
    ),
  ]);

  final ValueNotifier<String> searchQuery = ValueNotifier('');
  final ValueNotifier<bool> isAdmin = ValueNotifier(false);
  final ValueNotifier<bool> showThreatAreas = ValueNotifier(false);
  final ValueNotifier<bool> showSafePaths = ValueNotifier(false);
  final ValueNotifier<bool> showNotLightedPaths = ValueNotifier(true);
  final ValueNotifier<bool> showCrowdedPaths = ValueNotifier(true);
  final ValueNotifier<bool> showDirtyPaths = ValueNotifier(true);
  final ValueNotifier<bool> showReport = ValueNotifier(false);

  List<SafePath> filteredPaths(List<SafePath> all) {
    if (!showSafePaths.value) return [];
    return all.where((p) {
      switch (p.primaryTag) {
        case PathTag.notLighted:
          return showNotLightedPaths.value;
        case PathTag.crowded:
          return showCrowdedPaths.value;
        case PathTag.dirty:
          return showDirtyPaths.value;
      }
    }).toList();
  }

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
