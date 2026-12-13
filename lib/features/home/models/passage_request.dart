class PassageRequest {
  final int bibleId;
  final String? passageId;

  const PassageRequest({this.passageId, this.bibleId = 3034});

  Map<String, dynamic> toJson() {
    return {'bible_id': bibleId, 'passage_id': passageId};
  }
}
