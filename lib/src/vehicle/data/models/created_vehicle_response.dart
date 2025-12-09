import 'package:revit_mobile/src/vehicle/data/models/confirm_vehicle_photo.dart';

class CreatedVehicleResponse {
  final String? presignedVehiclePhotoUrl;
  final String? objectKey;
  final int? vehicleId;

  CreatedVehicleResponse({
    this.presignedVehiclePhotoUrl,
    this.objectKey,
    this.vehicleId,
  });

  factory CreatedVehicleResponse.fromJson(Map<String, dynamic> json) {
    return CreatedVehicleResponse(
      presignedVehiclePhotoUrl: json['presignedVehiclePhotoUrl'] as String?,
      objectKey: json['objectKey'] as String?,
      vehicleId: json['vehicleId'] as int?,
    );
  }

  ConfirmVehiclePhoto? toConfirmVehiclePhoto() {
    if (objectKey == null || vehicleId == null) {
      return null;
    }
    return ConfirmVehiclePhoto(
      objectKey: objectKey!,
      vehicleId: vehicleId!,
      photoType: 'main',
    );
  }
}
