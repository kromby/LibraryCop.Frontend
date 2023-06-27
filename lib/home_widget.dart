import 'package:basic_utils/basic_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';
import 'package:librarycop_frontent/search_widget.dart';

import 'package:librarycop_frontent/use_cases/jwt_interactor.dart';
import 'package:librarycop_frontent/utils/environment.dart';
import 'package:logger/logger.dart';

import 'book_create_widget.dart';
import 'book_widget.dart';

class HomeWidget extends StatefulWidget {
  const HomeWidget(
      {super.key,
      required this.title,
      required this.callback,
      required this.env});

  final String title;
  final Function callback;
  final Environment env;

  @override
  State<HomeWidget> createState() => _HomeWidgetState();
}

class _HomeWidgetState extends State<HomeWidget> {
  final String _mainText =
      'Ýttu á takkann neðst fyrir miðju til þess að skanna bók';
  final Logger log = Logger();

  void _scanBook(BuildContext context) {
    String isbn = '';

    var primaryColor = Theme.of(context).colorScheme.primary;
    String color = ColorUtils.intToHex(primaryColor.value);
    log.d('color: $color');

    if (widget.env.qrScannerSupported) {
      FlutterBarcodeScanner.scanBarcode(
              color, "Hætta við", true, ScanMode.BARCODE)
          .then((value) => {
                if (value.length == 10 ||
                    (value.length == 13 && value.startsWith('978')))
                  {
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) =>
                            BookWidget(env: widget.env, isbn: value)))
                  }
              });
    } else {
      isbn = '978993594860100';
    }

    if (isbn.isNotEmpty) {
      Navigator.of(context).push(MaterialPageRoute(
          builder: (context) => BookWidget(env: widget.env, isbn: isbn)));
    }
  }

  void _logout() async {
    JWTInteractor().delete();
    widget.callback();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              const SizedBox(height: 10),
              Image.asset(
                'assets/logo.png',
                width: 100,
              ),
              const SizedBox(height: 10),
              Text(_mainText),
              const SizedBox(height: 10),
              SearchWidget(
                env: widget.env,
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _scanBook(context);
        },
        tooltip: 'Skanna bók',
        backgroundColor: Theme.of(context).colorScheme.primary,
        child: const Icon(Icons.qr_code_scanner),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        color: Theme.of(context).colorScheme.primary,
        child: IconTheme(
          data: IconThemeData(color: Theme.of(context).colorScheme.onPrimary),
          child: Row(
            children: [
              // IconButton(
              //   onPressed: () {},
              //   icon: const Icon(Icons.library_books),
              //   tooltip: 'Skoða bókasafn',
              // ),
              IconButton(
                onPressed: () => throw Exception(),
                icon: const Icon(Icons.favorite),
                tooltip: 'Skoða óskalista',
              ),
              const Spacer(),
              IconButton(
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) =>
                          BookCreateWidget(env: widget.env, isbn: '')));
                },
                icon: const Icon(Icons.create),
                tooltip: 'Leita eftir bók',
              ),
              IconButton(
                onPressed: _logout,
                icon: const Icon(Icons.logout),
                tooltip: 'Útskráning',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
