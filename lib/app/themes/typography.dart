import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTypography {
  static final titleLarge = GoogleFonts.inter(
    fontSize: 20.sp,
    fontWeight: FontWeight.w600,
  );

  static final headlineMedium = GoogleFonts.inter(
    fontSize: 28.sp,
    fontWeight: FontWeight.w400,
  );

  static final labelMedium = GoogleFonts.inter(
    fontWeight: FontWeight.w600,
    fontSize: 14.sp,
  );

  static final labelSmall = GoogleFonts.inter(
    fontWeight: FontWeight.w400,
    fontSize: 12.sp,
  );

  static final regularText = GoogleFonts.inter(
    fontWeight: FontWeight.w400,
    fontSize: 14.sp,
  );

  static final elevatedButtonText = GoogleFonts.inter(
    fontWeight: FontWeight.w600,
    fontSize: 18.sp,
  );

  static final textButtonText = GoogleFonts.inter(
    fontWeight: FontWeight.w500,
    fontSize: 14.sp,
  );

  static final hint = GoogleFonts.inter(
    fontWeight: FontWeight.w500,
    fontSize: 16.sp,
  );
}
