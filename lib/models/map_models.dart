import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';

enum FacilityType { hospital, police }

enum PathTag { notLighted, crowded, dirty }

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

  ThreatArea({
    required this.id,
    required this.points,
    required this.threatLevel,
  });

  Color get areaColor =>
      Color.lerp(Colors.green, Colors.red, threatLevel)!.withValues(alpha: 0.4);
  Color get borderColor => Color.lerp(Colors.green, Colors.red, threatLevel)!;

  List<LatLng> get smoothedPoints => _chaikinSmooth(points, iterations: 3);

  List<LatLng> _chaikinSmooth(List<LatLng> pts, {int iterations = 2}) {
    List<LatLng> current = pts;
    for (int i = 0; i < iterations; i++) {
      final List<LatLng> next = [];
      final n = current.length;
      for (int j = 0; j < n; j++) {
        final p0 = current[j];
        final p1 = current[(j + 1) % n];
        next.add(
          LatLng(
            0.75 * p0.latitude + 0.25 * p1.latitude,
            0.75 * p0.longitude + 0.25 * p1.longitude,
          ),
        );
        next.add(
          LatLng(
            0.25 * p0.latitude + 0.75 * p1.latitude,
            0.25 * p0.longitude + 0.75 * p1.longitude,
          ),
        );
      }
      current = next;
    }
    return current;
  }
}

class SafePath {
  final String id;
  final List<LatLng> points;
  final List<String> properties; // e.g., 'lighted', 'crowded'

  SafePath({required this.id, required this.points, required this.properties});

  PathTag get primaryTag {
    final p = properties.map((e) => e.toLowerCase()).toList();
    if (p.contains('dirty') || p.contains('danger')) return PathTag.dirty;
    if (p.contains('crowded')) return PathTag.crowded;
    return PathTag.notLighted; // covers 'not_lighted' and any unflagged path
  }
}

class Facility {
  final String name;
  final LatLng location;
  final FacilityType type;

  Facility({required this.name, required this.location, required this.type});
}
