import 'package:flutter/material.dart';

class TrendingWidget extends StatelessWidget {
  final String isbn;

  const TrendingWidget({required this.isbn, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Vinsælt núna', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 20),
        Row(
          children: [
            const SizedBox(width: 10),
            SizedBox(
              width: 110,
              child: Image.network(
                  'https://www.boksala.is/wp-content/uploads/2017/10/9789979335207-754x800.jpg',
                  height: 100,
                  alignment: Alignment.centerLeft),
            ),
            const SizedBox(width: 10),
            Column(
              children: [
                Text(
                  'Tölvuskrýmslið',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const Text('Sigrún Eldjárn'),
                const Text('Lánuð 5 sinnum síðustu 7 daga'),
                const Text('Skoðuð 32 sinnum síðustu 7 daga'),
              ],
            ),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            const SizedBox(width: 10),
            SizedBox(
              width: 110,
              child: Image.network(
                  'https://www.boksala.is/wp-content/uploads/2017/10/9789979332817.jpg',
                  height: 100,
                  alignment: Alignment.centerLeft),
            ),
            const SizedBox(width: 10),
            Column(
              children: [
                Text('Sá hlær best...! sagði pabbi',
                    style: Theme.of(context).textTheme.titleLarge),
                const Text('Bergström, Gunilla'),
                const Text('Lánuð 3 sinnum síðustu 7 daga'),
                const Text('Skoðuð 18 sinnum síðustu 7 daga'),
              ],
            ),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            const SizedBox(width: 10),
            SizedBox(
              width: 110,
              child: Image.network(
                  'https://www.boksala.is/wp-content/uploads/2020/07/9789979224136.jpg',
                  height: 100,
                  alignment: Alignment.centerLeft),
            ),
            const SizedBox(width: 10),
            Column(
              children: [
                Text('Allir eru með rass',
                    style: Theme.of(context).textTheme.titleLarge),
                const Text('Fiske, Anna'),
                const Text('Lánuð 2 sinnum síðustu 7 daga'),
                const Text('Skoðuð 14 sinnum síðustu 7 daga'),
              ],
            ),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            const SizedBox(width: 10),
            SizedBox(
              width: 110,
              child: Image.network(
                  'https://www.boksala.is/wp-content/uploads/2020/10/9789935516060.jpg',
                  height: 100,
                  alignment: Alignment.centerLeft),
            ),
            const SizedBox(width: 10),
            Column(
              children: [
                Text('Vertu þú!', style: Theme.of(context).textTheme.titleLarge),
                const Text('Ingileif Friðriksdóttir'),
                const Text('Lánuð 2 sinnum síðustu 7 daga'),
                const Text('Skoðuð 10 sinnum síðustu 7 daga'),
              ],
            ),
          ],
        ),
        const SizedBox(height: 150),
      ],
    );
  }
}

// class _BookWidgetState extends State<BookWidget> {
//   _BookWidgetState();

//   @override
//   Widget build(BuildContext context) {
//   }

//   Widget getBookInfo(String isbn) {
//     ISBNLookupInteractor interactor = ISBNLookupInteractor(isbn: isbn);
//     var book = interactor.getBookInformation();

//     return FutureBuilder<Book>(
//         future: book,
//         builder: (context, snapshot) {
//           if (snapshot.hasData) {
//             return Column(
//               children: [
//                 // const Divider(),
//                 if (snapshot.data!.title != '')
//                   BookInfoWidget(book: snapshot.data!, saved: _saved)
//                 else
//                   Text('Bók $isbn fannst ekki!',
//                       style: Theme.of(context).textTheme.headline5),
//                 const SizedBox(height: 15),
//                 if (snapshot.data!.title != '')
//                   Padding(
//                     padding: const EdgeInsets.all(20.0),
//                     child: Container(
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(30),
//                         color:
//                             _saved ? Colors.amber[600] : Colors.blueGrey[800],
//                       ),
//                       child: Center(
//                         child: TextButton(
//                           onPressed: _onPressed,
//                           child: Padding(
//                             padding: const EdgeInsets.all(10.0),
//                             child: Text(
//                               buttonText,
//                               style: const TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 30,
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//               ],
//             );
//           } else if (snapshot.hasError) {
//             return Text('${snapshot.error}');
//           }

//           // By default, show a loading spinner.
//           return const CircularProgressIndicator();
//         });
//   }

//   void _onPressed() {
//     setState(() {
//       _saved = _saved ? false : true;
//       buttonText = _saved ? 'Skila bók' : 'Taka bók';
//     });
//   }
// }
