import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:revit_mobile/src/event/domain/event.dart';

class EventInfoSection extends StatelessWidget {
  const EventInfoSection({super.key, required this.event});

  final Event event;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        children: [
          Expanded(
            child: _InfoCard(
              icon: Icons.calendar_today,
              title: 'Data',
              value: _formatDate(event.date),
              colorScheme: colorScheme,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: _InfoCard(
              icon: Icons.people,
              title: 'Inscritos',
              value: '${event.subscriberCount}',
              colorScheme: colorScheme,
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
    return '${brazilianDate.day} ${months[brazilianDate.month - 1]}\n${hour}h$minute';
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.colorScheme,
  });

  final IconData icon;
  final String title;
  final String value;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: colorScheme.onSurface.withAlpha(51)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 24.r, color: colorScheme.onSurface.withAlpha(204)),
          SizedBox(height: 8.h),
          Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 12.sp,
              color: colorScheme.onSurface.withAlpha(153),
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            value,
            style: GoogleFonts.inter(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
