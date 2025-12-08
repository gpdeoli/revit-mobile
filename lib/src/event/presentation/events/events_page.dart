import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:revit_mobile/app/di/event_providers.dart';
import 'package:revit_mobile/app/router/routes.dart';
import 'package:revit_mobile/app/themes/theme_extension.dart';
import 'package:revit_mobile/src/event/presentation/events/widgets/event_card.dart';
import 'package:revit_mobile/src/shared/widgets/custom_snackbar.dart';

class EventsPage extends ConsumerStatefulWidget {
  const EventsPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _EventsPageState();
}

class _EventsPageState extends ConsumerState<EventsPage> {
  final ScrollController _scrollController = ScrollController();

  void _loadMoreEventsWhenScrollsToEnd() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.8) {
      ref.read(eventsVMProvider.notifier).loadMoreEvents();
    }
  }

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      _loadMoreEventsWhenScrollsToEnd();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(eventsVMProvider);
    final themeExtension = Theme.of(context).extension<AppThemeExtension>();

    ref.listen(eventsVMProvider.select((vm) => vm.errorMessage), (
      previousErrMessage,
      nextErrMessage,
    ) {
      if (nextErrMessage != null && nextErrMessage != previousErrMessage) {
        CustomSnackbar.show(context, nextErrMessage, isError: true);
      }
    });

    if (state.isLoading) {
      return Center(
        child: CircularProgressIndicator(
          color: themeExtension?.eventRelatedColor,
        ),
      );
    }

    return Stack(
      children: [
        if (state.events.isEmpty)
          const _EmptyEvents()
        else
          ListView.separated(
            controller: _scrollController,
            padding: EdgeInsets.all(16.r),
            itemCount: state.events.length + 1,
            separatorBuilder: (_, __) => SizedBox(height: 20.h),
            itemBuilder: (context, index) {
              if (index >= state.events.length) {
                if (state.isLoadingMore) {
                  return Padding(
                    padding: EdgeInsets.all(20.r),
                    child: const Center(child: CircularProgressIndicator()),
                  );
                }

                if (state.totalPages == state.filters.page) {
                  return Padding(
                    padding: EdgeInsets.only(top: 20.h, bottom: 10.h),
                    child: const Center(
                      child: Text(
                        "Não há mais eventos para exibir",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                  );
                }

                return const SizedBox.shrink();
              }

              final event = state.events[index];
              return EventCard(
                event: event,
                isGoing: event.memberRole != null,
                onSubscribe: () => ref
                    .read(eventsVMProvider.notifier)
                    .subscribeToEvent(event.id),
                onPressed: () => context.pushNamed(
                  Routes.eventDetails,
                  pathParameters: {'eventId': event.id.toString()},
                  extra: event,
                ),
              );
            },
          ),
        Positioned(
          bottom: 10.h,
          right: 5.w,
          child: FloatingActionButton(
            elevation: 2,
            onPressed: () => context.pushNamed(Routes.createEvent),
            backgroundColor: themeExtension?.eventRelatedColor,
            foregroundColor: themeExtension?.onEventRelatedColor,
            child: const Icon(Icons.add),
          ),
        ),
      ],
    );
  }
}

class _EmptyEvents extends StatelessWidget {
  const _EmptyEvents();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.event_outlined,
            size: 40.r,
            color: colorScheme.onSurface.withAlpha(64),
          ),
          SizedBox(height: 4.h),
          Text(
            "Nenhum evento encontrado",
            style: TextStyle(
              fontSize: 14.sp,
              color: colorScheme.onSurface.withAlpha(64),
            ),
          ),
        ],
      ),
    );
  }
}
