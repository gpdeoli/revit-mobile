import 'package:revit_mobile/src/group/domain/group.dart';

class GetGroupsResponse {
  final List<Group> groups;
  final int totalPages;
  final int currentPage;

  GetGroupsResponse({
    required this.groups,
    required this.totalPages,
    required this.currentPage,
  });

  factory GetGroupsResponse.fromJson(Map<String, dynamic> json) {
    final groupsJson = json['groups'] as List<dynamic>;
    final groups = groupsJson
        .map((groupJson) => Group.fromJson(groupJson))
        .toList();
    final totalPages = json['totalPages'] as int;
    final currentPage = json['currentPage'] as int;

    return GetGroupsResponse(
      groups: groups,
      totalPages: totalPages,
      currentPage: currentPage,
    );
  }
}
