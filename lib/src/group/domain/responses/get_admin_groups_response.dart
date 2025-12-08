class GetAdminGroupsResponse {
  final List<AdminGroup> groups;
  final int totalPages;
  final int currentPage;

  GetAdminGroupsResponse({
    required this.groups,
    required this.totalPages,
    required this.currentPage,
  });

  factory GetAdminGroupsResponse.fromJson(Map<String, dynamic> json) {
    final groupsJson = json['groups'] as List<dynamic>;
    final groups = groupsJson
        .map(
          (groupJson) => AdminGroup.fromJson(groupJson as Map<String, dynamic>),
        )
        .toList();

    return GetAdminGroupsResponse(
      groups: groups,
      totalPages: json['totalPages'] as int,
      currentPage: json['currentPage'] as int,
    );
  }
}

class AdminGroup {
  final int id;
  final String name;

  AdminGroup({required this.id, required this.name});

  factory AdminGroup.fromJson(Map<String, dynamic> json) {
    return AdminGroup(id: json['id'] as int, name: json['name'] as String);
  }
}
