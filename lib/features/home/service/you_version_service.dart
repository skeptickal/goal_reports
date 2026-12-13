import 'package:goal_reports/features/home/client/you_version_client.dart';
import 'package:goal_reports/features/home/models/passage_request.dart';
import 'package:goal_reports/features/home/models/passage_response.dart';
import 'package:goal_reports/features/home/models/verse_of_the_day_request.dart';
import 'package:goal_reports/features/home/models/verse_of_the_day_response.dart';

class YouVersionService {
  final YouVersionClient _client;

  YouVersionService({YouVersionClient? client})
    : _client = client ?? YouVersionClient();

  Future<PassageResponse>? getVerseOfTheDay({required int day}) async {
    final VerseOfTheDayRequest request = VerseOfTheDayRequest(day: day);
    final VerseOfTheDayResponse? response = await _client.getVerseOfTheDay(
      request,
    );
    final PassageRequest passageRequest = PassageRequest(
      passageId: response?.passageId ?? '',
    );

    return _client.getPassage(passageRequest);
  }
}
