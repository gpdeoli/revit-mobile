import 'package:revit_mobile/src/group/domain/errors/create_group_error.dart';
import 'package:revit_mobile/src/group/domain/errors/get_groups_error.dart';
import 'package:revit_mobile/src/group/domain/errors/get_members_error.dart';
import 'package:revit_mobile/src/group/domain/errors/join_leave_group_error.dart';
import 'package:revit_mobile/src/group/domain/errors/remove_member_error.dart';
import 'package:revit_mobile/src/group/domain/inputs/members_filters.dart';
import 'package:revit_mobile/src/group/domain/responses/get_groups_response.dart';
import 'package:revit_mobile/src/group/domain/group.dart';
import 'package:revit_mobile/src/group/domain/inputs/create_group_data.dart';
import 'package:revit_mobile/src/group/domain/inputs/group_filters.dart';
import 'package:revit_mobile/src/group/domain/responses/get_members_response.dart';
import 'package:revit_mobile/src/utils/result.dart';

abstract class IGroupRepository {
  Future<Result<GetGroupsResponse, GetGroupsError>> fetchGroups(
    GroupFilters filters,
  );
  Future<Result<void, CreateGroupError>> createGroup(CreateGroupData data);
  Future<Result<Group, GetGroupsError>> fetchGroupDetails(int groupId);
  Future<Result<void, JoinGroupError>> joinGroup(int groupId);
  Future<Result<void, LeaveGroupError>> leaveGroup(int groupId);
  Future<Result<GetMembersResponse, GetMembersError>> fetchGroupMembers(
    int groupId,
    MembersFilters filters,
  );
  Future<Result<void, RemoveMemberError>> removeGroupMember(
    int groupId,
    int memberId,
  );
}
