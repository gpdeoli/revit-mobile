import 'package:revit_mobile/src/notification/domain/group_invite.dart';

class GroupInvitesResponse {
  const GroupInvitesResponse({
    required this.invites,
    required this.currentPage,
    required this.totalPages,
  });

  final List<GroupInvite> invites;
  final int currentPage;
  final int totalPages;

  factory GroupInvitesResponse.fromJson(Map<String, dynamic> json) {
    return GroupInvitesResponse(
      invites: (json['invites'] as List<dynamic>)
          .map((item) => GroupInvite.fromJson(item as Map<String, dynamic>))
          .toList(),
      currentPage: json['currentPage'] as int,
      totalPages: json['totalPages'] as int,
    );
  }
}


