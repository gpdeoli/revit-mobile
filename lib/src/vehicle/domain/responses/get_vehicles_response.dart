import 'package:revit_mobile/src/vehicle/domain/vehicle.dart';

class GetVehiclesResponse {
  const GetVehiclesResponse({
    required this.vehicles,
    required this.currentPage,
    required this.totalPages,
  });

  final List<Vehicle> vehicles;
  final int currentPage;
  final int totalPages;

  factory GetVehiclesResponse.fromJson(Map<String, dynamic> json) {
    return GetVehiclesResponse(
      vehicles: (json['vehicles'] as List<dynamic>)
          .map((item) => Vehicle.fromJson(item as Map<String, dynamic>))
          .toList(),
      currentPage: json['currentPage'] as int,
      totalPages: json['totalPages'] as int,
    );
  }
}

