import 'package:dio/dio.dart';
import 'package:revit_mobile/src/maps/domain/coordinates.dart';
import 'package:revit_mobile/src/maps/domain/errors/no_route_found.dart';
import 'package:revit_mobile/src/maps/domain/place.dart';
import 'package:revit_mobile/src/maps/domain/route_path.dart';

class DirectionsService {
  final Dio dio;
  final String accessToken;

  DirectionsService({required this.dio, required this.accessToken});

  Future<RoutePath> getRoute({
    required Place origin,
    required Place destination,
  }) async {
    final url =
        "/directions/v5/mapbox/driving/"
        "${origin.longitude},${origin.latitude};"
        "${destination.longitude},${destination.latitude}";

    final response = await dio.get(
      url,
      queryParameters: {
        "alternatives": false,
        "geometries": "geojson",
        "steps": false,
        "access_token": accessToken,
      },
    );

    final routes = response.data["routes"] as List;
    if (routes.isEmpty) throw NoRouteFound();

    final route = routes.first;

    final geometry = (route["geometry"]["coordinates"] as List)
        .map((coord) => Coordinates(latitude: coord[1], longitude: coord[0]))
        .toList();

    final distance = (route["distance"] as num).toDouble();
    final duration = (route["duration"] as num).toDouble();
    final summary = route["summary"];

    return RoutePath(
      origin: origin,
      destination: destination,
      geometry: geometry,
      distance: distance,
      duration: duration,
      summary: summary,
    );
  }
}
