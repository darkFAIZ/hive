import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';

enum FacilityType { hospital, police }

class Kos {
  final String id;
  final String name;
  final LatLng location;

  Kos({required this.id, required this.name, required this.location});
}

class ThreatArea {
  final String id;
  final List<LatLng> points;
  final double threatLevel; // 0.0 (Safe/Green) to 1.0 (Dang

  ThreatArea({required this.id, required this.points, required this.threatLevel});

  Color get areaColor => Color.lerp(Colors.green, Colors.red, threatLevel)!.withValues(alpha: 0.4);
}

class SafePath {
  final String id;
  final List<LatLng> points;
  final List<String> properties; // e.g., 'lighted', 'crowded'

  SafePath({required this.id, required this.points, required this.properties});
}

class Facility {
  final String name;
  final LatLng location;
  final FacilityType type;

  Facility({
    required this.name,
    required this.location,
    required this.type,
  });
}