import 'package:revit_mobile/infrastructure/network/api_client.dart';
import 'package:revit_mobile/src/maps/domain/inputs/route_invite_filters.dart';
import 'package:revit_mobile/src/maps/domain/route_invite_user.dart';

class RouteInviteService {
  const RouteInviteService(this._apiClient);

  final ApiClient _apiClient;

  Future<List<RouteInviteUser>> fetchInviteUsers(
    RouteInviteFilters filters,
  ) async {
    final response = await _apiClient.get(
      '/route/nearby',
      fromJson: (json) => (json as List<dynamic>)
          .map((item) => RouteInviteUser.fromJson(item as Map<String, dynamic>))
          .toList(),
      queryParameters: filters.toQueryParameters(),
    );

    return response.data;
  }
}
