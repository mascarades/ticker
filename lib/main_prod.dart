import 'dart:developer';

import 'package:custom_library/app.dart';
import 'package:custom_library/core/di/locator.dart';
import 'package:custom_library/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  log('Prod mode started');

  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await configureDependencies();

  runApp(const MainApp());
}
