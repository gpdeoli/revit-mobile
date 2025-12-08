import 'package:revit_mobile/infrastructure/network/api_client.dart';
import 'package:revit_mobile/src/vehicle/domain/inputs/vehicle_filters.dart';
import 'package:revit_mobile/src/vehicle/domain/responses/get_vehicles_response.dart';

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
}
