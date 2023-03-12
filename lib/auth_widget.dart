import 'package:flutter/material.dart';
import 'package:librarycop_frontent/use_cases/authentication_interactor.dart';
import 'package:librarycop_frontent/use_cases/jwt_interactor.dart';
import 'package:librarycop_frontent/utils/environment.dart';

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
  String textMessage = '';

  onTap() async {
    var username = _usernameTextController.text;
    print('[_AuthWidgetState.onTap()] username: $username');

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

    var interactor = const AuthenticationInteractor(
        apiPath: 'https://func-librarycop.azurewebsites.net/api',
        apiCode: 'Wb9ypCEzEOF0oHhyU51OVP4lmbqd6hkN-GAihyOzvCwZAzFu4GmSWw==');

    await interactor
        .authenticate(username, _passwordTextController.text)
        .then((jwt) {
      JWTInteractor().save(jwt);
      widget.callback();
    }).onError((error, stackTrace) {
      setState(() {
        textMessage = error.toString();
      });
      print('[_AuthWidgetState.onTap()] error: $error, username: $username');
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
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.background,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 50),
                          Text(
                            'Notendanafn',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          const SizedBox(height: 10),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            child: TextField(
                              controller: _usernameTextController,
                              style: Theme.of(context).textTheme.titleMedium,
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                prefixIcon: Icon(
                                  Icons.email,
                                  color:
                                      Theme.of(context).colorScheme.onPrimary,
                                ),
                                hintText: 'Notendanafn',
                                hintStyle: TextStyle(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onPrimary),
                              ),
                            ),
                          ),
                          const SizedBox(height: 30),
                          Text(
                            'Lykilorð',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          const SizedBox(height: 15),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            child: TextField(
                              controller: _passwordTextController,
                              style: Theme.of(context).textTheme.titleMedium,
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                prefixIcon: Icon(
                                  Icons.lock,
                                  color:
                                      Theme.of(context).colorScheme.onPrimary,
                                ),
                                hintText: 'Lykilorð',
                                hintStyle: TextStyle(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onPrimary),
                              ),
                              obscureText: true,
                            ),
                          ),
                          const SizedBox(height: 50),
                          GestureDetector(
                            onTap: () {
                              onTap();
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                color: Theme.of(context).colorScheme.primary,
                              ),
                              child: Center(
                                child: Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: Text(
                                    'Innskráning',
                                    style:
                                        Theme.of(context).textTheme.titleLarge,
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
                ),
              )
            ],
          )),
    );
  }
}
