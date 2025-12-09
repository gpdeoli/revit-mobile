import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:revit_mobile/app/router/routes.dart';
import 'package:revit_mobile/app/themes/colors.dart';
import 'package:revit_mobile/src/vehicle/domain/vehicle.dart';

class VehicleCard extends StatelessWidget {
  const VehicleCard({
    super.key,
    required this.vehicle,
  });

  final Vehicle vehicle;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return InkWell(
      onTap: () => context.pushNamed(
        Routes.vehicleDetails,
        pathParameters: {'vehicleId': vehicle.id.toString()},
      ),
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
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
          // Vehicle Image
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.r),
              topRight: Radius.circular(16.r),
            ),
            child: Container(
              height: 180.h,
              width: double.infinity,
              color: AppColors.orange500.withAlpha(26),
              child: vehicle.mainPhotoUrl != null
                  ? Image.network(
                      vehicle.mainPhotoUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          _buildDefaultVehicleIcon(),
                    )
                  : _buildDefaultVehicleIcon(),
            ),
          ),
          // Vehicle Info
          Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Nickname
                Row(
                  children: [
                    Icon(
                      Icons.label_outline,
                      size: 18.sp,
                      color: colorScheme.primary,
                    ),
                    SizedBox(width: 6.w),
                    Expanded(
                      child: Text(
                        vehicle.nickname,
                        style: GoogleFonts.inter(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w600,
                          color: colorScheme.onSurface,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12.h),
                // Brand and Model
                Row(
                  children: [
                    Icon(
                      Icons.directions_car,
                      size: 16.sp,
                      color: colorScheme.onSurface.withAlpha(153),
                    ),
                    SizedBox(width: 6.w),
                    Expanded(
                      child: Text(
                        '${vehicle.brand} ${vehicle.model}',
                        style: GoogleFonts.inter(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                          color: colorScheme.onSurface,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                // Year and Version
                Row(
                  children: [
                    _InfoChip(
                      icon: Icons.calendar_today,
                      label: '${vehicle.year}',
                    ),
                    if (vehicle.version != null && vehicle.version!.isNotEmpty) ...[
                      SizedBox(width: 8.w),
                      _InfoChip(
                        icon: Icons.info_outline,
                        label: vehicle.version!,
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
      ),
    );
  }

  Widget _buildDefaultVehicleIcon() {
    return Center(
      child: Icon(
        Icons.directions_car_outlined,
        size: 64.sp,
        color: AppColors.orange500.withAlpha(128),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: colorScheme.primary.withAlpha(26),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 14.sp,
            color: colorScheme.primary,
          ),
          SizedBox(width: 4.w),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
              color: colorScheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}

