import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:goal_reports/client/backend_client.dart';
import 'package:goal_reports/client/headers.dart';
import 'package:goal_reports/features/home/models/passage_request.dart';
import 'package:goal_reports/features/home/models/passage_response.dart';
import 'package:goal_reports/features/home/models/verse_of_the_day_request.dart';
import 'package:goal_reports/features/home/models/verse_of_the_day_response.dart';
import 'package:http/http.dart' as http;

class YouVersionClient {
  final BackendClient _client;

  YouVersionClient({BackendClient? client})
    : _client = client ?? BackendClient();

  static const String _host = 'api.youversion.com';

  Map<String, String> get _headers {
    return DefaultHeaders.copyWith({
      'X-YVP-App-Key': dotenv.env['YVP_APP_KEY'] ?? '',
    });
  }

  Future<VerseOfTheDayResponse>? getVerseOfTheDay(
    VerseOfTheDayRequest request,
  ) async {
    final http.Response response = await _client.get(
      _host,
      '/v1/verse-of-the-days/${request.day}',
      headers: _headers,
      queryParameters: {'language_ranges[]': request.language},
    );
    if (response.statusCode != 200) {
      throw Exception(
        'Verse of the Day HTTP ${response.statusCode}: ${response.body}',
      );
    }
    final Map<String, dynamic> data =
        jsonDecode(response.body) as Map<String, dynamic>;
    return VerseOfTheDayResponse.fromJson(data);
  }

  Future<PassageResponse> getPassage(PassageRequest request) async {
    try {
      final http.Response response = await _client.get(
        _host,
        '/v1/bibles/${request.bibleId}/passages/${request.passageId}',
        headers: _headers,
        queryParameters: {'format': 'text'},
      );
      if (response.statusCode != 200) {
        throw Exception(
          'Passage HTTP ${response.statusCode}: ${response.body}',
        );
      }
      final Map<String, dynamic> data =
          jsonDecode(response.body) as Map<String, dynamic>;
      return PassageResponse.fromJson(data);
    } catch (e) {
      throw Exception('Error fetching passage: $e');
    }
  }
}
