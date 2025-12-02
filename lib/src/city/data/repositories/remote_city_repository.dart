import 'package:revit_mobile/infrastructure/network/request_exception.dart';
import 'package:revit_mobile/src/city/data/datasource/city_service.dart';
import 'package:revit_mobile/src/city/domain/city.dart';
import 'package:revit_mobile/src/city/domain/errors/get_cities_error.dart';
import 'package:revit_mobile/src/city/domain/input/get_cities_filters.dart';
import 'package:revit_mobile/src/city/domain/input/get_nearby_cities_filters.dart';
import 'package:revit_mobile/src/city/domain/repositories/city_repository.dart';
import 'package:revit_mobile/src/utils/result.dart';

class RemoteCityRepository extends ICityRepository {
  final CityService _cityService;

  RemoteCityRepository(this._cityService);

  @override
  Future<Result<List<City>, GetCitiesError>> fetchCities(
    GetCitiesFilters filters,
  ) async {
    try {
      final cities = await _cityService.getCities(filters.toQueryParameters());
      return Result.success(cities);
    } on RequestException catch (_) {
      return Result.failure(GetCitiesError.serverError);
    } catch (e) {
      return Result.failure(GetCitiesError.unknown);
    }
  }

  @override
  Future<Result<List<City>, GetCitiesError>> fetchNearbyCities(
    GetNearbyCitiesFilters filters,
  ) async {
    try {
      final cities = await _cityService.getNearbyCities(
        filters.toQueryParameters(),
      );
      return Result.success(cities);
    } on RequestException catch (_) {
      return Result.failure(GetCitiesError.serverError);
    } catch (e) {
      return Result.failure(GetCitiesError.unknown);
    }
  }
}
