import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:revit_mobile/app/di/group_providers.dart';
import 'package:revit_mobile/app/router/routes.dart';
import 'package:revit_mobile/src/group/domain/errors/get_groups_error.dart';
import 'package:revit_mobile/src/group/domain/group.dart';
import 'package:revit_mobile/src/group/domain/inputs/group_filters.dart';
import 'package:revit_mobile/src/group/presentation/group_details/group_details_state.dart';

class GroupDetailsViewModel extends Notifier<GroupDetailsState> {
  final int _groupId;
  late final _groupRepository = ref.read(groupRepositoryProvider);

  GroupDetailsViewModel(this._groupId);

  @override
  GroupDetailsState build() {
    Future.microtask(() => loadGroup());
    return const GroupDetailsState(isLoading: true);
  }

  Future<void> loadGroup() async {
    state = state.copyWith(isLoading: true);

    final result = await _groupRepository.fetchGroupDetails(_groupId);

    state = state.copyWith(isLoading: false);
    result.when(
      success: (group) => state = state.copyWith(group: group),
      failure: _mapGetGroupsErrorToMessage,
    );
  }

  void _mapGetGroupsErrorToMessage(GetGroupsError error) {
    switch (error) {
      case GetGroupsError.serverError:
        state = state.copyWith(errorMessage: 'Erro ao conectar ao servidor');
        break;
      case GetGroupsError.unknown:
        state = state.copyWith(
          errorMessage:
              'Ocorreu um erro inesperado. Tente novamente mais tarde',
        );
        break;
    }
  }

  void joinGroup() async {
    final result = await _groupRepository.joinGroup(_groupId);

    result.when(
      success: (_) {
        loadGroup();
      },
      failure: (error) => state = state.copyWith(joinGroupError: error),
    );
  }

  void leaveGroup(BuildContext context) async {
    final result = await _groupRepository.leaveGroup(_groupId);

    result.when(
      success: (_) {
        context.pop();
        ref.read(groupsVMProvider.notifier).loadGroups(GroupFilters());
      },
      failure: (error) => state = state.copyWith(leaveGroupError: error),
    );
  }

  void goToMembersPage(BuildContext context, MemberType? currentUserRole) {
    context.pushNamed(
      Routes.groupMembers,
      pathParameters: {'groupId': _groupId.toString()},
      extra: currentUserRole,
    );
  }
}
