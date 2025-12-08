import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class EventInfoRow extends StatelessWidget {
  const EventInfoRow({
    super.key,
    required this.icon,
    required this.text,
    this.onTap,
    this.showArrow = false,
    this.isExpanded = false,
  });

  final IconData icon;
  final String text;
  final VoidCallback? onTap;
  final bool showArrow;
  final bool isExpanded;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 4.h),
        child: Row(
          children: [
            Icon(icon, size: 16.r, color: colorScheme.onSurface.withAlpha(150)),
            SizedBox(width: 8.w),
            Expanded(
              child: Text(
                text,
                style: GoogleFonts.inter(
                  fontSize: 14.sp,
                  color: colorScheme.onSurface,
                ),
              ),
            ),
            if (showArrow)
              Icon(
                isExpanded
                    ? Icons.keyboard_arrow_up
                    : Icons.keyboard_arrow_down,
                size: 20.r,
                color: colorScheme.onSurface.withAlpha(150),
              ),
          ],
        ),
      ),
    );
  }
}
