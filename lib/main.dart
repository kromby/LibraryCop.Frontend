import 'dart:ui';

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';

import 'package:librarycop_frontent/initial_widget.dart';
import 'package:librarycop_frontent/utils/environment.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  FlutterError.onError = (errorDetails) {
    FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
  };
  // Pass all uncaught asynchronous errors that aren't handled by the Flutter framework to Crashlytics
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };

  FirebaseAnalytics analytics = FirebaseAnalytics.instance;
  analytics.logAppOpen();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bókasapp',
      theme: ThemeData(
          colorScheme: const ColorScheme(
              primary: Colors.deepOrange,
              onPrimary: Colors.white,
              secondary: Colors.blueGrey,
              onSecondary: Colors.white,
              brightness: Brightness.light,
              background: Colors.white,
              onBackground: Colors.black,
              error: Colors.deepOrange,
              onError: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black)),
      debugShowCheckedModeBanner: false,
      home: InitialWidget(env: Environment()),
    );
  }
}
