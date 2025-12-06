import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:revit_mobile/src/group/domain/group.dart';
import 'package:revit_mobile/src/group/domain/group_member.dart';

class MemberListItem extends StatelessWidget {
  const MemberListItem({
    super.key,
    required this.member,
    required this.currentUserRole,
    required this.onKick,
  });

  final GroupMember member;
  final MemberType? currentUserRole;
  final void Function(int) onKick;

  String _roleToString(MemberType role) {
    switch (role) {
      case MemberType.owner:
        return 'Dono';
      case MemberType.admin:
        return 'Admin';
      case MemberType.member:
        return 'Membro';
    }
  }

  bool _canKick(MemberType targetRole) {
    if (currentUserRole == MemberType.owner && targetRole != MemberType.owner) {
      return true;
    }
    if (currentUserRole == MemberType.admin &&
        targetRole == MemberType.member) {
      return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final canKick = _canKick(member.role);

    return ListTile(
      contentPadding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
      leading: CircleAvatar(
        radius: 24.r,
        backgroundImage: member.profilePic != null
            ? NetworkImage(member.profilePic!)
            : null,
        child: member.profilePic == null ? Icon(Icons.person_outline) : null,
      ),
      title: Text(
        member.nickname,
        style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(
        _roleToString(member.role),
        style: textTheme.bodyMedium?.copyWith(
          color: colorScheme.onSurface.withAlpha(179),
        ),
      ),
      trailing: canKick
          ? IconButton(
              icon: Icon(
                Icons.person_remove_outlined,
                color: colorScheme.error.withAlpha(204),
              ),
              onPressed: () => onKick(member.id),
              tooltip: 'Expulsar membro',
            )
          : null,
    );
  }
}
