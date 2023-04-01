import 'package:flutter/material.dart';

import 'package:librarycop_frontent/initial_widget.dart';
import 'package:librarycop_frontent/utils/environment.dart';

void main() {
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
      //debugShowCheckedModeBanner: false,
      home: InitialWidget(env: Environment()),
    );
  }
}
