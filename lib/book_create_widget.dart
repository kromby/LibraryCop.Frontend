import 'package:flutter/material.dart';
import 'package:librarycop_frontent/use_cases/book_management_interactor.dart';
import 'package:librarycop_frontent/utils/environment.dart';
import 'package:librarycop_frontent/widget_library/input_field.dart';
import 'package:logger/logger.dart';

import 'book_widget.dart';

class BookCreateWidget extends StatelessWidget {
  final String isbn;
  final Environment env;
  final Logger log = Logger();
  final TextEditingController authorController = TextEditingController();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController publisherController = TextEditingController();
  final TextEditingController yearController = TextEditingController();

  BookCreateWidget({super.key, required this.isbn, required this.env});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Skráðu bókina'),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              InputField(
                name: 'Titill bókar',
                controller: titleController,
                icon: Icons.book,
              ),
              InputField(
                name: 'Höfundur',
                controller: authorController,
                icon: Icons.person,
              ),
              InputField(
                name: 'Útgefandi',
                controller: publisherController,
                icon: Icons.publish,
              ),
              InputField(
                name: 'Útgáfuár',
                controller: yearController,
                icon: Icons.calendar_month,
                textInputType: TextInputType.number,
              ),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  child: Center(
                    child: TextButton(
                      onPressed: () {
                        // Retrieve the entered values
                        final String title = titleController.text;
                        final String author = authorController.text;
                        final String publisher = publisherController.text;
                        final int year = int.tryParse(yearController.text) ?? 0;

                        if (year != 0) {
                          // Do something with the entered values
                          log.d('Author: $author');
                          log.d('Title: $title');
                          log.d('Publisher: $publisher');
                          log.d('Published Year: $year');

                          BookManagementInteractor(env: env)
                              .saveBook(isbn, title, author, publisher, year)
                              .then((value) {
                            log.d(value);

                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) =>
                                    BookWidget(env: env, isbn: value)));
                          });
                        }
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: Text(
                          'Vista',
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onPrimary,
                            fontSize: 25,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
