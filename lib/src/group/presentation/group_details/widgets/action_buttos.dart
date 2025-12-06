import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:revit_mobile/app/di/group_providers.dart';
import 'package:revit_mobile/app/themes/theme_extension.dart';
import 'package:revit_mobile/src/group/domain/group.dart';

class ActionButtons extends ConsumerWidget {
  const ActionButtons({super.key, required this.group});
  final Group group;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;
    final themeExtension = Theme.of(context).extension<AppThemeExtension>();
    final isMember = group.memberType != null;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 10.h,
        children: [
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => ref
                  .read(groupDetailsVMProvider(group.id).notifier)
                  .goToMembersPage(context, group.memberType),
              icon: Icon(Icons.group_outlined),
              label: Text('Ver membros'),
            ),
          ),
          if (isMember)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => ref
                    .read(groupDetailsVMProvider(group.id).notifier)
                    .leaveGroup(context),
                icon: Icon(Icons.exit_to_app),
                label: Text('Sair do grupo'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: colorScheme.error,
                  foregroundColor: Colors.white,
                ),
              ),
            )
          else
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: ref
                    .read(groupDetailsVMProvider(group.id).notifier)
                    .joinGroup,
                icon: Icon(Icons.person_add),
                label: Text('Entrar no grupo'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: themeExtension?.groupRelatedColor,
                  foregroundColor: themeExtension?.onGroupRelatedColor,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
