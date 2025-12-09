import 'package:revit_mobile/src/user/domain/inputs/user_filters.dart';
import 'package:revit_mobile/src/user/domain/user.dart';

class SearchUsersState {
  const SearchUsersState({
    this.users = const [],
    this.filters = const UserFilters(),
    this.isLoading = false,
    this.errorMessage,
  });

  final List<SimpleUser> users;
  final UserFilters filters;
  final bool isLoading;
  final String? errorMessage;

  SearchUsersState copyWith({
    List<SimpleUser>? users,
    UserFilters? filters,
    bool? isLoading,
    String? errorMessage,
  }) {
    return SearchUsersState(
      users: users ?? this.users,
      filters: filters ?? this.filters,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}
