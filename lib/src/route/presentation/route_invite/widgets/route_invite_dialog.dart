import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:revit_mobile/app/di/maps_provider.dart';
import 'package:revit_mobile/app/themes/colors.dart';
import 'package:revit_mobile/src/maps/presentation/maps_state.dart';
import 'package:revit_mobile/src/route/presentation/route_invite/widgets/route_invite_friend_item.dart';
import 'package:revit_mobile/src/route/presentation/route_invite/widgets/route_invite_user_item.dart';

class RouteInviteDialog extends ConsumerStatefulWidget {
  const RouteInviteDialog({
    super.key,
    required this.onConfirm,
    required this.latitude,
    required this.longitude,
  });

  final void Function(Set<int> selectedUserIds, Set<int> selectedFriendIds)
      onConfirm;
  final double latitude;
  final double longitude;

  @override
  ConsumerState<RouteInviteDialog> createState() => _RouteInviteDialogState();
}

class _RouteInviteDialogState extends ConsumerState<RouteInviteDialog>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      if (_tabController.index == 1 && !_tabController.indexIsChanging) {
        final state = ref.read(mapVMProvider);
        if (!state.isLoadingRouteInviteFriends &&
            state.routeInviteFriends.isEmpty) {
          ref.read(mapVMProvider.notifier).loadRouteInviteFriends();
        }
      }
    });
    // Carregar usuários quando o dialog é aberto
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(mapVMProvider.notifier)
          .loadRouteInviteUsers(widget.latitude, widget.longitude);
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(mapVMProvider);
    final colorScheme = Theme.of(context).colorScheme;
    final totalSelected = state.selectedRouteInviteUserIds.length +
        state.selectedRouteInviteFriendIds.length;

    return WillPopScope(
      onWillPop: () async {
        // Limpar estado quando o dialog é fechado
        ref.read(mapVMProvider.notifier).clearRouteInviteUsers();
        return true;
      },
      child: Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Container(
          height: MediaQuery.of(context).size.height * 0.7,
          padding: EdgeInsets.all(16.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Convidar',
                style: GoogleFonts.inter(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                  color: colorScheme.onSurface,
                ),
              ),
              SizedBox(height: 16.h),
              TabBar(
                controller: _tabController,
                tabs: const [
                  Tab(text: 'Usuários Próximos'),
                  Tab(text: 'Amigos Online'),
                ],
              ),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildNearbyUsersTab(state, colorScheme),
                    _buildFriendsTab(state, colorScheme),
                  ],
                ),
              ),
              SizedBox(height: 16.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      ref.read(mapVMProvider.notifier).clearRouteInviteUsers();
                      context.pop();
                    },
                    child: const Text('Cancelar'),
                  ),
                  SizedBox(width: 8.w),
                  ElevatedButton(
                    onPressed: totalSelected == 0
                        ? null
                        : () {
                            widget.onConfirm(
                              state.selectedRouteInviteUserIds,
                              state.selectedRouteInviteFriendIds,
                            );
                            ref
                                .read(mapVMProvider.notifier)
                                .clearRouteInviteUsers();
                            context.pop();
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.orange500,
                      foregroundColor: Colors.white,
                    ),
                    child: Text(
                      'Confirmar ($totalSelected)',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNearbyUsersTab(MapState state, ColorScheme colorScheme) {
    if (state.isLoadingRouteInviteUsers) {
      return Center(
        child: CircularProgressIndicator(
          color: colorScheme.primary,
        ),
      );
    }

    if (state.routeInviteUsers.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.person_search_outlined,
              size: 64.sp,
              color: colorScheme.onSurface.withAlpha(77),
            ),
            SizedBox(height: 16.h),
            Text(
              'Nenhum usuário encontrado',
              style: GoogleFonts.inter(
                fontSize: 16.sp,
                color: colorScheme.onSurface.withAlpha(153),
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: state.routeInviteUsers.length +
          (state.hasMoreRouteInviteUsers ? 1 : 0),
      itemBuilder: (context, index) {
        if (index >= state.routeInviteUsers.length) {
          return _LoadMoreButton(
            isLoading: state.isLoadingMoreRouteInviteUsers,
            onTap: () => ref
                .read(mapVMProvider.notifier)
                .loadMoreRouteInviteUsers(),
          );
        }

        final user = state.routeInviteUsers[index];
        final isSelected =
            state.selectedRouteInviteUserIds.contains(user.id);

        return RouteInviteUserItem(
          user: user,
          isSelected: isSelected,
          onTap: () => ref
              .read(mapVMProvider.notifier)
              .toggleRouteInviteUserSelection(user.id),
        );
      },
    );
  }

  Widget _buildFriendsTab(MapState state, ColorScheme colorScheme) {
    if (state.isLoadingRouteInviteFriends) {
      return Center(
        child: CircularProgressIndicator(
          color: colorScheme.primary,
        ),
      );
    }

    if (state.routeInviteFriends.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.people_outline,
              size: 64.sp,
              color: colorScheme.onSurface.withAlpha(77),
            ),
            SizedBox(height: 16.h),
            Text(
              'Nenhum amigo online encontrado',
              style: GoogleFonts.inter(
                fontSize: 16.sp,
                color: colorScheme.onSurface.withAlpha(153),
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: state.routeInviteFriends.length,
      itemBuilder: (context, index) {
        final friend = state.routeInviteFriends[index];
        final isSelected =
            state.selectedRouteInviteFriendIds.contains(friend.friendId);

        return RouteInviteFriendItem(
          friend: friend,
          isSelected: isSelected,
          onTap: () => ref
              .read(mapVMProvider.notifier)
              .toggleRouteInviteFriendSelection(friend.friendId),
        );
      },
    );
  }
}

class _LoadMoreButton extends StatelessWidget {
  const _LoadMoreButton({required this.isLoading, required this.onTap});

  final bool isLoading;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Padding(
        padding: EdgeInsets.all(16.w),
        child: Center(
          child: CircularProgressIndicator(
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.all(16.w),
      child: Center(
        child: TextButton(
          onPressed: onTap,
          child: const Text('Carregar mais usuários'),
        ),
      ),
    );
  }
}
