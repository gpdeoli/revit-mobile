import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:revit_mobile/app/themes/colors.dart';
import 'package:revit_mobile/src/user/domain/user_event.dart';

class UserEventCard extends StatelessWidget {
  const UserEventCard({super.key, required this.event});

  final UserEvent event;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16.r),
                topRight: Radius.circular(16.r),
              ),
              child: Container(
                height: 150.h,
                width: double.infinity,
                color: AppColors.orange500.withAlpha(26),
                child: event.eventPhotoUrl != null
                    ? Image.network(
                        event.eventPhotoUrl!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            _buildDefaultIcon(),
                      )
                    : _buildDefaultIcon(),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16.w),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          event.name,
                          style: GoogleFonts.inter(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: colorScheme.onSurface,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 4.h),
                        Row(
                          children: [
                            Icon(
                              Icons.event,
                              size: 14.sp,
                              color: colorScheme.onSurface.withAlpha(128),
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              'Evento',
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
          ],
        ),
    );
  }

  Widget _buildDefaultIcon() {
    return Center(
      child: Icon(
        Icons.event,
        size: 64.sp,
        color: AppColors.orange500.withAlpha(128),
      ),
    );
  }
}

