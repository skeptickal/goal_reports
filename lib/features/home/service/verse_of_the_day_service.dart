import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:goal_reports/client/backend_client.dart';
import 'package:material_ui/material_ui.dart';

class VerseOfTheDayService {
  final BackendClient _client;

  VerseOfTheDayService({BackendClient? client})
    : _client = client ?? BackendClient();

  Future<Map<String, dynamic>> getVerseOfTheDay() async {
    try {
      final response = await _client.get(
        'api.youversion.com',
        '/v1/verse-of-the-days/1',
        headers: _getHeaders(),
        queryParameters: {'language_ranges[]': 'en'},
      );
      final Map<String, dynamic> data;
      if (response.statusCode == 200) {
        data = jsonDecode(response.body) as Map<String, dynamic>;
        print('Jackson $data');
      } else {
        throw Exception(
          'HTTP: ${response.statusCode} - ${response.reasonPhrase}',
        );
      }
      final String passageId = data['passage_id'];
      final passageResponse = await _client.get(
        'api.youversion.com',
        '/v1/bibles/3034/passages/$passageId',
        headers: _getHeaders(),
        queryParameters: {'format': 'text'},
      );
      if (passageResponse.statusCode != 200) {
        throw Exception(
          'Passage HTTP ${passageResponse.statusCode}: ${passageResponse.body}',
        );
      }
      final passageResponseJson =
          jsonDecode(passageResponse.body) as Map<String, dynamic>;
      print('Jackson $passageResponseJson');
      return passageResponseJson;
    } catch (e) {
      throw Exception('Error fetching verse of the day: $e');
    }
  }
}

Map<String, String> _getHeaders() {
  return {
    'Accept': 'application/json',
    'X-YVP-App-Key': dotenv.env['YVP_APP_KEY'] ?? '',
  };
}
