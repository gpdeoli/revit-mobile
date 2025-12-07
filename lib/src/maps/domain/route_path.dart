import 'package:revit_mobile/src/maps/domain/coordinates.dart';
import 'package:revit_mobile/src/maps/domain/place.dart';

class RoutePath {
  final Place origin;
  final Place destination;
  final List<Coordinates> geometry;
  final double distance;
  final double duration;
  final String? summary;

  const RoutePath({
    required this.origin,
    required this.destination,
    required this.geometry,
    required this.distance,
    required this.duration,
    this.summary,
  });

  RoutePath.fromJson(Map<String, dynamic> json)
    : origin = Place.fromJson(json['origin']),
      destination = Place.fromJson(json['destination']),
      geometry = (json['geometry'] as List)
          .map((coord) => Coordinates.fromJson(coord))
          .toList(),
      distance = json['distance'],
      duration = json['duration'],
      summary = json['summary'];
}
