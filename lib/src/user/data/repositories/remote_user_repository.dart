import 'package:revit_mobile/infrastructure/network/request_exception.dart';
import 'package:revit_mobile/src/user/data/datasources/user_service.dart';
import 'package:revit_mobile/src/user/domain/errors/friendship_error.dart';
import 'package:revit_mobile/src/user/domain/errors/get_user_details_error.dart';
import 'package:revit_mobile/src/user/domain/errors/get_users_error.dart';
import 'package:revit_mobile/src/user/domain/inputs/user_filters.dart';
import 'package:revit_mobile/src/user/domain/repositories/user_repository.dart';
import 'package:revit_mobile/src/user/domain/responses/get_users_response.dart';
import 'package:revit_mobile/src/user/domain/user_details.dart';
import 'package:revit_mobile/src/utils/result.dart';

class RemoteUserRepository extends IUserRepository {
  RemoteUserRepository(this._userService);

  final UserService _userService;

  @override
  Future<Result<GetUsersResponse, GetUsersError>> searchUsers(
    UserFilters filters,
  ) async {
    try {
      final response = await _userService.searchUsers(filters);
      return Result.success(response);
    } on RequestException catch (_) {
      return Result.failure(GetUsersError.serverError);
    } catch (_) {
      return Result.failure(GetUsersError.unknown);
    }
  }

  @override
  Future<Result<UserDetails, GetUserDetailsError>> fetchUserDetails(
    int userId,
  ) async {
    try {
      final details = await _userService.fetchUserDetails(userId);
      return Result.success(details);
    } on RequestException catch (e) {
      if (e.statusCode == 404) {
        return Result.failure(GetUserDetailsError.notFound);
      }
      return Result.failure(GetUserDetailsError.serverError);
    } catch (_) {
      return Result.failure(GetUserDetailsError.unknown);
    }
  }

  @override
  Future<Result<void, FriendshipError>> requestFriendship(
    int destinataryId,
  ) async {
    try {
      await _userService.requestFriendship(destinataryId);
      return Result.success(null);
    } on RequestException catch (_) {
      return Result.failure(FriendshipError.serverError);
    } catch (_) {
      return Result.failure(FriendshipError.unknown);
    }
  }

  @override
  Future<Result<void, FriendshipError>> removeFriendship(int friendId) async {
    try {
      await _userService.removeFriendship(friendId);
      return Result.success(null);
    } on RequestException catch (_) {
      return Result.failure(FriendshipError.serverError);
    } catch (_) {
      return Result.failure(FriendshipError.unknown);
    }
  }
}
