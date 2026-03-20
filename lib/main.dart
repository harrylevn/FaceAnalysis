import 'package:flutter/material.dart';
import 'package:flutter_app/app/app.dart';
import 'package:flutter_app/app/di/injection.dart';

void main() {
  configureDependencies();
  runApp(const App());
}
