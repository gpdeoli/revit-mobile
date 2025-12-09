import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:revit_mobile/app/router/routes.dart';
import 'package:revit_mobile/app/themes/colors.dart';
import 'package:revit_mobile/src/user/domain/user_group.dart';

class UserGroupCard extends StatelessWidget {
  const UserGroupCard({super.key, required this.group});

  final UserGroup group;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return InkWell(
      onTap: () => context.pushNamed(
        Routes.groupDetails,
        pathParameters: {'groupId': group.groupId.toString()},
      ),
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        margin: EdgeInsets.only(bottom: 16.h),
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: colorScheme.onSurface.withAlpha(26),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(13),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 60.r,
              height: 60.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.orange500.withAlpha(26),
              ),
              child: group.groupMainPhotoUrl != null
                  ? ClipOval(
                      child: Image.network(
                        group.groupMainPhotoUrl!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            _buildDefaultIcon(),
                      ),
                    )
                  : _buildDefaultIcon(),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    group.groupName,
                    style: GoogleFonts.inter(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Row(
                    children: [
                      Icon(
                        Icons.group,
                        size: 14.sp,
                        color: colorScheme.onSurface.withAlpha(128),
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        'Grupo',
                        style: GoogleFonts.inter(
                          fontSize: 12.sp,
                          color: colorScheme.onSurface.withAlpha(128),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: 16.sp,
              color: colorScheme.onSurface.withAlpha(128),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDefaultIcon() {
    return Center(
      child: Icon(
        Icons.group,
        size: 28.sp,
        color: AppColors.orange500.withAlpha(128),
      ),
    );
  }
}

