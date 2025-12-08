import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:revit_mobile/app/di/event_providers.dart';
import 'package:revit_mobile/src/shared/widgets/text_input.dart';

class SubscribersAppBar extends ConsumerWidget {
  const SubscribersAppBar({super.key, required int eventId})
    : _eventId = eventId;

  final int _eventId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      child: Padding(
        padding: EdgeInsets.fromLTRB(4.w, 8.h, 16.w, 8.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => context.pop(),
            ),
            Expanded(
              child: TextInput(
                onValueChanged: ref
                    .read(eventSubscribersVMProvider(_eventId).notifier)
                    .setNicknameFilter,
                prefixIcon: Icon(
                  Icons.search,
                  color: Theme.of(context).colorScheme.onSurface.withAlpha(150),
                ),
                hintText: 'Buscar por nome de usuário',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
