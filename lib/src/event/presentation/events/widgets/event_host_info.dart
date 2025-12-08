import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:revit_mobile/app/themes/theme_extension.dart';
import 'package:revit_mobile/src/event/domain/event_group.dart';
import 'package:revit_mobile/src/event/domain/event_host.dart';
import 'package:revit_mobile/src/group/presentation/widgets/group_icon.dart';

class EventHostInfo extends StatelessWidget {
  const EventHostInfo({super.key, this.host, this.group});

  final EventHost? host;
  final EventGroup? group;

  @override
  Widget build(BuildContext context) {
    final themeExtension = Theme.of(context).extension<AppThemeExtension>();
    final colorScheme = Theme.of(context).colorScheme;

    if (group != null) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 4.h),
        child: Row(
          children: [
            GroupIcon(imageUrl: group!.groupMainPhoto, size: 20.r),
            SizedBox(width: 8.w),
            Expanded(
              child: Text(
                group!.name,
                style: GoogleFonts.inter(
                  fontSize: 14.sp,
                  color: colorScheme.onSurface,
                ),
              ),
            ),
          ],
        ),
      );
    }

    if (host != null) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 4.h),
        child: Row(
          children: [
            CircleAvatar(
              radius: 10.r,
              backgroundImage: host!.profilePic != null
                  ? NetworkImage(host!.profilePic!)
                  : null,
              backgroundColor: themeExtension?.eventRelatedColor?.withAlpha(
                150,
              ),
              child: host!.profilePic == null
                  ? Icon(
                      Icons.person,
                      size: 12.r,
                      color: colorScheme.onSurface.withAlpha(150),
                    )
                  : null,
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: Text(
                host!.nickname,
                style: GoogleFonts.inter(
                  fontSize: 14.sp,
                  color: colorScheme.onSurface,
                ),
              ),
            ),
          ],
        ),
      );
    }

    return const SizedBox.shrink();
  }
}
