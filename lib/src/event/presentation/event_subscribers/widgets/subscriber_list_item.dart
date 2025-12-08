import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:revit_mobile/src/event/domain/event_subscriber.dart';
import 'package:revit_mobile/src/group/domain/group.dart';

class SubscriberListItem extends StatelessWidget {
  const SubscriberListItem({
    super.key,
    required this.subscriber,
    required this.currentUserRole,
    required this.onKick,
  });

  final EventSubscriber subscriber;
  final MemberType? currentUserRole;
  final void Function(int) onKick;

  String _roleToString(MemberType? role) {
    if (role == null) return 'Inscrito';
    switch (role) {
      case MemberType.owner:
        return 'Dono';
      case MemberType.admin:
        return 'Admin';
      case MemberType.member:
        return 'Membro';
    }
  }

  bool _canKick(MemberType? targetRole) {
    if (currentUserRole == null) return false;
    if (currentUserRole == MemberType.owner && targetRole != MemberType.owner) {
      return true;
    }
    if (currentUserRole == MemberType.admin &&
        (targetRole == null || targetRole == MemberType.member)) {
      return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final canKick = _canKick(subscriber.role);

    return ListTile(
      contentPadding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
      leading: CircleAvatar(
        radius: 24.r,
        backgroundImage: subscriber.profilePic != null
            ? NetworkImage(subscriber.profilePic!)
            : null,
        child: subscriber.profilePic == null
            ? Icon(Icons.person_outline)
            : null,
      ),
      title: Text(
        subscriber.nickname,
        style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(
        _roleToString(subscriber.role),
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
              onPressed: () => onKick(subscriber.id),
              tooltip: 'Expulsar inscrito',
            )
          : null,
    );
  }
}
