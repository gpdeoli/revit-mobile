import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:revit_mobile/app/di/notification_providers.dart';
import 'package:revit_mobile/app/themes/theme_extension.dart';
import 'package:revit_mobile/src/notification/presentation/widgets/event_invite_card.dart';
import 'package:revit_mobile/src/notification/presentation/widgets/friendship_request_card.dart';
import 'package:revit_mobile/src/notification/presentation/widgets/group_invite_card.dart';
import 'package:revit_mobile/src/shared/widgets/custom_snackbar.dart';

class NotificationsPage extends ConsumerStatefulWidget {
  const NotificationsPage({super.key});

  @override
  ConsumerState<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends ConsumerState<NotificationsPage> {
  final ScrollController _scrollController = ScrollController();

  void _loadMoreWhenScrollsToEnd() {
    if (_scrollController.hasClients &&
        _scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent * 0.8) {
      final viewModel = ref.read(notificationsVMProvider.notifier);
      viewModel.loadMoreFriendshipRequests();
      viewModel.loadMoreGroupInvites();
      viewModel.loadMoreEventInvites();
    }
  }

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_loadMoreWhenScrollsToEnd);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(notificationsVMProvider);
    final themeExtension = Theme.of(context).extension<AppThemeExtension>();
    final colorScheme = Theme.of(context).colorScheme;

    ref.listen(notificationsVMProvider.select((vm) => vm.errorMessage), (
      previousErrMessage,
      nextErrMessage,
    ) {
      if (nextErrMessage != null && nextErrMessage != previousErrMessage) {
        CustomSnackbar.show(context, nextErrMessage, isError: true);
      }
    });

    final hasAnyContent =
        state.friendshipRequests.isNotEmpty ||
        state.groupInvites.isNotEmpty ||
        state.eventInvites.isNotEmpty;

    final isLoading =
        state.isLoadingFriendshipRequests ||
        state.isLoadingGroupInvites ||
        state.isLoadingEventInvites;

    if (isLoading && !hasAnyContent) {
      return Center(
        child: CircularProgressIndicator(color: colorScheme.primary),
      );
    }

    if (!hasAnyContent && !isLoading) {
      return _EmptyNotifications();
    }

