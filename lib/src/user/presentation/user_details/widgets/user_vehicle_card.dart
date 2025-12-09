import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:revit_mobile/app/themes/colors.dart';
import 'package:revit_mobile/src/user/domain/user_vehicle.dart';

class UserVehicleCard extends StatelessWidget {
  const UserVehicleCard({super.key, required this.vehicle});

  final UserVehicle vehicle;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final mainPhoto = vehicle.photos.isNotEmpty ? vehicle.photos.first.url : null;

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
              height: 180.h,
              width: double.infinity,
              color: AppColors.orange500.withAlpha(26),
              child: mainPhoto != null
                  ? Image.network(
                      mainPhoto,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          _buildDefaultIcon(),
                    )
                  : _buildDefaultIcon(),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  vehicle.nickname,
                  style: GoogleFonts.inter(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: colorScheme.onSurface,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  '${vehicle.brand} ${vehicle.model} • ${vehicle.year}',
                  style: GoogleFonts.inter(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: colorScheme.onSurface.withAlpha(153),
                  ),
                ),
                if (vehicle.photos.length > 1) ...[
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      Icon(
                        Icons.photo_library,
                        size: 14.sp,
                        color: colorScheme.onSurface.withAlpha(128),
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        '${vehicle.photos.length} fotos',
                        style: GoogleFonts.inter(
                          fontSize: 12.sp,
                          color: colorScheme.onSurface.withAlpha(128),
                        ),
                      ),
                    ],
                  ),
                ],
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
        Icons.directions_car_outlined,
        size: 64.sp,
        color: AppColors.orange500.withAlpha(128),
      ),
    );
  }
}

