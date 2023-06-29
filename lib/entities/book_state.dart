class BookState {
  final int state;
  final String stateName;
  final DateTime lastChanged;
  final String lastChangedBy;
  final String lastChangedByName;

  BookState(
      {required this.state,
      required this.stateName,
      required this.lastChanged,
      required this.lastChangedBy,
      required this.lastChangedByName});

  factory BookState.fromJson(Map<String, dynamic> json) {
    int tempState = json['state'] ?? 0;

    return BookState(
        state: tempState,
        stateName: json['stateName'],
        lastChanged: DateTime.parse(json['lastChanged']),
        lastChangedBy: json['lastChangedBy'],
        lastChangedByName: json['lastChangedByName']);
  }
}
