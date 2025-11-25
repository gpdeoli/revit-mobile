import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RegisterRootPage extends StatelessWidget {
  const RegisterRootPage({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: context.pop,
        ),
      ),
      body: SafeArea(child: child),
    );
  }
}
