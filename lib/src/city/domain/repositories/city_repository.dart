import 'package:revit_mobile/src/city/domain/city.dart';
import 'package:revit_mobile/src/city/domain/errors/get_cities_error.dart';
import 'package:revit_mobile/src/city/domain/input/get_cities_filters.dart';
import 'package:revit_mobile/src/city/domain/input/get_nearby_cities_filters.dart';
import 'package:revit_mobile/src/utils/result.dart';

abstract class ICityRepository {
  Future<Result<List<City>, GetCitiesError>> fetchCities(
    GetCitiesFilters filters,
  );
  Future<Result<List<City>, GetCitiesError>> fetchNearbyCities(
    GetNearbyCitiesFilters filters,
  );
}
