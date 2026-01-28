import 'package:flutter/material.dart';
import 'package:test_project_tentwenty/app.dart';
import 'package:test_project_tentwenty/injection_container.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initLocator();
  runApp(const App());
}