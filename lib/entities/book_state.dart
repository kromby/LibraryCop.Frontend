class BookState {
  final int state;
  final String stateName;
  final DateTime lastChanged;
  final String lastChangedBy;

  BookState(
      {required this.state,
      required this.stateName,
      required this.lastChanged,
      required this.lastChangedBy});

  factory BookState.fromJson(Map<String, dynamic> json) {
    int tempState = json['state'] ?? 0;

    return BookState(
        state: tempState,
        stateName: json['stateName'],
        lastChanged: DateTime.parse(json['lastChanged']),
        lastChangedBy: json['lastChangedBy']);
  }
}


  // "state": {
  //   "isbn": "9789979347514",
  //   "state": 1,
  //   "stateName": "Bók er aðgengileg á bókasafninu",
  //   "libraryID": "79dee872-a4e8-4d94-8c9d-4bdcfb0bc639",
  //   "createdBy": "801ad9e5-64a2-4c8d-808e-444ef93363cc",
  //   "created": "2023-04-15T20:06:13.3529894Z",
  //   "lastChanged": "2023-04-15T20:06:13.3529894Z",
  //   "lastChangedBy": "801ad9e5-64a2-4c8d-808e-444ef93363cc"
  // },