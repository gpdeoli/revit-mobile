import 'package:revit_mobile/infrastructure/network/api_client.dart';
import 'package:revit_mobile/src/maps/domain/inputs/route_invite_filters.dart';
import 'package:revit_mobile/src/route/data/models/created_route_response.dart';
import 'package:revit_mobile/src/route/domain/inputs/create_route_data.dart';
import 'package:revit_mobile/src/route/domain/route_invite_friend.dart';
import 'package:revit_mobile/src/route/domain/route_invite_user.dart';

class RouteService {
  const RouteService(this._apiClient);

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

  Future<CreatedRouteResponse> createRoute(CreateRouteData data) async {
    final response = await _apiClient.post(
      '/route',
      body: data.toJson(),
      fromJson: (json) => CreatedRouteResponse.fromJson(json),
    );
    return response.data;
  }

  Future<List<RouteInviteFriend>> fetchFriends() async {
    final response = await _apiClient.get(
      '/route/friends',
      fromJson: (json) => (json as List<dynamic>)
          .map((item) =>
              RouteInviteFriend.fromJson(item as Map<String, dynamic>))
          .toList(),
    );

    return response.data;
  }
}
