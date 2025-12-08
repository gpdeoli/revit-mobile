import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:revit_mobile/app/di/event_providers.dart';
import 'package:revit_mobile/src/group/domain/group.dart';
import 'package:revit_mobile/src/event/presentation/event_subscribers/widgets/subscriber_list_item.dart';
import 'package:revit_mobile/src/event/presentation/event_subscribers/widgets/subscribers_app_bar.dart';
import 'package:revit_mobile/src/shared/widgets/custom_snackbar.dart';

class EventSubscribersPage extends ConsumerStatefulWidget {
  const EventSubscribersPage({
    super.key,
    required this.eventId,
    required this.currentUserRole,
  });

  final int eventId;
  final MemberType? currentUserRole;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _EventSubscribersPageState();
}

class _EventSubscribersPageState extends ConsumerState<EventSubscribersPage> {
  final listController = ScrollController();

  @override
  void initState() {
    super.initState();

    listController.addListener(() {
      if (listController.position.pixels >=
          listController.position.maxScrollExtent * 0.8) {
        ref
            .read(eventSubscribersVMProvider(widget.eventId).notifier)
            .loadMoreSubscribers();
      }
    });
  }

  void _showDialog(
    BuildContext context,
    String subscriberNickname,
    int subscriberId,
  ) {
    showDialog(
      context: context,
      builder: (ctx) => _KickSubscriberAlertDialog(
        subscriberNickname: subscriberNickname,
        subscriberId: subscriberId,
        eventId: widget.eventId,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final subscribers = ref.watch(
      eventSubscribersVMProvider(
        widget.eventId,
      ).select((state) => state.subscribers),
    );
    final isLoadingMore = ref.watch(
      eventSubscribersVMProvider(
        widget.eventId,
      ).select((state) => state.isLoadingMore),
    );
    final totalPages = ref.watch(
      eventSubscribersVMProvider(
        widget.eventId,
      ).select((state) => state.totalPages),
    );
    final currentPage = ref.watch(
      eventSubscribersVMProvider(
        widget.eventId,
      ).select((state) => state.filters.page),
    );

    final colorScheme = Theme.of(context).colorScheme;

    ref.listen<String?>(
      eventSubscribersVMProvider(
        widget.eventId,
      ).select((state) => state.removeSubscriberErrorMessage),
      (previous, next) {
        if (next != null) {
          CustomSnackbar.show(context, next, isError: true);
        }
      },
    );

    return SafeArea(
      child: Column(
        children: [
          SubscribersAppBar(eventId: widget.eventId),

          Expanded(
            child: ListView.separated(
              controller: listController,
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              itemCount: subscribers.length + 1,
              separatorBuilder: (_, __) => Divider(
                height: 1.h,
                indent: 10.w,
                endIndent: 10.w,
                color: colorScheme.onSurface.withAlpha(64),
              ),
              itemBuilder: (context, index) {
                if (index >= subscribers.length) {
                  if (isLoadingMore) {
                    return Padding(
                      padding: EdgeInsets.all(20.r),
                      child: const Center(child: CircularProgressIndicator()),
                    );
                  }

                  if (totalPages <= currentPage) {
                    return Padding(
                      padding: EdgeInsets.only(top: 20.h, bottom: 10.h),
                      child: const Center(
                        child: Text(
                          "Não há mais inscritos para exibir",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                    );
                  }

                  return const SizedBox.shrink();
                }

                final subscriber = subscribers[index];
                return SubscriberListItem(
                  subscriber: subscriber,
                  currentUserRole: widget.currentUserRole,
                  onKick: (id) => _showDialog(context, subscriber.nickname, id),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _KickSubscriberAlertDialog extends ConsumerWidget {
  const _KickSubscriberAlertDialog({
    required this.subscriberNickname,
    required this.subscriberId,
    required this.eventId,
  });

  final String subscriberNickname;
  final int subscriberId;
  final int eventId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AlertDialog(
      title: const Text('Expulsar Inscrito'),
      content: Text('Tem certeza que deseja expulsar $subscriberNickname?'),
      actions: [
        TextButton(
          child: const Text('Cancelar'),
          onPressed: () => context.pop(),
        ),
        TextButton(
          style: TextButton.styleFrom(
            foregroundColor: Theme.of(context).colorScheme.error,
          ),
          child: const Text('Expulsar'),
          onPressed: () {
            ref
                .read(eventSubscribersVMProvider(eventId).notifier)
                .removeSubscriber(subscriberId);
            context.pop();
          },
        ),
      ],
    );
  }
}
