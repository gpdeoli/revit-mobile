import 'package:revit_mobile/src/group/domain/errors/get_members_error.dart';
import 'package:revit_mobile/src/group/domain/group_member.dart';
import 'package:revit_mobile/src/group/domain/inputs/members_filters.dart';

class MembersState {
  final List<GroupMember> members;
  final bool isLoading;
  final bool isLoadingMore;
  final MembersFilters filters;
  final int totalPages;
  final String? errorMessage;
  final GetMembersError? loadingMoreError;
  final String? removeMemberErrorMessage;

  MembersState({
    required this.members,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.errorMessage,
    this.loadingMoreError,
    this.filters = const MembersFilters(),
    this.totalPages = 0,
    this.removeMemberErrorMessage,
  });

  MembersState copyWith({
    List<GroupMember>? members,
    bool? isLoading,
    bool? isLoadingMore,
    String? errorMessage,
    MembersFilters? filters,
    GetMembersError? loadingMoreError,
    int? totalPages,
    String? removeMemberErrorMessage,
  }) {
    return MembersState(
      members: members ?? this.members,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      filters: filters ?? this.filters,
      loadingMoreError: loadingMoreError ?? this.loadingMoreError,
      errorMessage: errorMessage ?? this.errorMessage,
      totalPages: totalPages ?? this.totalPages,
      removeMemberErrorMessage:
          removeMemberErrorMessage ?? this.removeMemberErrorMessage,
    );
  }
}
