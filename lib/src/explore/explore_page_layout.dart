import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:revit_mobile/src/event/presentation/events/widgets/event_filters_bottom_sheet.dart';
import 'package:revit_mobile/src/explore/widgets/app_bar.dart';
import 'package:revit_mobile/src/explore/widgets/tabs.dart';
import 'package:revit_mobile/src/group/presentation/groups/widgets/group_filters_bottom_sheet.dart';

class ExplorePageLayout extends ConsumerWidget {
  const ExplorePageLayout({super.key, required this.child});

  final Widget child;

  void _showFiltersBottomSheet(BuildContext context, bool isEventsPage) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => isEventsPage
          ? const EventFiltersBottomSheet()
          : const GroupFiltersBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentRoute = GoRouterState.of(context).uri.path;
    final isGroupsPage = currentRoute == '/groups';
    final isEventsPage = currentRoute == '/events';

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        children: [
          ExploreAppBar(
            onIconPressed: () => _showFiltersBottomSheet(context, isEventsPage),
          ),
          SizedBox(height: 18.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GroupTab(isSelected: isGroupsPage),
                SizedBox(width: 12.w),
                EventTab(isSelected: isEventsPage),
              ],
            ),
          ),
          SizedBox(height: 12.h),
          Expanded(child: child),
          SizedBox(height: 8.h),
        ],
      ),
    );
  }
}
