import 'package:burning_man_app/app/app.dart';
import 'package:flutter/material.dart';
import 'package:burning_man_app/core/services/firebase_service.dart';

void main() async {
  await FirebaseService.initialize();
  runApp(const AppDependencies());
}

