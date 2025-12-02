import 'package:revit_mobile/infrastructure/network/api_client.dart';
import 'package:revit_mobile/src/city/domain/city.dart';

class CityService {
  final ApiClient _apiClient;

  const CityService(this._apiClient);

  Future<List<City>> getCities(Map<String, dynamic> queryParams) async {
    final response = await _apiClient.get(
      '/city',
      fromJson: (json) => (json as List)
          .map((item) => City.fromJson(item as Map<String, dynamic>))
          .toList(),
      queryParameters: queryParams,
    );
    return response.data;
  }

  Future<List<City>> getNearbyCities(Map<String, dynamic> queryParams) async {
    final response = await _apiClient.get(
      '/city/nearby',
      fromJson: (json) => (json as List)
          .map((item) => City.fromJson(item as Map<String, dynamic>))
          .toList(),
      queryParameters: queryParams,
    );
    return response.data;
  }
}
