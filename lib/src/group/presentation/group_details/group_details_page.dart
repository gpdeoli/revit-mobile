import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:revit_mobile/app/di/group_providers.dart';
import 'package:revit_mobile/app/themes/theme_extension.dart';
import 'package:revit_mobile/src/group/domain/group.dart';
import 'package:revit_mobile/src/group/presentation/group_details/widgets/action_buttos.dart';
import 'package:revit_mobile/src/group/presentation/group_details/widgets/banner_section.dart';
import 'package:revit_mobile/src/group/presentation/group_details/widgets/group_details_app_bar.dart';
import 'package:revit_mobile/src/group/presentation/group_details/widgets/group_header.dart';
import 'package:revit_mobile/src/group/presentation/group_details/widgets/info_cards.dart';
import 'package:revit_mobile/src/group/presentation/group_details/widgets/member_section.dart';

class GroupDetailsPage extends ConsumerWidget {
  const GroupDetailsPage({super.key, required int groupId})
    : _groupId = groupId;

  final int _groupId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(groupDetailsVMProvider(_groupId));

    final themeExtension = Theme.of(context).extension<AppThemeExtension>();
    final colorScheme = Theme.of(context).colorScheme;

    if (state.isLoading) {
      return SafeArea(
        child: Center(
          child: CircularProgressIndicator(
            color: themeExtension?.groupRelatedColor,
          ),
        ),
      );
    }

    if (state.errorMessage != null) {
      return SafeArea(
        child: Column(
          children: [
            GroupDetailsAppBar(showActions: false),
            Expanded(
              child: Center(
                child: Text(
                  textAlign: TextAlign.center,
                  state.errorMessage ?? 'Erro desconhecido',
                  style: TextStyle(color: colorScheme.onSurface),
                ),
              ),
            ),
          ],
        ),
      );
    }

    final group = state.group!;
    return SafeArea(
      child: Stack(
        children: [
          CustomScrollView(
            slivers: [
              BannerSection(
                bannerImageUrl: group.banner,
                mainPhotoUrl: group.mainPhoto,
              ),
              SliverToBoxAdapter(
                child: _buildContent(
                  context,
                  group,
                  themeExtension,
                  colorScheme,
                ),
              ),
            ],
          ),
          GroupDetailsAppBar(showActions: true),
        ],
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    Group group,
    AppThemeExtension? themeExtension,
    ColorScheme colorScheme,
  ) {
    return Padding(
      padding: EdgeInsets.only(top: 50.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GroupHeader(group: group),
          SizedBox(height: 24.h),

          InfoCards(
            totalMembers: group.totalMembers,
            createdAt: group.createdAt,
          ),
          SizedBox(height: 24.h),

          _buildDescription(context, group, colorScheme),
          SizedBox(height: 24.h),

          MemberSection(group: group),
          SizedBox(height: 24.h),

          ActionButtons(group: group),
          SizedBox(height: 32.h),
        ],
      ),
    );
  }

  Widget _buildDescription(
    BuildContext context,
    Group group,
    ColorScheme colorScheme,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Sobre o grupo',
            style: GoogleFonts.inter(
              fontSize: 20.sp,
              fontWeight: FontWeight.w700,
              color: colorScheme.onSurface,
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            group.description,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              height: 1.5,
              color: colorScheme.onSurface.withAlpha(204),
            ),
          ),
        ],
      ),
    );
  }
}
