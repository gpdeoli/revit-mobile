import 'package:revit_mobile/src/vehicle/domain/errors/create_vehicle_error.dart';
import 'package:revit_mobile/src/vehicle/domain/errors/get_vehicles_error.dart';
import 'package:revit_mobile/src/vehicle/domain/inputs/create_vehicle_data.dart';
import 'package:revit_mobile/src/vehicle/domain/inputs/vehicle_filters.dart';
import 'package:revit_mobile/src/vehicle/domain/responses/get_vehicles_response.dart';
import 'package:revit_mobile/src/utils/result.dart';

abstract class IVehicleRepository {
  Future<Result<GetVehiclesResponse, GetVehiclesError>> fetchVehicles(
    VehicleFilters filters,
  );
  Future<Result<void, CreateVehicleError>> createVehicle(
    CreateVehicleData data,
  );
}

