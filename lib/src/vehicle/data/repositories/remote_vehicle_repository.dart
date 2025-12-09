import 'dart:io';

import 'package:revit_mobile/infrastructure/network/request_exception.dart';
import 'package:revit_mobile/src/shared/datasource/s3_service.dart';
import 'package:revit_mobile/src/shared/domain/image_mimetypes.dart';
import 'package:revit_mobile/src/vehicle/data/datasources/vehicle_service.dart';
import 'package:revit_mobile/src/vehicle/domain/errors/add_vehicle_photo_error.dart';
import 'package:revit_mobile/src/vehicle/domain/errors/create_vehicle_error.dart';
import 'package:revit_mobile/src/vehicle/domain/errors/delete_vehicle_error.dart';
import 'package:revit_mobile/src/vehicle/domain/errors/get_vehicle_details_error.dart';
import 'package:revit_mobile/src/vehicle/domain/errors/get_vehicles_error.dart';
import 'package:revit_mobile/src/vehicle/domain/inputs/create_vehicle_data.dart';
import 'package:revit_mobile/src/vehicle/domain/inputs/vehicle_filters.dart';
import 'package:revit_mobile/src/vehicle/domain/repositories/vehicle_repository.dart';
import 'package:revit_mobile/src/vehicle/domain/responses/get_vehicles_response.dart';
import 'package:revit_mobile/src/vehicle/domain/vehicle_details.dart';
import 'package:revit_mobile/src/utils/result.dart';

class RemoteVehicleRepository extends IVehicleRepository {
  RemoteVehicleRepository(this._vehicleService, this._s3Service);

  final VehicleService _vehicleService;
  final S3Service _s3Service;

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

  @override
  Future<Result<void, CreateVehicleError>> createVehicle(
    CreateVehicleData data,
  ) async {
    try {
      final response = await _vehicleService.createVehicle(data);

      final presignedUrl = response.presignedVehiclePhotoUrl;
      final mainPhotoFile = data.mainPhotoImage;
      final mimeType = data.mainPhotoContentType?.mimeType;

      if (presignedUrl != null && mainPhotoFile != null && mimeType != null) {
        final uploadSuccess = await _s3Service.uploadPresignedUrl(
          url: presignedUrl,
          file: mainPhotoFile,
          mimeType: mimeType,
        );

        if (!uploadSuccess) {
          return Result.failure(CreateVehicleError.imagesNotUploaded);
        }

        final confirmData = response.toConfirmVehiclePhoto();
        if (confirmData != null) {
          try {
            await _vehicleService.confirmVehiclePhoto(confirmData);
          } catch (_) {
            return Result.failure(CreateVehicleError.imagesNotUploaded);
          }
        }
      }

      return Result.success(null);
    } on RequestException catch (_) {
      return Result.failure(CreateVehicleError.serverError);
    } catch (_) {
      return Result.failure(CreateVehicleError.unknown);
    }
  }

  @override
  Future<Result<VehicleDetails, GetVehicleDetailsError>> fetchVehicleDetails(
    int vehicleId,
  ) async {
    try {
      final details = await _vehicleService.fetchVehicleDetails(vehicleId);
      return Result.success(details);
    } on RequestException catch (e) {
      if (e.statusCode == 404) {
        return Result.failure(GetVehicleDetailsError.notFound);
      }
      return Result.failure(GetVehicleDetailsError.serverError);
    } catch (_) {
      return Result.failure(GetVehicleDetailsError.unknown);
    }
  }

  @override
  Future<Result<void, DeleteVehicleError>> deleteVehicle(int vehicleId) async {
    try {
      await _vehicleService.deleteVehicle(vehicleId);
      return Result.success(null);
    } on RequestException catch (e) {
      if (e.statusCode == 404) {
        return Result.failure(DeleteVehicleError.notFound);
      }
      return Result.failure(DeleteVehicleError.serverError);
    } catch (_) {
      return Result.failure(DeleteVehicleError.unknown);
    }
  }

  @override
  Future<Result<void, AddVehiclePhotoError>> addVehiclePhoto(
    int vehicleId,
    File photoFile,
    ImageMimetypes contentType,
  ) async {
    try {
      final uploadData = await _vehicleService.requestVehiclePhotoUpload(
        vehicleId,
        contentType,
      );

      final presignedUrl = uploadData.presignedVehiclePhotoUrl;
      final mimeType = contentType.mimeType;

      if (presignedUrl == null) {
        return Result.failure(AddVehiclePhotoError.imagesNotUploaded);
      }

      final uploadSuccess = await _s3Service.uploadPresignedUrl(
        url: presignedUrl,
        file: photoFile,
        mimeType: mimeType,
      );

      if (!uploadSuccess) {
        return Result.failure(AddVehiclePhotoError.imagesNotUploaded);
      }

      final confirmData = uploadData.toConfirmVehiclePhoto(photoType: 'feed');
      if (confirmData != null) {
        try {
          await _vehicleService.confirmVehiclePhoto(confirmData);
        } catch (_) {
          return Result.failure(AddVehiclePhotoError.imagesNotUploaded);
        }
      }

      return Result.success(null);
    } on RequestException catch (_) {
      return Result.failure(AddVehiclePhotoError.serverError);
    } catch (_) {
      return Result.failure(AddVehiclePhotoError.unknown);
    }
  }
}
