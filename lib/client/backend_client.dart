import 'package:http/http.dart' as http;

class BackendClient {
  final http.Client _client;

  BackendClient({http.Client? client}) : _client = client ?? http.Client();

  Future<http.Response> get(
    String host,
    String path, {
    Map<String, String>? headers,
    Map<String, String>? queryParameters,
  }) async {
    final Uri uri = Uri.https(host, path, queryParameters);
    return await _client.get(uri, headers: headers);
  }

  Future<http.Response> post(
    String url, {
    Map<String, String>? headers,
    Object? body,
  }) async {
    final response = await _client.post(
      Uri.parse(url),
      headers: headers,
      body: body,
    );
    return response;
  }

  Future<http.Response> put(
    String url, {
    Map<String, String>? headers,
    Object? body,
  }) async {
    final response = await _client.put(
      Uri.parse(url),
      headers: headers,
      body: body,
    );
    return response;
  }

  Future<http.Response> delete(
    String url, {
    Map<String, String>? headers,
  }) async {
    final response = await _client.delete(Uri.parse(url), headers: headers);
    return response;
  }
}
