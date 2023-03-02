import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:librarycop_frontent/use_cases/jwt_interactor.dart';
import 'package:librarycop_frontent/utils/environment.dart';

import 'auth_widget.dart';
import 'home_widget.dart';

class InitialWidget extends StatefulWidget {
  final Environment env;

  const InitialWidget({super.key, required this.env});

  @override
  State<InitialWidget> createState() => _InitialWidgetState();
}

class _InitialWidgetState extends State<InitialWidget> {
  bool _validSession = false;

  _InitialWidgetState() {
    JWTInteractor().isValid().then((value) {
      print('[_InitialWidgetState._InitialWidgetState()] value: $value');
      _validSession = value;
    });
  }

  Future<bool> _checkSession() async {
    print(
        '[_InitialWidgetState._checkSession()] Before _validSession: $_validSession');
    var result = await JWTInteractor().isValid();
    setState(() {
      _validSession = result;
    });
    print(
        '[_InitialWidgetState._checkSession()] After _validSession: $_validSession');
    return result;
  }

  @override
  Widget build(BuildContext context) {
    var isValid = JWTInteractor().isValid();
    print('[_InitialWidgetState.build(..)] isValid: $isValid');

    return FutureBuilder(
      future: isValid,
      builder: (context, snapshot) {
        return snapshot.hasData && snapshot.data!
            ? HomeWidget(
                title: 'Bókasapp',
                callback: _checkSession,
                env: widget.env,
              )
            : AuthWidget(
                callback: _checkSession,
                env: widget.env,
              );
      },
    );
  }
}
