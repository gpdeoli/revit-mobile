import 'package:revit_mobile/src/group/domain/minified_group.dart';

class GetGroupsResponse {
  final List<MinifiedGroup> groups;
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
        .map((groupJson) => MinifiedGroup.fromJson(groupJson))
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
