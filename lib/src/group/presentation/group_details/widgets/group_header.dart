import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:revit_mobile/src/group/domain/group.dart';

class GroupHeader extends StatelessWidget {
  const GroupHeader({super.key, required this.group});

  final Group group;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final typography = Theme.of(context).textTheme;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        children: [
          Text(
            group.name,
            textAlign: TextAlign.center,
            style: typography.headlineMedium,
          ),
          SizedBox(height: 8.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.location_on,
                size: 16.sp,
                color: colorScheme.onSurface.withAlpha(153),
              ),
              SizedBox(width: 4.w),
              Text(
                '${group.city}, ${group.state}',
                style: typography.bodyMedium?.copyWith(
                  color: colorScheme.onSurface.withAlpha(153),
                ),
              ),
              SizedBox(width: 12.w),
              _VisibilityBadge(visibility: group.visibility),
            ],
          ),
        ],
      ),
    );
  }
}

class _VisibilityBadge extends StatelessWidget {
  const _VisibilityBadge({required this.visibility});

  final GroupVisibility visibility;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: visibility == GroupVisibility.public
            ? Colors.green.withAlpha(51)
            : Colors.orange.withAlpha(51),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            visibility == GroupVisibility.public ? Icons.public : Icons.lock,
            size: 12.sp,
            color: visibility == GroupVisibility.public
                ? Colors.green
                : Colors.orange,
          ),
          SizedBox(width: 4.w),
          Text(
            visibility == GroupVisibility.public ? 'Público' : 'Privado',
            style: GoogleFonts.inter(
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              color: visibility == GroupVisibility.public
                  ? Colors.green
                  : Colors.orange,
            ),
          ),
        ],
      ),
    );
  }
}
