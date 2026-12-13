class VerseOfTheDayResponse {
  final int? day;
  final String? passageId;
  final String imageId;

  const VerseOfTheDayResponse({
    this.day,
    this.passageId,
    required this.imageId,
  });

  factory VerseOfTheDayResponse.fromJson(Map<String, dynamic> json) {
    return VerseOfTheDayResponse(
      day: json['day'],
      passageId: json['passage_id'],
      imageId: json['image_id'],
    );
  }
}
