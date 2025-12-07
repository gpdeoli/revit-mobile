import 'package:revit_mobile/src/maps/data/datasources/directions_service.dart';
import 'package:revit_mobile/src/maps/data/datasources/geocoding_service.dart';
import 'package:revit_mobile/src/maps/domain/errors/no_route_found.dart';
import 'package:revit_mobile/src/maps/domain/place.dart';
import 'package:revit_mobile/src/maps/domain/repositories/map_repository.dart';
import 'package:revit_mobile/src/maps/domain/route_path.dart';
import 'package:revit_mobile/src/utils/result.dart';

class RemoteMapRepository implements MapRepository {
  final GeocodingService _geocodingService;
  final DirectionsService _directionsService;

  RemoteMapRepository(this._geocodingService, this._directionsService);

  @override
  Future<Result<List<Place>, void>> searchPlaces(String query) async {
    try {
      final places = await _geocodingService.searchPlaces(query);
      return Result.success(places);
    } catch (e) {
      return Result.failure(null);
    }
  }

  @override
  Future<Result<RoutePath, NoRouteFound?>> getRoute(
    Place from,
    Place to,
  ) async {
    try {
      final routePath = await _directionsService.getRoute(
        origin: from,
        destination: to,
      );
      return Result.success(routePath);
    } on NoRouteFound catch (err) {
      return Result.failure(err);
    } catch (_) {
      return Result.failure(null);
    }
  }
}
