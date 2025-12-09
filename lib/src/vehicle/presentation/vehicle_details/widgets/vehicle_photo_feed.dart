import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:revit_mobile/app/themes/colors.dart';
import 'package:revit_mobile/src/vehicle/domain/vehicle_photo.dart';

class VehiclePhotoFeed extends StatelessWidget {
  const VehiclePhotoFeed({super.key, required this.photos});

  final List<VehiclePhoto> photos;

  @override
  Widget build(BuildContext context) {
    if (photos.isEmpty) {
      return SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 32.h),
          child: Center(
            child: Column(
              children: [
                Icon(
                  Icons.photo_library_outlined,
                  size: 64.sp,
                  color: Theme.of(context).colorScheme.onSurface.withAlpha(77),
                ),
                SizedBox(height: 16.h),
                Text(
                  'Nenhuma foto adicionada',
                  style: GoogleFonts.inter(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withAlpha(153),
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  'Adicione fotos para compartilhar seu veículo',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 14.sp,
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withAlpha(128),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      sliver: SliverGrid(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 8.w,
          mainAxisSpacing: 8.h,
          childAspectRatio: 1,
        ),
        delegate: SliverChildBuilderDelegate((context, index) {
          final photo = photos[index];
          return _PhotoItem(photo: photo);
        }, childCount: photos.length),
      ),
    );
  }
}

class _PhotoItem extends StatelessWidget {
  const _PhotoItem({required this.photo});

  final VehiclePhoto photo;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        color: AppColors.orange500.withAlpha(26),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12.r),
        child: Image.network(
          photo.url,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Container(
            color: AppColors.orange500.withAlpha(26),
            child: Icon(
              Icons.broken_image_outlined,
              color: AppColors.orange500.withAlpha(128),
            ),
          ),
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return Container(
              color: AppColors.orange500.withAlpha(26),
              child: Center(
                child: CircularProgressIndicator(
                  value: loadingProgress.expectedTotalBytes != null
                      ? loadingProgress.cumulativeBytesLoaded /
                            loadingProgress.expectedTotalBytes!
                      : null,
                  strokeWidth: 2,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
