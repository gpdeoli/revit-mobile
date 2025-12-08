import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:revit_mobile/app/themes/theme_extension.dart';

class GroupIcon extends StatelessWidget {
  const GroupIcon({super.key, required this.imageUrl, this.size = 40.0});

  final String? imageUrl;
  final double size;

  @override
  Widget build(BuildContext context) {
    final themeExtension = Theme.of(context).extension<AppThemeExtension>();

    return Material(
      elevation: 0.r,
      shadowColor: Colors.transparent,
      borderRadius: BorderRadius.circular(size),
      child: CircleAvatar(
        backgroundColor: themeExtension?.groupRelatedColor?.withAlpha(150),
        radius: size,
        backgroundImage: (imageUrl != null && imageUrl!.isNotEmpty)
            ? NetworkImage(imageUrl!)
            : null,
        child: (imageUrl == null || imageUrl!.isEmpty)
            ? Icon(Icons.group, size: size - (size * 0.35))
            : null,
      ),
    );
  }
}
