import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:revit_mobile/app/themes/theme_extension.dart';

class EventBannerSection extends StatelessWidget {
  const EventBannerSection({
    super.key,
    required this.photoUrl,
    required this.eventName,
  });

  final String? photoUrl;
  final String eventName;

  @override
  Widget build(BuildContext context) {
    final themeExtension = Theme.of(context).extension<AppThemeExtension>();

    return SliverToBoxAdapter(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          SizedBox(
            height: 300.h,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (photoUrl != null && photoUrl!.isNotEmpty)
                  Image.network(
                    photoUrl!,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: themeExtension?.eventRelatedColor,
                        child: Icon(
                          Icons.event_outlined,
                          size: 80.r,
                          color: themeExtension?.onEventRelatedColor?.withAlpha(
                            150,
                          ),
                        ),
                      );
                    },
                  )
                else
                  Container(
                    color: themeExtension?.eventRelatedColor,
                    child: Icon(
                      Icons.event_outlined,
                      size: 80.r,
                      color: themeExtension?.onEventRelatedColor?.withAlpha(
                        150,
                      ),
                    ),
                  ),
                _ShadowContainer(),
              ],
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
          colors: [Colors.transparent, Colors.black.withAlpha(200)],
        ),
      ),
    );
  }
}
