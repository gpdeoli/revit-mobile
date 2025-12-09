import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:revit_mobile/app/di/user_providers.dart';
import 'package:revit_mobile/src/shared/widgets/custom_snackbar.dart';
import 'package:revit_mobile/src/user/domain/errors/friendship_error.dart';
import 'package:revit_mobile/src/user/domain/errors/get_user_details_error.dart';
import 'package:revit_mobile/src/user/presentation/user_details/user_details_state.dart';

class UserDetailsViewModel extends Notifier<UserDetailsState> {
  UserDetailsViewModel(this.userId);

  final int userId;
  late final _userRepository = ref.read(userRepositoryProvider);

  @override
  UserDetailsState build() {
    Future.microtask(() => loadUserDetails());
    return const UserDetailsState();
  }

  Future<void> loadUserDetails() async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    final result = await _userRepository.fetchUserDetails(userId);

    result.when(
      success: (details) {
        state = state.copyWith(
          userDetails: details,
          isLoading: false,
        );
      },
      failure: (error) {
        state = state.copyWith(isLoading: false);
        _mapErrorToMessage(error);
      },
    );
  }

  void _mapErrorToMessage(GetUserDetailsError error) {
    switch (error) {
      case GetUserDetailsError.serverError:
        state = state.copyWith(
          errorMessage: 'Erro ao conectar ao servidor',
        );
        break;
      case GetUserDetailsError.notFound:
        state = state.copyWith(
          errorMessage: 'Usuário não encontrado',
        );
        break;
      case GetUserDetailsError.unknown:
        state = state.copyWith(
          errorMessage:
              'Ocorreu um erro inesperado. Tente novamente mais tarde',
        );
        break;
    }
  }

  Future<void> requestFriendship(BuildContext context) async {
    final result = await _userRepository.requestFriendship(userId);

    if (!context.mounted) return;

    result.when(
      success: (_) {
        loadUserDetails();
        CustomSnackbar.show(
          context,
          'Solicitação de amizade enviada',
          isError: false,
        );
      },
      failure: (error) {
        _mapFriendshipErrorToMessage(context, error);
      },
    );
  }

  Future<void> removeFriendship(BuildContext context) async {
    final result = await _userRepository.removeFriendship(userId);

    if (!context.mounted) return;

    result.when(
      success: (_) {
        loadUserDetails();
        CustomSnackbar.show(
          context,
          'Amizade desfeita',
          isError: false,
        );
      },
      failure: (error) {
        _mapFriendshipErrorToMessage(context, error);
      },
    );
  }

  void _mapFriendshipErrorToMessage(
    BuildContext context,
    FriendshipError error,
  ) {
    String message;
    switch (error) {
      case FriendshipError.serverError:
        message = 'Erro ao conectar ao servidor';
        break;
      case FriendshipError.unknown:
        message = 'Ocorreu um erro inesperado. Tente novamente mais tarde';
        break;
    }
    CustomSnackbar.show(context, message, isError: true);
  }
}