    return CustomScrollView(
      controller: _scrollController,
      slivers: [
        SliverAppBar(
          floating: true,
          pinned: true,
          elevation: 0,
          backgroundColor: colorScheme.surface,
          title: Text(
            'Notificações',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              // Solicitações de Amizade
              if (state.friendshipRequests.isNotEmpty ||
                  state.isLoadingFriendshipRequests)
                _SectionHeader(
                  title: 'Solicitações de Amizade',
                  icon: Icons.person_add_outlined,
                  count: state.friendshipRequests.length,
                ),
              if (state.isLoadingFriendshipRequests && !hasAnyContent)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 20.h),
                  child: Center(
                    child: CircularProgressIndicator(
                      color: colorScheme.primary,
                    ),
                  ),
                ),
              if (state.friendshipRequests.isEmpty &&
                  !state.isLoadingFriendshipRequests &&
                  (state.groupInvites.isNotEmpty ||
                      state.eventInvites.isNotEmpty))
                _EmptySection(message: 'Nenhuma solicitação de amizade'),
              ...state.friendshipRequests.map(
                (request) => Padding(
                  padding: EdgeInsets.only(bottom: 12.h),
                  child: FriendshipRequestCard(
                    request: request,
                    onAccept: () => ref
                        .read(notificationsVMProvider.notifier)
                        .respondToFriendshipRequest(request.id, true),
                    onReject: () => ref
                        .read(notificationsVMProvider.notifier)
                        .respondToFriendshipRequest(request.id, false),
                  ),
                ),
              ),
              if (state.isLoadingMoreFriendshipRequests)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  child: Center(
                    child: CircularProgressIndicator(
                      color: colorScheme.primary,
                    ),
                  ),
                ),

              SizedBox(height: 24.h),

              // Convites de Grupo
              if (state.groupInvites.isNotEmpty || state.isLoadingGroupInvites)
                _SectionHeader(
                  title: 'Convites de Grupo',
                  icon: Icons.group_outlined,
                  count: state.groupInvites.length,
                ),
              if (state.isLoadingGroupInvites && !hasAnyContent)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 20.h),
                  child: Center(
                    child: CircularProgressIndicator(
                      color: themeExtension?.groupRelatedColor,
                    ),
                  ),
                ),
              if (state.groupInvites.isEmpty &&
                  !state.isLoadingGroupInvites &&
                  state.eventInvites.isNotEmpty)
                _EmptySection(message: 'Nenhum convite de grupo'),
              ...state.groupInvites.map(
                (invite) => Padding(
                  padding: EdgeInsets.only(bottom: 12.h),
                  child: GroupInviteCard(
                    invite: invite,
                    onAccept: () => ref
                        .read(notificationsVMProvider.notifier)
                        .respondToGroupInvite(invite.groupId, true),
                    onReject: () => ref
                        .read(notificationsVMProvider.notifier)
                        .respondToGroupInvite(invite.groupId, false),
                  ),
                ),
              ),
              if (state.isLoadingMoreGroupInvites)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  child: Center(
                    child: CircularProgressIndicator(
                      color: themeExtension?.groupRelatedColor,
                    ),
                  ),
                ),

              SizedBox(height: 24.h),

              // Convites de Evento
              if (state.eventInvites.isNotEmpty || state.isLoadingEventInvites)
                _SectionHeader(
                  title: 'Convites de Evento',
                  icon: Icons.event_outlined,
                  count: state.eventInvites.length,
                ),
              if (state.isLoadingEventInvites && !hasAnyContent)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 20.h),
                  child: Center(
                    child: CircularProgressIndicator(
                      color: themeExtension?.eventRelatedColor,
                    ),
                  ),
                ),
              if (state.eventInvites.isEmpty &&
                  !state.isLoadingEventInvites &&
                  (state.friendshipRequests.isNotEmpty ||
                      state.groupInvites.isNotEmpty))
                _EmptySection(message: 'Nenhum convite de evento'),
              ...state.eventInvites.map(
                (invite) => Padding(
                  padding: EdgeInsets.only(bottom: 12.h),
                  child: EventInviteCard(
                    invite: invite,
                    onAccept: () => ref
                        .read(notificationsVMProvider.notifier)
                        .respondToEventInvite(invite.eventId, true),
                    onReject: () => ref
                        .read(notificationsVMProvider.notifier)
                        .respondToEventInvite(invite.eventId, false),
                  ),
                ),
              ),
              if (state.isLoadingMoreEventInvites)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  child: Center(
                    child: CircularProgressIndicator(
                      color: themeExtension?.eventRelatedColor,
                    ),
                  ),
                ),

              SizedBox(height: 24.h),
            ]),
          ),
        ),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.icon,
    this.count = 0,
  });

  final String title;
  final IconData icon;
  final int count;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: EdgeInsets.only(bottom: 16.h, top: 8.h),
      child: Row(
        children: [
          Icon(icon, size: 24.sp, color: colorScheme.primary),
          SizedBox(width: 8.w),
          Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
          ),
          if (count > 0) ...[
            SizedBox(width: 8.w),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: colorScheme.primary.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Text(
                count.toString(),
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                  color: colorScheme.primary,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _EmptySection extends StatelessWidget {
  const _EmptySection({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16.h),
      child: Center(
        child: Text(
          message,
          style: TextStyle(
            fontSize: 14.sp,
            color: colorScheme.onSurface.withOpacity(0.5),
            fontStyle: FontStyle.italic,
          ),
        ),
      ),
    );
  }
}

class _EmptyNotifications extends StatelessWidget {
  const _EmptyNotifications();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.notifications_none_outlined,
            size: 64.sp,
            color: colorScheme.onSurface.withOpacity(0.3),
          ),
          SizedBox(height: 16.h),
          Text(
            'Nenhuma notificação',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: colorScheme.onSurface.withOpacity(0.7),
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Você não tem notificações no momento',
            style: TextStyle(
              fontSize: 14.sp,
              color: colorScheme.onSurface.withOpacity(0.5),
            ),
          ),
        ],
      ),
    );
  }
}
