import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:revit_mobile/src/shared/widgets/bottom_nav_bar.dart';

class BaseLayout extends ConsumerWidget {
  const BaseLayout({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(bottomNavigationBar: BottomNavBar(), body: child);
  }
}
