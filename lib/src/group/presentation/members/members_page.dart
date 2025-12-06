import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:revit_mobile/app/di/group_providers.dart';
import 'package:revit_mobile/src/group/domain/group.dart';
import 'package:revit_mobile/src/group/presentation/members/widgets/member_list_item.dart';
import 'package:revit_mobile/src/group/presentation/members/widgets/members_app_bar.dart';
import 'package:revit_mobile/src/shared/widgets/custom_snackbar.dart';

class MembersPage extends ConsumerStatefulWidget {
  const MembersPage({
    super.key,
    required this.groupId,
    required this.currenteUserRole,
  });

  final int groupId;
  final MemberType? currenteUserRole;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _MembersPageState();
}

class _MembersPageState extends ConsumerState<MembersPage> {
  final listController = ScrollController();

  @override
  void initState() {
    super.initState();

    listController.addListener(() {
      if (listController.position.pixels >=
          listController.position.maxScrollExtent * 0.8) {
        ref
            .read(groupMembersVMProvider(widget.groupId).notifier)
            .loadMoreMembers();
      }
    });
  }

  void _showDialog(BuildContext context, String memberNickname, int memberId) {
    showDialog(
      context: context,
      builder: (ctx) => _KickMemberAlertDialog(
        memberNickname: memberNickname,
        memberId: memberId,
        groupId: widget.groupId,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final members = ref.watch(
      groupMembersVMProvider(widget.groupId).select((state) => state.members),
    );
    final isLoadingMore = ref.watch(
      groupMembersVMProvider(
        widget.groupId,
      ).select((state) => state.isLoadingMore),
    );
    final totalPages = ref.watch(
      groupMembersVMProvider(
        widget.groupId,
      ).select((state) => state.totalPages),
    );
    final currentPage = ref.watch(
      groupMembersVMProvider(
        widget.groupId,
      ).select((state) => state.filters.page),
    );

    final colorScheme = Theme.of(context).colorScheme;

    ref.listen<String?>(
      groupMembersVMProvider(
        widget.groupId,
      ).select((state) => state.removeMemberErrorMessage),
      (previous, next) {
        if (next != null) {
          CustomSnackbar.show(context, next, isError: true);
        }
      },
    );

    return SafeArea(
      child: Column(
        children: [
          MembersAppBar(groupId: widget.groupId),

          Expanded(
            child: ListView.separated(
              controller: listController,
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              itemCount: members.length + 1,
              separatorBuilder: (_, __) => Divider(
                height: 1.h,
                indent: 10.w,
                endIndent: 10.w,
                color: colorScheme.onSurface.withAlpha(64),
              ),
              itemBuilder: (context, index) {
                if (index >= members.length) {
                  if (isLoadingMore) {
                    return Padding(
                      padding: EdgeInsets.all(20.r),
                      child: const Center(child: CircularProgressIndicator()),
                    );
                  }

                  if (totalPages <= currentPage) {
                    return Padding(
                      padding: EdgeInsets.only(top: 20.h, bottom: 10.h),
                      child: const Center(
                        child: Text(
                          "Não há mais membros para exibir",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                    );
                  }

                  return const SizedBox.shrink();
                }

                final member = members[index];
                return MemberListItem(
                  member: member,
                  currentUserRole: widget.currenteUserRole,
                  onKick: (id) => _showDialog(context, member.nickname, id),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _KickMemberAlertDialog extends ConsumerWidget {
  const _KickMemberAlertDialog({
    required this.memberNickname,
    required this.memberId,
    required this.groupId,
  });

  final String memberNickname;
  final int memberId;
  final int groupId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AlertDialog(
      title: const Text('Expulsar Membro'),
      content: Text('Tem certeza que deseja expulsar $memberNickname?'),
      actions: [
        TextButton(
          child: const Text('Cancelar'),
          onPressed: () => context.pop(),
        ),
        TextButton(
          style: TextButton.styleFrom(
            foregroundColor: Theme.of(context).colorScheme.error,
          ),
          child: const Text('Expulsar'),
          onPressed: () {
            ref
                .read(groupMembersVMProvider(groupId).notifier)
                .removeMember(memberId);
            context.pop();
          },
        ),
      ],
    );
  }
}
