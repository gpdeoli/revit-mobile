import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InfoCards extends StatelessWidget {
  final int totalMembers;
  final String createdAt;

  const InfoCards({
    super.key,
    required this.totalMembers,
    required this.createdAt,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        children: [
          Expanded(
            child: _InfoCard(
              icon: Icons.people,
              value: _formatMembers(totalMembers),
              label: 'Membros',
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: _InfoCard(
              icon: Icons.calendar_today,
              value: _formatDate(createdAt),
              label: 'Criado em',
            ),
          ),
        ],
      ),
    );
  }

  String _formatMembers(int value) {
    if (value < 1000) return value.toString();

    if (value >= 1000000) {
      double newValue = value / 1000000;
      return "${newValue.toStringAsFixed(newValue.truncateToDouble() == newValue ? 0 : 1)}M";
    }

    double newValue = value / 1000;
    return "${newValue.toStringAsFixed(newValue.truncateToDouble() == newValue ? 0 : 1)}K";
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      final months = [
        'Jan',
        'Fev',
        'Mar',
        'Abr',
        'Mai',
        'Jun',
        'Jul',
        'Ago',
        'Set',
        'Out',
        'Nov',
        'Dez',
      ];
      return '${date.day} ${months[date.month - 1]}';
    } catch (e) {
      return 'N/A';
    }
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _InfoCard({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final typography = Theme.of(context).textTheme;

    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(13),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, size: 24.sp, color: colorScheme.primary),
          SizedBox(height: 8.h),
          Text(value, style: typography.titleLarge),
          SizedBox(height: 4.h),
          Text(
            label,
            style: typography.labelSmall?.copyWith(
              color: colorScheme.onSurface.withAlpha(153),
            ),
          ),
        ],
      ),
    );
  }
}
