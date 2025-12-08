import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:revit_mobile/app/di/event_providers.dart';
import 'package:revit_mobile/app/di/group_providers.dart';
import 'package:revit_mobile/src/shared/widgets/text_input.dart';

class ExploreAppBar extends ConsumerStatefulWidget
    implements PreferredSizeWidget {
  const ExploreAppBar({super.key, required this.onIconPressed});

  final VoidCallback onIconPressed;

  @override
  ConsumerState<ExploreAppBar> createState() => _ExploreAppBarState();

  @override
  Size get preferredSize => const Size.fromHeight(65);
}

class _ExploreAppBarState extends ConsumerState<ExploreAppBar> {
  Timer? _debounce;
  final _searchController = TextEditingController();
  bool _isUpdatingFromFilter = false;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    if (_isUpdatingFromFilter) return;

    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      final currentRoute = GoRouterState.of(context).uri.path;
      final isGroupsPage = currentRoute == '/groups';
      final isEventsPage = currentRoute == '/events';
      final searchText = _searchController.text.trim();

      if (isEventsPage) {
        ref
            .read(eventsVMProvider.notifier)
            .setFilters(name: searchText.isEmpty ? null : searchText);
        ref.read(eventsVMProvider.notifier).loadEvents();
      } else if (isGroupsPage) {
        final notifier = ref.read(groupsVMProvider.notifier);
        final currentFilters = ref.read(groupsVMProvider).filters;
        final newFilters = currentFilters.copyWith(
          name: searchText.isEmpty ? null : searchText,
          page: 1,
        );
        notifier.loadGroups(newFilters);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentRoute = GoRouterState.of(context).uri.path;
    final isGroupsPage = currentRoute == '/groups';
    final isEventsPage = currentRoute == '/events';

    if (isEventsPage) {
      final eventFilters = ref.watch(
        eventsVMProvider.select((state) => state.filters.name),
      );
      final currentText = eventFilters ?? '';
      if (_searchController.text != currentText) {
        _isUpdatingFromFilter = true;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            _searchController.text = currentText;
            _isUpdatingFromFilter = false;
          }
        });
      }
    } else if (isGroupsPage) {
      final groupFilters = ref.watch(
        groupsVMProvider.select((state) => state.filters.name),
      );
      final currentText = groupFilters ?? '';
      if (_searchController.text != currentText) {
        _isUpdatingFromFilter = true;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            _searchController.text = currentText;
            _isUpdatingFromFilter = false;
          }
        });
      }
    }

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: TextInput(
          controller: _searchController,
          prefixIcon: IconButton(
            onPressed: widget.onIconPressed,
            icon: const Icon(Icons.filter_alt_outlined),
          ),
          hintText: 'Buscar',
        ),
      ),
    );
  }
}
