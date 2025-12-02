import 'package:revit_mobile/src/group/domain/errors/get_groups_error.dart';
import 'package:revit_mobile/src/group/domain/get_groups_response.dart';
import 'package:revit_mobile/src/group/domain/inputs/create_group_data.dart';
import 'package:revit_mobile/src/group/domain/responses/created_group_response.dart';
import 'package:revit_mobile/src/group/domain/inputs/group_filters.dart';
import 'package:revit_mobile/src/utils/result.dart';

abstract class IGroupRepository {
  Future<Result<GetGroupsResponse, GetGroupsError>> fetchGroups(
    GroupFilters filters,
  );
  Future<Result<CreatedGroupResponse, void>> createGroup(CreateGroupData data);
}
