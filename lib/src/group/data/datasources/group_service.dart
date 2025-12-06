import 'package:revit_mobile/infrastructure/network/api_client.dart';
import 'package:revit_mobile/src/group/data/models/confirm_group_photos.dart';
import 'package:revit_mobile/src/group/domain/inputs/members_filters.dart';
import 'package:revit_mobile/src/group/domain/responses/get_groups_response.dart';
import 'package:revit_mobile/src/group/domain/group.dart';
import 'package:revit_mobile/src/group/domain/inputs/create_group_data.dart';
import 'package:revit_mobile/src/group/data/models/created_group_response.dart';
import 'package:revit_mobile/src/group/domain/inputs/group_filters.dart';
import 'package:revit_mobile/src/group/domain/responses/get_members_response.dart';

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

  Future<Group> fetchGroupDetails(int groupId) async {
    final response = await _apiClient.get(
      '/group/$groupId',
      fromJson: (json) => Group.fromJson(json),
    );
    return response.data;
  }

  Future<void> joinGroup(int groupId) async {
    await _apiClient.post(
      '/group/$groupId/member',
      body: null,
      fromJson: (_) => null,
    );
  }

  Future<void> leaveGroup(int groupId) async {
    await _apiClient.delete('/group/$groupId/member', fromJson: (_) => null);
  }

  Future<GetMembersResponse> fetchGroupMembers(
    int groupId,
    MembersFilters filters,
  ) async {
    final response = await _apiClient.get(
      '/group/$groupId/member',
      fromJson: (json) => GetMembersResponse.fromJson(json),
      queryParameters: filters.toQueryParameters(),
    );
    return response.data;
  }

  Future<void> removeGroupMember(int groupId, int memberId) async {
    await _apiClient.delete(
      '/group/$groupId/member/$memberId',
      fromJson: (_) => null,
    );
  }
}
