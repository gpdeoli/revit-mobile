import 'package:revit_mobile/src/vehicle/domain/errors/get_vehicles_error.dart';
import 'package:revit_mobile/src/vehicle/domain/inputs/vehicle_filters.dart';
import 'package:revit_mobile/src/vehicle/domain/responses/get_vehicles_response.dart';
import 'package:revit_mobile/src/utils/result.dart';

abstract class IVehicleRepository {
  Future<Result<GetVehiclesResponse, GetVehiclesError>> fetchVehicles(
    VehicleFilters filters,
  );
}

