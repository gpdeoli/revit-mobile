import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class VehicleImageInput extends StatelessWidget {
  const VehicleImageInput({
    super.key,
    required this.onTap,
    required this.label,
    this.image,
  });

  final VoidCallback onTap;
  final String label;
  final File? image;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 200.h,
        width: double.infinity,
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: colorScheme.onSurface.withAlpha(51),
            width: 2,
          ),
        ),
        child: image != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: Image.file(
                  image!,
                  fit: BoxFit.cover,
                ),
              )
            : Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.add_photo_alternate_outlined,
                      size: 48.sp,
                      color: colorScheme.onSurface.withAlpha(128),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      label,
                      style: GoogleFonts.inter(
                        fontSize: 14.sp,
                        color: colorScheme.onSurface.withAlpha(128),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}

