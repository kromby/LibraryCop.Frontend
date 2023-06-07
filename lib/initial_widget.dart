import 'package:flutter/material.dart';

import 'package:librarycop_frontent/use_cases/jwt_interactor.dart';
import 'package:librarycop_frontent/utils/environment.dart';
import 'package:logger/logger.dart';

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
  final Logger log = Logger();

  _InitialWidgetState() {
    JWTInteractor().isValid().then((value) {
      log.d('JWT is valid: $value');
      _validSession = value;
    });
  }

  Future<bool> _checkSession() async {
    log.d('Before _validSession: $_validSession');
    var result = await JWTInteractor().isValid();
    setState(() {
      _validSession = result;
    });
    log.d('After _validSession: $_validSession');
    return result;
  }

  @override
  Widget build(BuildContext context) {
    var isValid = JWTInteractor().isValid();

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
