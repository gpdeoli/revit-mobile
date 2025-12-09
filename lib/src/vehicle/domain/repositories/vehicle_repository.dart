import 'dart:io';

import 'package:revit_mobile/src/shared/domain/image_mimetypes.dart';
import 'package:revit_mobile/src/vehicle/domain/errors/add_vehicle_photo_error.dart';
import 'package:revit_mobile/src/vehicle/domain/errors/create_vehicle_error.dart';
import 'package:revit_mobile/src/vehicle/domain/errors/delete_vehicle_error.dart';
import 'package:revit_mobile/src/vehicle/domain/errors/get_vehicle_details_error.dart';
import 'package:revit_mobile/src/vehicle/domain/errors/get_vehicles_error.dart';
import 'package:revit_mobile/src/vehicle/domain/inputs/create_vehicle_data.dart';
import 'package:revit_mobile/src/vehicle/domain/inputs/vehicle_filters.dart';
import 'package:revit_mobile/src/vehicle/domain/responses/get_vehicles_response.dart';
import 'package:revit_mobile/src/vehicle/domain/vehicle_details.dart';
import 'package:revit_mobile/src/utils/result.dart';

abstract class IVehicleRepository {
  Future<Result<GetVehiclesResponse, GetVehiclesError>> fetchVehicles(
    VehicleFilters filters,
  );
  Future<Result<void, CreateVehicleError>> createVehicle(
    CreateVehicleData data,
  );
  Future<Result<VehicleDetails, GetVehicleDetailsError>> fetchVehicleDetails(
    int vehicleId,
  );
  Future<Result<void, DeleteVehicleError>> deleteVehicle(int vehicleId);
  Future<Result<void, AddVehiclePhotoError>> addVehiclePhoto(
    int vehicleId,
    File photoFile,
    ImageMimetypes contentType,
  );
}
