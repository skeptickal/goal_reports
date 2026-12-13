class PassageResponse {
  final String? passageId;
  final String? content;
  final String? reference;
  PassageResponse({this.content, this.passageId, this.reference});

  factory PassageResponse.fromJson(Map<String, dynamic> json) {
    return PassageResponse(
      content: json['content'] as String?,
      passageId: json['id'] as String?,
      reference: json['reference'] as String?,
    );
  }
}
