import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:revit_mobile/app/di/event_providers.dart';
import 'package:revit_mobile/app/themes/theme_extension.dart';
import 'package:revit_mobile/src/event/domain/event.dart';
import 'package:revit_mobile/src/group/domain/group.dart';
import 'package:revit_mobile/src/shared/widgets/custom_snackbar.dart';

class EventActionButtons extends ConsumerWidget {
  const EventActionButtons({
    super.key,
    required this.event,
    required this.isGoing,
  });

  final Event event;
  final bool isGoing;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeExtension = Theme.of(context).extension<AppThemeExtension>();
    final eventsState = ref.watch(eventsVMProvider);
    final eventCanceled = eventsState.isEventCanceled(event.id);

    ref.listen<String?>(eventsVMProvider.select((vm) => vm.errorMessage), (
      previous,
      next,
    ) {
      if (next != null && next != previous) {
        CustomSnackbar.show(context, next, isError: true);
      }
    });

    final colorScheme = Theme.of(context).colorScheme;
    final isOwner = event.memberRole == MemberType.owner;
    final canUnsubscribe = isGoing && !isOwner;
    final canCancel = isGoing && isOwner;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 10.h,
        children: [
          if (!isGoing && !eventCanceled)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  ref
                      .read(eventsVMProvider.notifier)
                      .subscribeToEvent(event.id);
                  ref.read(eventsVMProvider.notifier).loadEvents();
                },
                icon: Icon(Icons.check_circle_outline),
                label: Text('Eu vou'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: themeExtension?.eventRelatedColor,
                  foregroundColor: themeExtension?.onEventRelatedColor,
                ),
              ),
            ),
          if (canUnsubscribe && !eventCanceled)
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () async {
                  await ref
                      .read(eventsVMProvider.notifier)
                      .unsubscribeFromEvent(event.id);
                  await ref.read(eventsVMProvider.notifier).loadEvents();
                },
                icon: Icon(Icons.person_remove_outlined),
                label: Text('Desinscrever'),
              ),
            ),
          if (canCancel)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: eventCanceled
                    ? null
                    : () {
                        ref
                            .read(eventsVMProvider.notifier)
                            .cancelEvent(event.id);
                        ref.read(eventsVMProvider.notifier).loadEvents();
                        context.pop();
                      },
                icon: Icon(Icons.cancel_outlined),
                label: Text(
                  eventCanceled ? 'Evento cancelado' : 'Cancelar evento',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: colorScheme.error,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: context.pop,
              icon: Icon(Icons.close),
              label: Text('Fechar'),
            ),
          ),
        ],
      ),
    );
  }
}
