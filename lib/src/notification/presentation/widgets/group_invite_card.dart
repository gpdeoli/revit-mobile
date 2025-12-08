import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:revit_mobile/app/themes/theme_extension.dart';
import 'package:revit_mobile/src/notification/domain/group_invite.dart';

class GroupInviteCard extends StatelessWidget {
  const GroupInviteCard({
    super.key,
    required this.invite,
    required this.onAccept,
    required this.onReject,
  });

  final GroupInvite invite;
  final VoidCallback onAccept;
  final VoidCallback onReject;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final themeExtension = Theme.of(context).extension<AppThemeExtension>();

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color:
              themeExtension?.groupRelatedColor?.withAlpha(77) ??
              colorScheme.onSurface.withAlpha(26),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: (themeExtension?.groupRelatedColor ?? Colors.blue).withAlpha(
              26,
            ),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Group Image/Icon
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.r),
              topRight: Radius.circular(16.r),
            ),
            child: Container(
              height: 120.h,
              width: double.infinity,
              color: themeExtension?.groupRelatedColor?.withAlpha(26),
              child: invite.groupMainPhoto != null
                  ? Image.network(
                      invite.groupMainPhoto!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          _buildDefaultGroupIcon(context, themeExtension),
                    )
                  : _buildDefaultGroupIcon(context, themeExtension),
            ),
          ),
          // Content
          Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.group,
                      size: 20.sp,
                      color: themeExtension?.groupRelatedColor,
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: Text(
                        invite.groupName,
                        style: GoogleFonts.inter(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w600,
                          color: colorScheme.onSurface,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                Row(
                  children: [
                    Icon(
                      Icons.person_outline,
                      size: 16.sp,
                      color: colorScheme.onSurface.withAlpha(153),
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      'Convidado por ${invite.invitedBy}',
                      style: GoogleFonts.inter(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w400,
                        color: colorScheme.onSurface.withAlpha(179),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16.h),
                // Action Buttons
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: onAccept,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: themeExtension?.groupRelatedColor,
                          foregroundColor: themeExtension?.onGroupRelatedColor,
                          padding: EdgeInsets.symmetric(vertical: 12.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                        ),
                        child: Text(
                          'Aceitar',
                          style: GoogleFonts.inter(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: onReject,
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 12.h),
                          side: BorderSide(
                            color: colorScheme.onSurface.withAlpha(77),
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                        ),
                        child: Text(
                          'Recusar',
                          style: GoogleFonts.inter(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: colorScheme.onSurface,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDefaultGroupIcon(
    BuildContext context,
    AppThemeExtension? themeExtension,
  ) {
    return Center(
      child: Icon(
        Icons.group,
        size: 48.sp,
        color:
            themeExtension?.groupRelatedColor?.withAlpha(128) ??
            Colors.blue.withAlpha(128),
      ),
    );
  }
}
