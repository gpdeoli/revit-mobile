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
          onPressed: isSelected ? null : () => context.pushNamed(Routes.events),
          style: ElevatedButtonTheme.of(context).style?.copyWith(
            backgroundColor: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.disabled)) {
                return themeExtension?.eventRelatedColor;
              }
              return themeExtension?.exploreTabNotSelectedColor;
            }),
            foregroundColor: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.disabled)) {
                return themeExtension?.onEventRelatedColor;
              }
              return themeExtension?.onTabDisabledColor;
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
        onPressed: isSelected ? null : () => context.pushNamed(Routes.groups),
        style: ElevatedButtonTheme.of(context).style?.copyWith(
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return themeExtension?.groupRelatedColor;
            }
            return themeExtension?.exploreTabNotSelectedColor;
          }),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return themeExtension?.onGroupRelatedColor;
            }
            return themeExtension?.onTabDisabledColor;
          }),
        ),
        child: Text('Grupos'),
      ),
    );
  }
}
