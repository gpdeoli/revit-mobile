import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:revit_mobile/app/themes/theme_extension.dart';

class TotalMembersBadge extends StatelessWidget {
  const TotalMembersBadge({super.key, required this.totalMembers});

  final int totalMembers;

  String _formatMembers(int value) {
    if (value < 1000) return value.toString();

    double newValue = value / 1000;
    return "${newValue.toStringAsFixed(newValue.truncateToDouble() == newValue ? 0 : 1)}K";
  }

  @override
  Widget build(BuildContext context) {
    final themeExtension = Theme.of(context).extension<AppThemeExtension>();

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: themeExtension?.groupRelatedColor,
        borderRadius: BorderRadius.circular(12.r),
      ),
      width: 75.w,
      height: 30.h,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.group_outlined,
            color: themeExtension?.onGroupRelatedColor,
          ),
          Text(
            _formatMembers(totalMembers),
            style: GoogleFonts.poppins(
              color: themeExtension?.onGroupRelatedColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
