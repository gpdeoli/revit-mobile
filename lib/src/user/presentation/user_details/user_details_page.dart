import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:revit_mobile/app/di/user_providers.dart';
import 'package:revit_mobile/app/themes/colors.dart';
import 'package:revit_mobile/src/user/domain/user_details.dart';
import 'package:revit_mobile/src/user/presentation/user_details/widgets/user_action_buttons.dart';
import 'package:revit_mobile/src/user/presentation/user_details/widgets/user_event_card.dart';
import 'package:revit_mobile/src/user/presentation/user_details/widgets/user_group_card.dart';
import 'package:revit_mobile/src/user/presentation/user_details/widgets/user_vehicle_card.dart';

class UserDetailsPage extends ConsumerWidget {
  const UserDetailsPage({super.key, required this.userId});

  final int userId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(userDetailsVMProvider(userId));
    final colorScheme = Theme.of(context).colorScheme;

    if (state.isLoading) {
      return Center(
        child: CircularProgressIndicator(color: colorScheme.primary),
      );
    }

    if (state.errorMessage != null) {
      return Center(
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 64.sp, color: colorScheme.error),
              SizedBox(height: 16.h),
              Text(
                state.errorMessage!,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16.sp, color: colorScheme.onSurface),
              ),
              SizedBox(height: 24.h),
              ElevatedButton(
                onPressed: () => context.pop(),
                child: const Text('Voltar'),
              ),
            ],
          ),
        ),
      );
    }

    if (state.userDetails != null) {
      final user = state.userDetails!;

      return CustomScrollView(
        slivers: [
          _UserDetailsAppBar(user: user),
          SliverToBoxAdapter(child: _UserHeader(user: user)),
          SliverToBoxAdapter(
            child: UserActionButtons(userId: userId, isFriend: user.isFriend),
          ),
          if (user.vehicles.isNotEmpty)
            SliverToBoxAdapter(
              child: _SectionHeader(
                title: 'Veículos',
                icon: Icons.directions_car,
              ),
            ),
          if (user.vehicles.isNotEmpty)
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate((context, index) {
                  final vehicle = user.vehicles[index];
                  return UserVehicleCard(vehicle: vehicle);
                }, childCount: user.vehicles.length),
              ),
            ),
          if (user.groups.isNotEmpty)
            SliverToBoxAdapter(
              child: _SectionHeader(title: 'Grupos', icon: Icons.group),
            ),
          if (user.groups.isNotEmpty)
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate((context, index) {
                  final group = user.groups[index];
                  return UserGroupCard(group: group);
                }, childCount: user.groups.length),
              ),
            ),
          if (user.events.isNotEmpty)
            SliverToBoxAdapter(
              child: _SectionHeader(title: 'Eventos', icon: Icons.event),
            ),
          if (user.events.isNotEmpty)
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate((context, index) {
                  final event = user.events[index];
                  return UserEventCard(event: event);
                }, childCount: user.events.length),
              ),
            ),
          SliverToBoxAdapter(child: SizedBox(height: 24.h)),
        ],
      );
    }

    return Center(
      child: Text(
        'Nenhum dado disponível',
        style: TextStyle(
          fontSize: 16.sp,
          color: colorScheme.onSurface.withAlpha(153),
        ),
      ),
    );
  }
}

class _UserDetailsAppBar extends StatelessWidget {
  const _UserDetailsAppBar({required this.user});

  final UserDetails user;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SliverAppBar(
      expandedHeight: 300.h,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        background: user.profilePicUrl != null
            ? Image.network(
                user.profilePicUrl!,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    _buildDefaultBackground(context),
              )
            : _buildDefaultBackground(context),
        title: Text(
          user.name,
          style: GoogleFonts.inter(
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
            color: colorScheme.onSurface,
            shadows: [
              Shadow(
                offset: const Offset(0, 1),
                blurRadius: 3,
                color: Colors.black.withAlpha(128),
              ),
            ],
          ),
        ),
        centerTitle: true,
      ),
    );
  }

  Widget _buildDefaultBackground(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      color: AppColors.orange500.withAlpha(26),
      child: Center(
        child: Icon(
          Icons.person,
          size: 80.sp,
          color: colorScheme.primary.withAlpha(128),
        ),
      ),
    );
  }
}

class _UserHeader extends StatelessWidget {
  const _UserHeader({required this.user});

  final UserDetails user;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final dateFormat = DateFormat('MM/yyyy');

    return Padding(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            user.name,
            style: GoogleFonts.inter(
              fontSize: 28.sp,
              fontWeight: FontWeight.bold,
              color: colorScheme.onSurface,
            ),
          ),
          SizedBox(height: 8.h),
          Row(
            children: [
              Icon(
                Icons.alternate_email,
                size: 18.sp,
                color: colorScheme.onSurface.withAlpha(179),
              ),
              SizedBox(width: 6.w),
              Text(
                user.nickname,
                style: GoogleFonts.inter(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w500,
                  color: colorScheme.onSurface.withAlpha(179),
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Row(
            children: [
              Icon(
                Icons.calendar_today,
                size: 16.sp,
                color: colorScheme.onSurface.withAlpha(153),
              ),
              SizedBox(width: 6.w),
              Text(
                'Membro desde ${dateFormat.format(user.since)}',
                style: GoogleFonts.inter(
                  fontSize: 14.sp,
                  color: colorScheme.onSurface.withAlpha(153),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.icon});

  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 24.h, 16.w, 16.h),
      child: Row(
        children: [
          Icon(icon, size: 24.sp, color: colorScheme.primary),
          SizedBox(width: 12.w),
          Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 22.sp,
              fontWeight: FontWeight.bold,
              color: colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
