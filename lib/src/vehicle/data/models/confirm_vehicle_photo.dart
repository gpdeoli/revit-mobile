class ConfirmVehiclePhoto {
  final String objectKey;
  final int vehicleId;
  final String photoType;

  ConfirmVehiclePhoto({
    required this.objectKey,
    required this.vehicleId,
    this.photoType = 'main',
  });

  Map<String, dynamic> toJson() {
    return {'objectKey': objectKey, 'photoType': photoType};
  }
}
