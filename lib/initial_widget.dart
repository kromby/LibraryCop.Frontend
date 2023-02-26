import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:librarycop_frontent/use_cases/jwt_interactor.dart';

import 'auth_widget.dart';
import 'home_widget.dart';

class InitialWidget extends StatefulWidget {
  const InitialWidget({super.key});

  @override
  State<InitialWidget> createState() => _InitialWidgetState();
}

class _InitialWidgetState extends State<InitialWidget> {
  bool _validSession = false;

  _InitialWidgetState() {
    JWTInteractor().isValid().then((value) {
      _validSession = value;
    });
  }

  void _checkSession() async {
    print(
        '[_InitialWidgetState._checkSession()] Before _validSession: $_validSession');
    var result = await JWTInteractor().isValid();
    setState(() {
      _validSession = result;
    });
    print(
        '[_InitialWidgetState._checkSession()] After _validSession: $_validSession');
  }

  @override
  Widget build(BuildContext context) {
    return _validSession
        ? HomeWidget(
            title: 'Bókasapp',
            callback: _checkSession,
          )
        : AuthWidget(callback: _checkSession);
  }
}
