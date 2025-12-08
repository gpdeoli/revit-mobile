import 'package:revit_mobile/infrastructure/network/request_exception.dart';
import 'package:revit_mobile/src/vehicle/data/datasources/vehicle_service.dart';
import 'package:revit_mobile/src/vehicle/domain/errors/get_vehicles_error.dart';
import 'package:revit_mobile/src/vehicle/domain/inputs/vehicle_filters.dart';
import 'package:revit_mobile/src/vehicle/domain/repositories/vehicle_repository.dart';
import 'package:revit_mobile/src/vehicle/domain/responses/get_vehicles_response.dart';
import 'package:revit_mobile/src/utils/result.dart';

class RemoteVehicleRepository extends IVehicleRepository {
  RemoteVehicleRepository(this._vehicleService);

  final VehicleService _vehicleService;

  @override
  Future<Result<GetVehiclesResponse, GetVehiclesError>> fetchVehicles(
    VehicleFilters filters,
  ) async {
    try {
      final response = await _vehicleService.fetchVehicles(filters);
      return Result.success(response);
    } on RequestException catch (_) {
      return Result.failure(GetVehiclesError.serverError);
    } catch (_) {
      return Result.failure(GetVehiclesError.unknown);
    }
  }
}
