import 'package:flutter/material.dart';
import 'package:librarycop_frontent/auth_widget.dart';
import 'package:librarycop_frontent/home_widget.dart';
import 'package:librarycop_frontent/initial_widget.dart';
import 'package:librarycop_frontent/use_cases/jwt_interactor.dart';
import 'package:librarycop_frontent/utils/environment.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // Future<bool> _checkSession() async {
  //   return JWTInteractor().isValid();
  // }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    // Future<bool> result = _checkSession();

    return MaterialApp(
      title: 'Bókasapp',
      theme: ThemeData(
          // primarySwatch: Colors.deepOrange,
          colorScheme: const ColorScheme(
              primary: Colors.deepOrange,
              secondary: Colors.deepPurple,
              brightness: Brightness.light,
              background: Colors.white,
              error: Colors.deepOrange,
              onBackground: Colors.black,
              onError: Colors.white,
              onPrimary: Colors.white,
              onSecondary: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black)),
      //debugShowCheckedModeBanner: false,
      home: InitialWidget(env: Environment()),
      // home: snapshot.hasData && snapshot.data!
      //     ? const HomeWidget(title: 'Bókasapp')
      //     : AuthWidget(callback: _checkSession),
    );
  }
}
