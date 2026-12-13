class VerseOfTheDayRequest {
  final int? day;
  final int bibleId;
  final String language;

  const VerseOfTheDayRequest({
    this.day,
    this.bibleId = 3034,
    this.language = 'en',
  });

  Map<String, dynamic> toJson() {
    return {'day': day, 'bible_id': bibleId, 'language': language};
  }
}
