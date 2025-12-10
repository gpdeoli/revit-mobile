import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:revit_mobile/app/themes/theme_extension.dart';
import 'package:revit_mobile/src/event/domain/event.dart';
import 'package:revit_mobile/src/event/presentation/events/widgets/event_host_info.dart';
import 'package:revit_mobile/src/event/presentation/events/widgets/event_info_row.dart';
import 'package:revit_mobile/src/event/presentation/events/widgets/event_map.dart';
import 'package:revit_mobile/src/event/presentation/events/widgets/subscriber_badge.dart';

class EventCard extends StatefulWidget {
  const EventCard({
    super.key,
    required this.event,
    required this.isGoing,
    this.onPressed,
    this.onSubscribe,
  });

  final Event event;
  final bool isGoing;
  final VoidCallback? onPressed;
  final Future<void> Function()? onSubscribe;

  @override
  State<EventCard> createState() => _EventCardState();
}

class _EventCardState extends State<EventCard> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final themeExtension = Theme.of(context).extension<AppThemeExtension>();
    final colorScheme = Theme.of(context).colorScheme;
    final friendsAvatars = widget.event.friendsSubscribers
        .map((f) => f.profilePic)
        .toList();

    return Container(
      margin: EdgeInsets.only(bottom: 20.h),
      decoration: BoxDecoration(
        border: Border.all(
          color: Theme.of(context).colorScheme.onSurface.withAlpha(174),
        ),
        borderRadius: BorderRadius.circular(12.r),
        color: Theme.of(context).colorScheme.surface,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Event Image
          Stack(
            alignment: Alignment.topCenter,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(12.r),
                  topRight: Radius.circular(12.r),
                ),
                child: Image.network(
                  widget.event.photo ?? '',
                  height: 200.h,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 200.h,
                    width: double.infinity,
                    color: themeExtension?.eventRelatedColor?.withAlpha(100),
                    child: Icon(
                      Icons.event_outlined,
                      size: 50.r,
                      color: themeExtension?.onEventRelatedColor?.withAlpha(
                        100,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 12.h,
                left: 12.w,
                child: SubscriberBadge(
                  subscriberCount: widget.event.subscriberCount,
                  friendsAvatars: friendsAvatars,
                ),
              ),
            ],
          ),

          Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Event Name
                Text(
                  widget.event.name,
                  style: GoogleFonts.inter(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: colorScheme.onSurface,
                  ),
                ),
                SizedBox(height: 12.h),

                // Host Info (Group or User)
                EventHostInfo(
                  host: widget.event.host,
                  group: widget.event.group,
                ),

                // Date Info
                EventInfoRow(
                  icon: Icons.calendar_today,
                  text: _formatDate(widget.event.date),
                ),

                // Location Info
                EventInfoRow(
                  icon: Icons.location_on,
                  text: widget.event.address.fullAddress,
                  showArrow: true,
                  isExpanded: _isExpanded,
                  onTap: () {
                    setState(() {
                      _isExpanded = !_isExpanded;
                    });
                  },
                ),

                // Map (when expanded)
                if (_isExpanded)
                  EventMap(
                    latitude: widget.event.coordinates.latitude,
                    longitude: widget.event.coordinates.longitude,
                  ),

                SizedBox(height: 16.h),

                // Action Buttons
                Row(
                  children: [
                    if (!widget.isGoing)
                      Expanded(
                        child: ElevatedButton(
                          onPressed: widget.onSubscribe != null
                              ? () async {
                                  await widget.onSubscribe!();
                                }
                              : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: themeExtension?.eventRelatedColor,
                            foregroundColor:
                                themeExtension?.onEventRelatedColor,
                          ),
                          child: Text('Eu vou'),
                        ),
                      ),
                    if (!widget.isGoing) SizedBox(width: 12.w),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: widget.onPressed,
                        child: const Text('Detalhes'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    final brazilianDate = date.subtract(const Duration(hours: 3));

    final months = [
      'jan',
      'fev',
      'mar',
      'abr',
      'mai',
      'jun',
      'jul',
      'ago',
      'set',
      'out',
      'nov',
      'dez',
    ];
    final hour = brazilianDate.hour.toString().padLeft(2, '0');
    final minute = brazilianDate.minute.toString().padLeft(2, '0');
    return '${brazilianDate.day} ${months[brazilianDate.month - 1]}, ${hour}h$minute';
  }
}
