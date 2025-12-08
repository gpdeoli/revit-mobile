import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:revit_mobile/app/di/event_providers.dart';
import 'package:revit_mobile/app/router/routes.dart';
import 'package:revit_mobile/app/themes/theme_extension.dart';
import 'package:revit_mobile/src/event/domain/event.dart';
import 'package:revit_mobile/src/event/presentation/event_details/widgets/event_details_app_bar.dart';
import 'package:revit_mobile/src/event/presentation/event_details/widgets/event_banner_section.dart';
import 'package:revit_mobile/src/event/presentation/event_details/widgets/event_info_section.dart';
import 'package:revit_mobile/src/event/presentation/event_details/widgets/event_action_buttons.dart';
import 'package:revit_mobile/src/event/presentation/events/widgets/event_host_info.dart';
import 'package:revit_mobile/src/event/presentation/events/widgets/event_map.dart';
import 'package:revit_mobile/src/event/presentation/events/widgets/subscriber_badge.dart';

class EventDetailsPage extends ConsumerWidget {
  const EventDetailsPage({super.key, required this.event});

  final Event event;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeExtension = Theme.of(context).extension<AppThemeExtension>();
    final colorScheme = Theme.of(context).colorScheme;
    final eventsState = ref.watch(eventsVMProvider);
    final eventCanceled = eventsState.isEventCanceled(event.id);

    return SafeArea(
      child: Stack(
        children: [
          CustomScrollView(
            slivers: [
              EventBannerSection(photoUrl: event.photo, eventName: event.name),
              SliverToBoxAdapter(
                child: _buildContent(
                  context,
                  event,
                  themeExtension,
                  colorScheme,
                  eventCanceled,
                ),
              ),
            ],
          ),
          EventDetailsAppBar(),
        ],
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    Event event,
    AppThemeExtension? themeExtension,
    ColorScheme colorScheme,
    bool eventCanceled,
  ) {
    final friendsAvatars = event.friendsSubscribers
        .map((f) => f.profilePic)
        .toList();

    return Padding(
      padding: EdgeInsets.only(top: 50.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Event Name
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Text(
              event.name,
              style: GoogleFonts.inter(
                fontSize: 28.sp,
                fontWeight: FontWeight.w700,
                color: colorScheme.onSurface,
              ),
            ),
          ),
          SizedBox(height: 24.h),

          // Event Info Cards
          EventInfoSection(event: event),
          SizedBox(height: 24.h),

          // Host Info
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: EventHostInfo(host: event.host, group: event.group),
          ),
          SizedBox(height: 24.h),

          // Description
          _buildDescription(context, event, colorScheme),
          SizedBox(height: 24.h),

          // Location Section
          _buildLocationSection(context, event, colorScheme),
          SizedBox(height: 24.h),

          // Subscribers Section
          if (event.subscriberCount > 0 || friendsAvatars.isNotEmpty)
            _buildSubscribersSection(
              context,
              event,
              friendsAvatars,
              colorScheme,
              eventCanceled,
            ),
          SizedBox(height: 24.h),

          // Action Buttons
          EventActionButtons(event: event, isGoing: event.memberRole != null),
          SizedBox(height: 32.h),
        ],
      ),
    );
  }

  Widget _buildDescription(
    BuildContext context,
    Event event,
    ColorScheme colorScheme,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Sobre o evento',
            style: GoogleFonts.inter(
              fontSize: 20.sp,
              fontWeight: FontWeight.w700,
              color: colorScheme.onSurface,
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            event.description,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              height: 1.5,
              color: colorScheme.onSurface.withAlpha(204),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLocationSection(
    BuildContext context,
    Event event,
    ColorScheme colorScheme,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Localização',
            style: GoogleFonts.inter(
              fontSize: 20.sp,
              fontWeight: FontWeight.w700,
              color: colorScheme.onSurface,
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            event.address.fullAddress,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurface.withAlpha(204),
            ),
          ),
          SizedBox(height: 16.h),
          EventMap(
            latitude: event.coordinates.latitude,
            longitude: event.coordinates.longitude,
          ),
        ],
      ),
    );
  }

  Widget _buildSubscribersSection(
    BuildContext context,
    Event event,
    List<String?> friendsAvatars,
    ColorScheme colorScheme,
    bool eventCanceled,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Inscritos',
                style: GoogleFonts.inter(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w700,
                  color: colorScheme.onSurface,
                ),
              ),
              TextButton(
                onPressed: eventCanceled
                    ? null
                    : () => context.pushNamed(
                          Routes.eventSubscribers,
                          pathParameters: {'eventId': event.id.toString()},
                          extra: event.memberRole,
                        ),
                child: const Text('Ver todos'),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          SubscriberBadge(
            subscriberCount: event.subscriberCount,
            friendsAvatars: friendsAvatars,
          ),
        ],
      ),
    );
  }
}
