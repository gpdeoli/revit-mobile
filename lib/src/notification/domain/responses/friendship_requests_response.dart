import 'package:revit_mobile/src/notification/domain/friendship_request.dart';

class FriendshipRequestsResponse {
  const FriendshipRequestsResponse({
    required this.requests,
    required this.currentPage,
    required this.totalPages,
  });

  final List<FriendshipRequest> requests;
  final int currentPage;
  final int totalPages;

  factory FriendshipRequestsResponse.fromJson(Map<String, dynamic> json) {
    return FriendshipRequestsResponse(
      requests: (json['requests'] as List<dynamic>)
          .map(
            (item) => FriendshipRequest.fromJson(item as Map<String, dynamic>),
          )
          .toList(),
      currentPage: json['currentPage'] as int,
      totalPages: json['totalPages'] as int,
    );
  }
}
