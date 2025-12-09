import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:revit_mobile/app/di/user_providers.dart';
import 'package:revit_mobile/src/user/domain/errors/get_users_error.dart';
import 'package:revit_mobile/src/user/presentation/search_users/search_users_state.dart';

class SearchUsersViewModel extends Notifier<SearchUsersState> {
  late final _userRepository = ref.read(userRepositoryProvider);
  Timer? _debounce;

  @override
  SearchUsersState build() {
    ref.onDispose(() {
      _debounce?.cancel();
    });
    return const SearchUsersState();
  }

  void setNickname(String? nickname) {
    final trimmedNickname = nickname?.trim();
    state = state.copyWith(
      filters: state.filters.copyWith(nickname: trimmedNickname),
    );

    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 600), () {
      if (trimmedNickname == null || trimmedNickname.isEmpty) {
        state = state.copyWith(users: []);
        return;
      }

      if (trimmedNickname.length < 3) {
        return;
      }

      _searchUsers();
    });
  }

  Future<void> _searchUsers() async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    final result = await _userRepository.searchUsers(state.filters);

    result.when(
      success: (response) {
        state = state.copyWith(
          users: response.users,
          filters: state.filters.copyWith(page: response.currentPage),
          isLoading: false,
        );
      },
      failure: (error) {
        state = state.copyWith(isLoading: false);
        _mapErrorToMessage(error);
      },
    );
  }

  void _mapErrorToMessage(GetUsersError error) {
    switch (error) {
      case GetUsersError.serverError:
        state = state.copyWith(
          errorMessage: 'Erro ao conectar ao servidor',
        );
        break;
      case GetUsersError.unknown:
        state = state.copyWith(
          errorMessage:
              'Ocorreu um erro inesperado. Tente novamente mais tarde',
        );
        break;
    }
  }
}

