import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:revit_mobile/app/router/routes.dart';
import 'package:revit_mobile/app/themes/theme_extension.dart';

class EventTab extends ConsumerWidget {
  const EventTab({super.key, required this.isSelected});

  final bool isSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeExtension = Theme.of(context).extension<AppThemeExtension>();

    return Expanded(
      child: Material(
        child: ElevatedButton(
          onPressed: isSelected ? () => context.pushNamed(Routes.groups) : null,
          style: ElevatedButtonTheme.of(context).style?.copyWith(
            backgroundColor: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.disabled)) {
                return themeExtension?.exploreTabNotSelectedColor;
              }
              return themeExtension?.eventRelatedColor;
            }),
            foregroundColor: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.disabled)) {
                return themeExtension?.onTabDisabledColor;
              }
              return themeExtension?.onEventRelatedColor;
            }),
          ),
          child: Text('Eventos'),
        ),
      ),
    );
  }
}

class GroupTab extends ConsumerWidget {
  const GroupTab({super.key, required this.isSelected});

  final bool isSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeExtension = Theme.of(context).extension<AppThemeExtension>();

    return Expanded(
      child: ElevatedButton(
        onPressed: isSelected ? () => context.pushNamed(Routes.events) : null,
        style: ElevatedButtonTheme.of(context).style?.copyWith(
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return themeExtension?.exploreTabNotSelectedColor;
            }
            return themeExtension?.groupRelatedColor;
          }),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return themeExtension?.onTabDisabledColor;
            }
            return themeExtension?.onGroupRelatedColor;
          }),
        ),
        child: Text('Grupos'),
      ),
    );
  }
}
