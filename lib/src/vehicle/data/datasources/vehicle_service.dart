import 'package:revit_mobile/infrastructure/network/api_client.dart';
import 'package:revit_mobile/src/shared/domain/image_mimetypes.dart';
import 'package:revit_mobile/src/vehicle/data/models/confirm_vehicle_photo.dart';
import 'package:revit_mobile/src/vehicle/data/models/created_vehicle_response.dart';
import 'package:revit_mobile/src/vehicle/data/models/vehicle_photo_upload_data.dart';
import 'package:revit_mobile/src/vehicle/domain/inputs/create_vehicle_data.dart';
import 'package:revit_mobile/src/vehicle/domain/inputs/vehicle_filters.dart';
import 'package:revit_mobile/src/vehicle/domain/responses/get_vehicles_response.dart';
import 'package:revit_mobile/src/vehicle/domain/vehicle_details.dart';

class VehicleService {
  const VehicleService(this._apiClient);

  final ApiClient _apiClient;

  Future<GetVehiclesResponse> fetchVehicles(VehicleFilters filters) async {
    final response = await _apiClient.get(
      '/vehicle',
      fromJson: (json) => GetVehiclesResponse.fromJson(json),
      queryParameters: filters.toQueryParameters(),
    );

    return response.data;
  }

  Future<CreatedVehicleResponse> createVehicle(CreateVehicleData data) async {
    final response = await _apiClient.post(
      '/vehicle',
      body: data.toJson(),
      fromJson: (json) => CreatedVehicleResponse.fromJson(json),
    );

    return response.data;
  }

  Future<void> confirmVehiclePhoto(ConfirmVehiclePhoto data) async {
    await _apiClient.patch(
      '/vehicle/photo/${data.vehicleId}',
      body: data.toJson(),
      fromJson: (_) => null,
    );
  }

  Future<VehicleDetails> fetchVehicleDetails(int vehicleId) async {
    final response = await _apiClient.get(
      '/vehicle/$vehicleId',
      fromJson: (json) => VehicleDetails.fromJson(json),
    );

    return response.data;
  }

  Future<void> deleteVehicle(int vehicleId) async {
    await _apiClient.delete('/vehicle/$vehicleId', fromJson: (_) => null);
  }

  Future<VehiclePhotoUploadData> requestVehiclePhotoUpload(
    int vehicleId,
    ImageMimetypes contentType,
  ) async {
    final response = await _apiClient.post(
      '/vehicle/photo/$vehicleId',
      body: {'photoType': 'feed', 'contentType': contentType.mimeType},
      fromJson: (json) => VehiclePhotoUploadData.fromJson(json),
    );

    return response.data;
  }
}
