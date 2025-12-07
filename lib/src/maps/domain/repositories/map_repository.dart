import 'package:revit_mobile/src/maps/domain/errors/no_route_found.dart';
import 'package:revit_mobile/src/maps/domain/place.dart';
import 'package:revit_mobile/src/maps/domain/route_path.dart';
import 'package:revit_mobile/src/utils/result.dart';

abstract class MapRepository {
  Future<Result<List<Place>, void>> searchPlaces(String query);
  Future<Result<RoutePath, NoRouteFound?>> getRoute(Place from, Place to);
}
