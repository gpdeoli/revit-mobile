import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:revit_mobile/app/themes/theme_extension.dart';
import 'package:revit_mobile/src/notification/domain/event_invite.dart';

class EventInviteCard extends StatelessWidget {
  const EventInviteCard({
    super.key,
    required this.invite,
    required this.onAccept,
    required this.onReject,
  });

  final EventInvite invite;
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
              themeExtension?.eventRelatedColor?.withAlpha(77) ??
              colorScheme.onSurface.withAlpha(26),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: (themeExtension?.eventRelatedColor ?? Colors.yellow)
                .withAlpha(26),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Event Image/Icon
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.r),
              topRight: Radius.circular(16.r),
            ),
            child: Container(
              height: 120.h,
              width: double.infinity,
              color: themeExtension?.eventRelatedColor?.withAlpha(26),
              child: invite.eventPhoto != null
                  ? Image.network(
                      invite.eventPhoto!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          _buildDefaultEventIcon(context, themeExtension),
                    )
                  : _buildDefaultEventIcon(context, themeExtension),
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
                      Icons.event,
                      size: 20.sp,
                      color: themeExtension?.eventRelatedColor,
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: Text(
                        invite.eventName,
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
                          backgroundColor: themeExtension?.eventRelatedColor,
                          foregroundColor: themeExtension?.onEventRelatedColor,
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

  Widget _buildDefaultEventIcon(
    BuildContext context,
    AppThemeExtension? themeExtension,
  ) {
    return Center(
      child: Icon(
        Icons.event,
        size: 48.sp,
        color:
            themeExtension?.eventRelatedColor?.withAlpha(128) ??
            Colors.yellow.withAlpha(128),
      ),
    );
  }
}
