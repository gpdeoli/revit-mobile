import 'package:revit_mobile/src/user/domain/user.dart';

class GetUsersResponse {
  const GetUsersResponse({
    required this.currentPage,
    required this.totalPages,
    required this.users,
  });

  final int currentPage;
  final int totalPages;
  final List<SimpleUser> users;

  factory GetUsersResponse.fromJson(Map<String, dynamic> json) {
    return GetUsersResponse(
      currentPage: json['currentPage'] as int,
      totalPages: json['totalPages'] as int,
      users: (json['users'] as List<dynamic>)
          .map((user) => SimpleUser.fromJson(user as Map<String, dynamic>))
          .toList(),
    );
  }
}
