import 'package:flutter/material.dart';
import 'package:librarycop_frontent/auth_widget.dart';
import 'package:librarycop_frontent/home_widget.dart';
import 'package:librarycop_frontent/use_cases/jwt_interactor.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    bool isValidSession = JWTInteractor().isValid();

    if (!isValidSession) {
      // Navigator.of(context).push(MaterialPageRoute(
      //     builder: (BuildContext context) => const AuthWidget()));
      return MaterialApp(
        title: 'Bókaspp',
        theme: ThemeData(
          // This is the theme of your application.
          //
          // Try running your application with "flutter run". You'll see the
          // application has a blue toolbar. Then, without quitting the app, try
          // changing the primarySwatch below to Colors.green and then invoke
          // "hot reload" (press "r" in the console where you ran "flutter run",
          // or simply save your changes to "hot reload" in a Flutter IDE).
          // Notice that the counter didn't reset back to zero; the application
          // is not restarted.
          primarySwatch: Colors.blue,
        ),
        home: const AuthWidget(),
      );
    }

    return MaterialApp(
      title: 'Bókasapp',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // Try running your application with "flutter run". You'll see the
        // application has a blue toolbar. Then, without quitting the app, try
        // changing the primarySwatch below to Colors.green and then invoke
        // "hot reload" (press "r" in the console where you ran "flutter run",
        // or simply save your changes to "hot reload" in a Flutter IDE).
        // Notice that the counter didn't reset back to zero; the application
        // is not restarted.
        primarySwatch: Colors.blue,
      ),
      home: Scaffold(
        appBar: AppBar(
          // Here we take the value from the MyHomePage object that was created by
          // the App.build method, and use it to set our appbar title.
          title: const Text('Bókasapp'),
          backgroundColor: Colors.orange[400],
        ),
        body: const HomeWidget(title: 'Bókasapp'),
      ),
      //const MyHomePage(title: 'Litli bókavörðurinn'),
    );
  }
}
