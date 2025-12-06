import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:revit_mobile/src/group/presentation/groups/widgets/action_group_button.dart';
import 'package:revit_mobile/src/group/presentation/groups/widgets/group_banner.dart';
import 'package:revit_mobile/src/group/presentation/widgets/group_icon.dart';
import 'package:revit_mobile/src/group/presentation/groups/widgets/total_members_badge.dart';

class GroupCard extends StatelessWidget {
  const GroupCard({
    super.key,
    required this.name,
    required this.bannerUrl,
    required this.mainPhotoUrl,
    required this.isMember,
    required this.onPressed,
    required this.totalMembers,
  });

  final String name;
  final String? bannerUrl;
  final String? mainPhotoUrl;
  final bool isMember;
  final VoidCallback onPressed;
  final int totalMembers;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 1.h),
        margin: EdgeInsets.only(bottom: 40.h),
        child: Stack(
          fit: StackFit.passthrough,
          clipBehavior: Clip.none,
          alignment: Alignment.topCenter,
          children: [
            Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12.r),
                    topRight: Radius.circular(12.r),
                  ),
                  child: GroupBanner(imageUrl: bannerUrl ?? ''),
                ),

                Container(
                  height: 75.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Color(0xFF424445),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(12.r),
                      bottomRight: Radius.circular(12.r),
                    ),
                  ),
                ),
              ],
            ),

            Positioned(
              top: 10.h,
              right: 10.h,
              child: TotalMembersBadge(totalMembers: totalMembers),
            ),

            Positioned(
              top: 100.h,
              child: Text(
                name,
                style: GoogleFonts.inter(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),

            Positioned(
              top: 20.h,
              child: GroupIcon(imageUrl: mainPhotoUrl, size: 40.r),
            ),

            Positioned(
              bottom: -30.h,
              child: ActionGroupButton(
                isMember: isMember,
                onPressed: onPressed,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
