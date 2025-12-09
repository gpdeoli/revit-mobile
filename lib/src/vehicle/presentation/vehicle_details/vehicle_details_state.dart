import 'package:revit_mobile/src/vehicle/domain/vehicle_details.dart';

class VehicleDetailsState {
  const VehicleDetailsState({
    this.vehicleDetails,
    this.isLoading = false,
    this.errorMessage,
  });

  final VehicleDetails? vehicleDetails;
  final bool isLoading;
  final String? errorMessage;

  VehicleDetailsState copyWith({
    VehicleDetails? vehicleDetails,
    bool? isLoading,
    String? errorMessage,
  }) {
    return VehicleDetailsState(
      vehicleDetails: vehicleDetails ?? this.vehicleDetails,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}

