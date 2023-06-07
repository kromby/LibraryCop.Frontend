import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/material.dart';
import 'package:librarycop_frontent/book_widget.dart';
import 'package:librarycop_frontent/use_cases/book_finder_interactor.dart';
import 'package:librarycop_frontent/utils/environment.dart';
import 'package:librarycop_frontent/widget_library/input_field.dart';

import 'entities/book.dart';

class SearchWidget extends StatefulWidget {
  const SearchWidget({super.key, required this.env});

  final Environment env;

  @override
  State<SearchWidget> createState() => _SearchWidgetState();
}

class _SearchWidgetState extends State<SearchWidget> {
  final TextEditingController _searchTextController = TextEditingController();
  final FirebaseAnalytics analytics = FirebaseAnalytics.instance;
  List<Book> _books = List.empty();
  // @override
  // void initState() {
  //   super.initState();
  //   _searchTextController.addListener(search);
  // }

  @override
  void initState() {
    super.initState();
    _searchTextController.addListener(_onTextChanged);
  }

  void _onTextChanged() {
    String value = _searchTextController.text;

    analytics.logSearch(searchTerm: value);

    if (value.length > 1) {
      BookFinderInteractor(env: widget.env).findBooks(value).then((value) {
        setState(() {
          _books = value;
        });
      }).onError((error, stackTrace) {
        _books = List.empty();
      });
    } else {
      setState(() {
        _books = List.empty();
      });
    }
  }

  void _selectedBook(String isbn) {
    analytics.logSelectItem(itemListId: isbn);

    Navigator.of(context).push(MaterialPageRoute(
        builder: (context) => BookWidget(env: widget.env, isbn: isbn)));
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            InputField(
                name: 'Leit eftir titli',
                controller: _searchTextController,
                icon: Icons.search),
            if (_books.isNotEmpty)
              for (var book in _books)
                GestureDetector(
                  onTap: () {
                    _selectedBook(book.isbn);
                  },
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Column(
                            children: [
                              Text(book.detail.title),
                              Text(book.detail.author),
                              Text(book.isbn)
                            ],
                          ),
                          if (book.detail.imageUrl != null)
                            Image.network(book.detail.imageUrl!, height: 100),
                        ],
                      ),
                    ),
                  ),
                ),
          ],
        ),
      ),
    );
  }
}
