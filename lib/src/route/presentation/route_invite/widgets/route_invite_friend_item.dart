import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:revit_mobile/app/themes/colors.dart';
import 'package:revit_mobile/src/route/domain/route_invite_friend.dart';

class RouteInviteFriendItem extends StatelessWidget {
  const RouteInviteFriendItem({
    super.key,
    required this.friend,
    required this.isSelected,
    required this.onTap,
  });

  final RouteInviteFriend friend;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
        margin: EdgeInsets.only(bottom: 8.h),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.orange500.withAlpha(26)
              : colorScheme.surface,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected
                ? AppColors.orange500
                : colorScheme.onSurface.withAlpha(26),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 48.r,
              height: 48.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.orange500.withAlpha(26),
              ),
              child: friend.profilePic != null
                  ? ClipOval(
                      child: Image.network(
                        friend.profilePic!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            _buildDefaultAvatar(),
                      ),
                    )
                  : _buildDefaultAvatar(),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                friend.nickname,
                style: GoogleFonts.inter(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: colorScheme.onSurface,
                ),
              ),
            ),
            if (isSelected)
              Icon(Icons.check_circle, color: AppColors.orange500, size: 24.sp)
            else
              Icon(
                Icons.radio_button_unchecked,
                color: colorScheme.onSurface.withAlpha(128),
                size: 24.sp,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDefaultAvatar() {
    return Center(
      child: Icon(
        Icons.person,
        size: 24.sp,
        color: AppColors.orange500.withAlpha(128),
      ),
    );
  }
}


