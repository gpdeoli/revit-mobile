import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:revit_mobile/app/di/maps_provider.dart';
import 'package:revit_mobile/app/themes/colors.dart';
import 'package:revit_mobile/src/maps/presentation/route_invite/widgets/route_invite_user_item.dart';

class RouteInviteDialog extends ConsumerWidget {
  const RouteInviteDialog({
    super.key,
    required this.onConfirm,
    required this.latitude,
    required this.longitude,
  });

  final void Function(Set<int> selectedUserIds) onConfirm;
  final double latitude;
  final double longitude;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final coordinates = RouteInviteCoordinates(lat: latitude, long: longitude);
    final state = ref.watch(routeInviteVMProvider(coordinates));
    final colorScheme = Theme.of(context).colorScheme;

    return Dialog(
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
              'Convidar Usuários Próximos',
              style: GoogleFonts.inter(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurface,
              ),
            ),
            SizedBox(height: 16.h),
            if (state.isLoading)
              Expanded(
                child: Center(
                  child: CircularProgressIndicator(color: colorScheme.primary),
                ),
              )
            else if (state.users.isEmpty)
              Expanded(
                child: Center(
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
                ),
              )
            else
              Expanded(
                child: ListView.builder(
                  itemCount: state.users.length + (state.hasMore ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index >= state.users.length) {
                      return _LoadMoreButton(
                        isLoading: state.isLoadingMore,
                        onTap: () => ref
                            .read(routeInviteVMProvider(coordinates).notifier)
                            .loadMoreUsers(),
                      );
                    }

                    final user = state.users[index];
                    final isSelected = state.selectedUserIds.contains(user.id);

                    return RouteInviteUserItem(
                      user: user,
                      isSelected: isSelected,
                      onTap: () => ref
                          .read(routeInviteVMProvider(coordinates).notifier)
                          .toggleUserSelection(user.id),
                    );
                  },
                ),
              ),
            SizedBox(height: 16.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => context.pop(),
                  child: const Text('Cancelar'),
                ),
                SizedBox(width: 8.w),
                ElevatedButton(
                  onPressed: state.selectedUserIds.isEmpty
                      ? null
                      : () {
                          onConfirm(state.selectedUserIds);
                          context.pop();
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.orange500,
                    foregroundColor: Colors.white,
                  ),
                  child: Text(
                    'Confirmar (${state.selectedUserIds.length})',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _LoadMoreButton extends StatelessWidget {
  const _LoadMoreButton({
    required this.isLoading,
    required this.onTap,
  });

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

