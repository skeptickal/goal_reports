class VerseOfTheDay {
  final String notation;
  final String verse;

  VerseOfTheDay({required this.notation, required this.verse});

  VerseOfTheDay.fromJson(Map<String, dynamic> json)
    : notation = json['notation'],
      verse = json['verse'];
}
