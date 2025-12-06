import 'package:revit_mobile/src/group/domain/group_member.dart';

class GetMembersResponse {
  final List<GroupMember> members;
  final int totalPages;
  final int currentPage;

  GetMembersResponse({
    required this.members,
    required this.totalPages,
    required this.currentPage,
  });

  factory GetMembersResponse.fromJson(Map<String, dynamic> json) {
    final membersJson = json['members'] as List<dynamic>;
    final members = membersJson
        .map((memberJson) => GroupMember.fromJson(memberJson))
        .toList();
    final totalPages = json['totalPages'] as int;
    final currentPage = json['currentPage'] as int;

    return GetMembersResponse(
      members: members,
      totalPages: totalPages,
      currentPage: currentPage,
    );
  }
}
