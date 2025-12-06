import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:revit_mobile/app/themes/theme_extension.dart';
import 'package:revit_mobile/src/group/presentation/widgets/group_icon.dart';

class BannerSection extends StatelessWidget {
  const BannerSection({
    super.key,
    required this.bannerImageUrl,
    required this.mainPhotoUrl,
  });

  final String? bannerImageUrl;
  final String? mainPhotoUrl;

  @override
  Widget build(BuildContext context) {
    final themeExtension = Theme.of(context).extension<AppThemeExtension>();

    return SliverToBoxAdapter(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          SizedBox(
            height: 250.h,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(
                  bannerImageUrl ?? '',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(color: themeExtension?.groupRelatedColor);
                  },
                ),
                _ShadowContainer(),
              ],
            ),
          ),
          Positioned(
            bottom: -40.h,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    width: 4.w,
                  ),
                ),
                child: GroupIcon(imageUrl: mainPhotoUrl, size: 70.r),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ShadowContainer extends StatelessWidget {
  const _ShadowContainer();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.transparent, Colors.black.withAlpha(180)],
        ),
      ),
    );
  }
}
