import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:revit_mobile/app/di/group_providers.dart';
import 'package:revit_mobile/src/group/domain/errors/get_members_error.dart';
import 'package:revit_mobile/src/group/domain/errors/remove_member_error.dart';
import 'package:revit_mobile/src/group/presentation/members/members_state.dart';

class MembersViewModel extends Notifier<MembersState> {
  late final _groupRepository = ref.read(groupRepositoryProvider);
  final int _groupId;

  Timer? _debounce;

  MembersViewModel(this._groupId);

  @override
  MembersState build() {
    Future.microtask(loadMembers);
    return MembersState(members: []);
  }

  void loadMembers() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    final result = await _groupRepository.fetchGroupMembers(
      _groupId,
      state.filters,
    );

    state = state.copyWith(isLoading: false);
    result.when(
      success: (response) {
        state = state.copyWith(
          members: response.members,
          filters: state.filters.copyWith(page: response.currentPage),
        );
      },
      failure: _mapGetMembersErrorToMessage,
    );
  }

  void _mapGetMembersErrorToMessage(GetMembersError error) {
    switch (error) {
      case GetMembersError.forbidden:
        state = state.copyWith(
          errorMessage:
              'Você não tem permissão para visualizar os membros deste grupo.',
        );
      case GetMembersError.serverError:
        state = state.copyWith(errorMessage: 'Erro ao contatar o servidor.');
      case GetMembersError.unknown:
        state = state.copyWith(
          errorMessage: 'Erro desconhecido ao carregar membros do grupo.',
        );
    }
  }

  void loadMoreMembers() async {
    if (state.filters.page >= state.totalPages) return;

    state = state.copyWith(isLoadingMore: true, loadingMoreError: null);

    final nextPage = state.filters.page + 1;
    final result = await _groupRepository.fetchGroupMembers(
      _groupId,
      state.filters.copyWith(page: nextPage),
    );

    result.when(
      success: (response) {
        state = state.copyWith(
          isLoadingMore: false,
          filters: state.filters.copyWith(page: response.currentPage),
          members: [...state.members, ...response.members],
          totalPages: response.totalPages,
        );
      },
      failure: (error) {
        state = state.copyWith(isLoadingMore: false, loadingMoreError: error);
      },
    );
  }

  void setNicknameFilter(String? nickname) {
    state = state.copyWith(filters: state.filters.copyWith(nickname: nickname));

    final isNicknameValid = validateNickname(nickname) == null;

    if (isNicknameValid) {
      _debounce?.cancel();
      _debounce = Timer(const Duration(milliseconds: 600), loadMembers);
    }
  }

  String? validateNickname(String? nickname) {
    if (nickname != null && nickname.length < 3) {
      return 'Digite pelo menos 3 caracteres para buscar por apelido.';
    }

    return null;
  }

  void removeMember(int memberId) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    final result = await _groupRepository.removeGroupMember(_groupId, memberId);

    state = state.copyWith(isLoading: false);

    result.when(
      success: (_) {
        state = state.copyWith(
          members: state.members.where((m) => m.id != memberId).toList(),
        );
      },
      failure: _mapRemoveMemberErrorToMessage,
    );
  }

  void _mapRemoveMemberErrorToMessage(RemoveMemberError error) {
    switch (error) {
      case RemoveMemberError.forbidden:
        state = state.copyWith(
          removeMemberErrorMessage:
              'Você não tem permissão para remover este membro.',
        );
      case RemoveMemberError.serverError:
        state = state.copyWith(
          removeMemberErrorMessage: 'Erro ao contatar o servidor.',
        );
      case RemoveMemberError.unknown:
        state = state.copyWith(
          removeMemberErrorMessage:
              'Erro desconhecido ao remover membro do grupo.',
        );
    }
  }
}
