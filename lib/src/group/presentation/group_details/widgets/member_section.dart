import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:revit_mobile/app/di/group_providers.dart';
import 'package:revit_mobile/app/themes/theme_extension.dart';
import 'package:revit_mobile/src/group/domain/group.dart';
import 'package:revit_mobile/src/group/domain/friend_in_group.dart';

class MemberSection extends ConsumerWidget {
  final Group group;

  const MemberSection({super.key, required this.group});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;
    final themeExtension = Theme.of(context).extension<AppThemeExtension>();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Seus amigos no grupo',
                style: GoogleFonts.inter(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w700,
                  color: colorScheme.onSurface,
                ),
              ),
              if (group.friendsInGroup.isNotEmpty)
                TextButton(
                  onPressed: () => ref
                      .read(groupDetailsVMProvider(group.id).notifier)
                      .goToMembersPage(context, group.memberType),
                  child: Text(
                    'Ver todos',
                    style: GoogleFonts.inter(
                      fontSize: 14.sp,
                      color: themeExtension?.groupRelatedColor,
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: 12.h),
          if (group.friendsInGroup.isEmpty)
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: colorScheme.surface,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    color: colorScheme.onSurface.withAlpha(222),
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    'Nenhum amigo neste grupo ainda',
                    style: GoogleFonts.inter(
                      fontSize: 14.sp,
                      color: colorScheme.onSurface.withAlpha(222),
                    ),
                  ),
                ],
              ),
            )
          else
            SizedBox(
              height: 80.h,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: group.friendsInGroup.length,
                itemBuilder: (context, index) {
                  final member = group.friendsInGroup[index];
                  return _AvatarMember(
                    member: member,
                    colorScheme: colorScheme,
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

class _AvatarMember extends StatelessWidget {
  final FriendInGroup member;
  final ColorScheme colorScheme;

  const _AvatarMember({required this.member, required this.colorScheme});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 12.w),
      child: Column(
        children: [
          CircleAvatar(
            radius: 28.r,
            backgroundImage: member.profilePic != null
                ? NetworkImage(member.profilePic!)
                : null,
            backgroundColor: colorScheme.surface,
            child: member.profilePic == null
                ? Icon(
                    Icons.person,
                    size: 28.r,
                    color: colorScheme.onSurface.withAlpha(222),
                  )
                : null,
          ),
          SizedBox(height: 6.h),
          SizedBox(
            width: 60.w,
            child: Text(
              member.nickname,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 12.sp,
                color: colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
