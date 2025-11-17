import 'package:flutter/material.dart';
import 'package:revit_mobile/app/di/service_locator.dart';
import 'package:revit_mobile/app/themes/themes.dart';

void main() {
  setupServices();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Revit',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(Object context) {
    return Scaffold(
      body: Center(child: Text(const String.fromEnvironment('SERVER_HOST'))),
    );
  }
}
