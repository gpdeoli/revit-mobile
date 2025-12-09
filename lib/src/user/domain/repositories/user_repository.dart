import 'package:revit_mobile/src/user/domain/errors/friendship_error.dart';
import 'package:revit_mobile/src/user/domain/errors/get_user_details_error.dart';
import 'package:revit_mobile/src/user/domain/errors/get_users_error.dart';
import 'package:revit_mobile/src/user/domain/errors/invite_user_error.dart';
import 'package:revit_mobile/src/user/domain/inputs/user_filters.dart';
import 'package:revit_mobile/src/user/domain/responses/get_users_response.dart';
import 'package:revit_mobile/src/user/domain/user_details.dart';
import 'package:revit_mobile/src/utils/result.dart';

abstract class IUserRepository {
  Future<Result<GetUsersResponse, GetUsersError>> searchUsers(
    UserFilters filters,
  );
  Future<Result<UserDetails, GetUserDetailsError>> fetchUserDetails(int userId);
  Future<Result<void, FriendshipError>> requestFriendship(int destinataryId);
  Future<Result<void, FriendshipError>> removeFriendship(int friendId);
  Future<Result<void, InviteUserError>> inviteUserToGroup(
    int groupId,
    int inviteId,
  );
  Future<Result<void, InviteUserError>> inviteUserToEvent(
    int eventId,
    int inviteId,
  );
}
