import 'package:revit_mobile/infrastructure/network/api_client.dart';
import 'package:revit_mobile/src/group/data/models/confirm_group_photos.dart';
import 'package:revit_mobile/src/group/domain/get_groups_response.dart';
import 'package:revit_mobile/src/group/domain/inputs/create_group_data.dart';
import 'package:revit_mobile/src/group/data/models/created_group_response.dart';
import 'package:revit_mobile/src/group/domain/inputs/group_filters.dart';

class GroupService {
  const GroupService(this._apiClient);

  final ApiClient _apiClient;

  Future<GetGroupsResponse> fetchGroups(GroupFilters filters) async {
    final response = await _apiClient.get(
      '/group',
      fromJson: (json) => GetGroupsResponse.fromJson(json),
      queryParameters: filters.toQueryParameters(),
    );

    return response.data;
  }

  Future<CreatedGroupResponse> createGroup(CreateGroupData data) async {
    final response = await _apiClient.post(
      '/group',
      body: data.toJson(),
      fromJson: (json) => CreatedGroupResponse.fromJson(json),
    );
    return response.data;
  }

  Future<void> confirmNewGroupPhotos(ConfirmGroupPhotos data) async {
    await _apiClient.patch(
      '/group/photos/${data.groupId}',
      body: data.toJson(),
      fromJson: (_) => null,
    );
  }
}
