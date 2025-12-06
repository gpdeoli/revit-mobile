import 'package:revit_mobile/src/group/domain/errors/join_leave_group_error.dart';
import 'package:revit_mobile/src/group/domain/group.dart';

class GroupDetailsState {
  const GroupDetailsState({
    this.group,
    this.isLoading = false,
    this.errorMessage,
    this.joinGroupError,
    this.leaveGroupError,
  });

  final Group? group;
  final bool isLoading;
  final String? errorMessage;
  final JoinGroupError? joinGroupError;
  final LeaveGroupError? leaveGroupError;

  GroupDetailsState copyWith({
    Group? group,
    bool? isLoading,
    String? errorMessage,
    JoinGroupError? joinGroupError,
    LeaveGroupError? leaveGroupError,
  }) {
    return GroupDetailsState(
      group: group ?? this.group,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      joinGroupError: joinGroupError ?? this.joinGroupError,
      leaveGroupError: leaveGroupError ?? this.leaveGroupError,
    );
  }
}
