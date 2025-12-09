import 'package:revit_mobile/infrastructure/network/api_client.dart';
import 'package:revit_mobile/src/user/domain/inputs/user_filters.dart';
import 'package:revit_mobile/src/user/domain/responses/get_users_response.dart';
import 'package:revit_mobile/src/user/domain/user_details.dart';

class UserService {
  const UserService(this._apiClient);

  final ApiClient _apiClient;

  Future<GetUsersResponse> searchUsers(UserFilters filters) async {
    final response = await _apiClient.get(
      '/user',
      fromJson: (json) => GetUsersResponse.fromJson(json),
      queryParameters: filters.toQueryParameters(),
    );

    return response.data;
  }

  Future<UserDetails> fetchUserDetails(int userId) async {
    final response = await _apiClient.get(
      '/user/$userId',
      fromJson: (json) => UserDetails.fromJson(json),
    );

    return response.data;
  }

  Future<void> requestFriendship(int destinataryId) async {
    await _apiClient.post(
      '/user/friendship/$destinataryId',
      body: null,
      fromJson: (_) => null,
    );
  }

  Future<void> removeFriendship(int friendId) async {
    await _apiClient.delete(
      '/user/friendship/$friendId',
      fromJson: (_) => null,
    );
  }
}
