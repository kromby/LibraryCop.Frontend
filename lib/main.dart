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
      //debugShowCheckedModeBanner: false,
      home: InitialWidget(env: Environment()),
      // home: snapshot.hasData && snapshot.data!
      //     ? const HomeWidget(title: 'Bókasapp')
      //     : AuthWidget(callback: _checkSession),
    );

    // return MaterialApp(
    //   title: 'Bókasapp',
    //   theme: ThemeData(
    //     // This is the theme of your application.
    //     //
    //     // Try running your application with "flutter run". You'll see the
    //     // application has a blue toolbar. Then, without quitting the app, try
    //     // changing the primarySwatch below to Colors.green and then invoke
    //     // "hot reload" (press "r" in the console where you ran "flutter run",
    //     // or simply save your changes to "hot reload" in a Flutter IDE).
    //     // Notice that the counter didn't reset back to zero; the application
    //     // is not restarted.
    //     primarySwatch: Colors.blue,
    //   ),
    //   home: isValidSession
    //       ? const HomeWidget(title: 'Bókasapp')
    //       : AuthWidget(callback: _checkSession),
    // );
  }
}
