import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTypography {
  static final h1 = GoogleFonts.inter(
    fontSize: 32.sp,
    fontWeight: FontWeight.w700,
  );

  static final h3 = GoogleFonts.inter(
    fontSize: 24.sp,
    fontWeight: FontWeight.w600,
  );

  static final regularText = GoogleFonts.inter(
    fontWeight: FontWeight.w400,
    fontSize: 14.sp,
  );

  static final elevatedButtonText = GoogleFonts.inter(
    fontWeight: FontWeight.w600,
    fontSize: 20.sp,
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
