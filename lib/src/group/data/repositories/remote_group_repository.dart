import 'package:revit_mobile/infrastructure/network/request_exception.dart';
import 'package:revit_mobile/src/group/data/datasources/group_service.dart';
import 'package:revit_mobile/src/group/domain/errors/get_groups_error.dart';
import 'package:revit_mobile/src/group/domain/get_groups_response.dart';
import 'package:revit_mobile/src/group/domain/inputs/create_group_data.dart';
import 'package:revit_mobile/src/group/domain/responses/created_group_response.dart';
import 'package:revit_mobile/src/group/domain/inputs/group_filters.dart';
import 'package:revit_mobile/src/group/domain/repositories/group_repository.dart';
import 'package:revit_mobile/src/utils/result.dart';

class RemoteGroupRepository implements IGroupRepository {
  const RemoteGroupRepository(this._groupService);

  final GroupService _groupService;

  @override
  Future<Result<GetGroupsResponse, GetGroupsError>> fetchGroups(
    GroupFilters filters,
  ) async {
    try {
      final groups = await _groupService.fetchGroups(filters);
      return Result.success(groups);
    } on RequestException catch (_) {
      return Result.failure(GetGroupsError.serverError);
    } catch (_) {
      return Result.failure(GetGroupsError.unknown);
    }
  }

  @override
  Future<Result<CreatedGroupResponse, void>> createGroup(
    CreateGroupData data,
  ) async {
    try {
      final response = await _groupService.createGroup(data);
      return Result.success(response);
    } catch (err) {
      return Result.failure(null);
    }
  }
}
