import 'package:revit_mobile/src/user/domain/user_details.dart';

class UserDetailsState {
  const UserDetailsState({
    this.userDetails,
    this.isLoading = false,
    this.errorMessage,
  });

  final UserDetails? userDetails;
  final bool isLoading;
  final String? errorMessage;

  UserDetailsState copyWith({
    UserDetails? userDetails,
    bool? isLoading,
    String? errorMessage,
  }) {
    return UserDetailsState(
      userDetails: userDetails ?? this.userDetails,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}

