class ConfirmVehiclePhoto {
  final String objectKey;
  final int vehicleId;

  ConfirmVehiclePhoto({required this.objectKey, required this.vehicleId});

  Map<String, dynamic> toJson() {
    return {'objectKey': objectKey, 'photoType': 'main'};
  }
}
