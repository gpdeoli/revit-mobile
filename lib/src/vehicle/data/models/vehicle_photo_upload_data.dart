import 'package:revit_mobile/src/vehicle/data/models/confirm_vehicle_photo.dart';

class VehiclePhotoUploadData {
  final String? presignedVehiclePhotoUrl;
  final String? objectKey;
  final int? vehicleId;

  VehiclePhotoUploadData({
    this.presignedVehiclePhotoUrl,
    this.objectKey,
    this.vehicleId,
  });

  factory VehiclePhotoUploadData.fromJson(Map<String, dynamic> json) {
    return VehiclePhotoUploadData(
      presignedVehiclePhotoUrl: json['presignedVehiclePhotoUrl'] as String?,
      objectKey: json['objectKey'] as String?,
      vehicleId: json['vehicleId'] as int?,
    );
  }

  ConfirmVehiclePhoto? toConfirmVehiclePhoto({required String photoType}) {
    if (objectKey == null || vehicleId == null) {
      return null;
    }
    return ConfirmVehiclePhoto(
      objectKey: objectKey!,
      vehicleId: vehicleId!,
      photoType: photoType,
    );
  }
}
