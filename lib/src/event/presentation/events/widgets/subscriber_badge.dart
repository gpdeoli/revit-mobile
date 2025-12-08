import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SubscriberBadge extends StatelessWidget {
  const SubscriberBadge({
    super.key,
    required this.subscriberCount,
    required this.friendsAvatars,
  });

  final int subscriberCount;
  final List<String?> friendsAvatars;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final formattedCount = _formatCount(subscriberCount);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: Colors.black.withAlpha(153),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ...friendsAvatars.take(3).map((avatar) {
            return Container(
              margin: EdgeInsets.only(right: 4.w),
              width: 20.w,
              height: 20.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: colorScheme.onSurface, width: 1.5),
                image: avatar != null
                    ? DecorationImage(
                        image: NetworkImage(avatar),
                        fit: BoxFit.cover,
                      )
                    : null,
              ),
              child: avatar == null
                  ? Icon(Icons.person, size: 12.r, color: colorScheme.onSurface)
                  : null,
            );
          }),
          SizedBox(width: 4.w),
          Text(
            formattedCount == '0' || formattedCount == '1'
                ? 'Nenhum inscrito'
                : '$formattedCount inscritos',
            style: TextStyle(
              color: Colors.white,
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  String _formatCount(int count) {
    if (count < 1000) return count.toString();
    if (count >= 1000000) {
      final value = count / 1000000;
      return '${value.toStringAsFixed(value.truncateToDouble() == value ? 0 : 1)}M';
    }
    final value = count / 1000;
    return '${value.toStringAsFixed(value.truncateToDouble() == value ? 0 : 1)}k';
  }
}
