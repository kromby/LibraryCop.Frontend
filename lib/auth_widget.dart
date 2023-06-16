import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';

import 'package:librarycop_frontent/use_cases/authentication_interactor.dart';
import 'package:librarycop_frontent/use_cases/jwt_interactor.dart';
import 'package:librarycop_frontent/utils/environment.dart';
import 'package:librarycop_frontent/widget_library/input_field.dart';
import 'package:logger/logger.dart';

class AuthWidget extends StatefulWidget {
  final Function() callback;
  final Environment env;

  const AuthWidget({super.key, required this.callback, required this.env});

  @override
  State<AuthWidget> createState() => _AuthWidgetState();
}

class _AuthWidgetState extends State<AuthWidget> {
  final TextEditingController _usernameTextController = TextEditingController();
  final TextEditingController _passwordTextController = TextEditingController();
  final Logger log = Logger();
  String textMessage = '';

  onTap() async {
    var username = _usernameTextController.text;

    if (username.length < 3) {
      setState(() {
        textMessage = 'Notendanafn er of stutt.';
      });
      return;
    }

    // if (_passwordTextController.text.length < 3) {
    //   setState(() {
    //     textMessage = 'Lykilorð er of stutt';
    //   });
    // }

    FirebaseAnalytics analytics = FirebaseAnalytics.instance;
    await analytics.logLogin(loginMethod: 'userpass');

    FirebaseCrashlytics crashlytics = FirebaseCrashlytics.instance;

    var interactor = AuthenticationInteractor(
        apiPath: widget.env.apiPath, apiCode: widget.env.apiCode);

    await interactor
        .authenticate(username, _passwordTextController.text)
        .then((jwt) {
      JWTInteractor().save(jwt);
      widget.callback();
    }).onError((error, stackTrace) {
      setState(() {
        textMessage = error.toString().replaceFirst('Exception: ', '');
      });
      crashlytics.recordError(error, stackTrace);
      log.e('error: $error, username: $username');
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          backgroundColor: Theme.of(context).colorScheme.background,
          body: Column(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        const SizedBox(height: 20),
                        Image.asset(
                          'assets/logo.png',
                          width: 100,
                        ),
                        const SizedBox(height: 30),
                        InputField(
                          name: 'Notendanafn',
                          controller: _usernameTextController,
                          icon: Icons.email,
                        ),
                        InputField(
                          name: 'Lykilorð',
                          controller: _passwordTextController,
                          icon: Icons.password,
                          obscureText: true,
                        ),
                        const SizedBox(height: 20),
                        GestureDetector(
                          onTap: () {
                            onTap();
                          },
                          child: Container(
                            height: 50,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.all(10.0),
                                child: Text(
                                  'Innskráning',
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 50),
                        Center(
                            child: Text(
                          textMessage,
                          style: Theme.of(context).textTheme.titleMedium,
                        )),
                      ],
                    ),
                  ),
                ),
              )
            ],
          )),
    );
  }
}
