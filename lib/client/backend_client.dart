import 'package:http/http.dart' as http;

class BackendClient {
  final http.Client _client;

  BackendClient({http.Client? client}) : _client = client ?? http.Client();

  Uri _buildUri(
    String host,
    String path,
    Map<String, String>? queryParameters,
  ) {
    return Uri.https(host, path, queryParameters);
  }

  Future<http.Response> get(
    String host,
    String path, {
    Map<String, String>? headers,
    Map<String, String>? queryParameters,
  }) {
    final uri = _buildUri(host, path, queryParameters);

    return _client.get(uri, headers: headers);
  }

  Future<http.Response> post(
    String host,
    String path, {
    Map<String, String>? headers,
    Map<String, String>? queryParameters,
    Object? body,
  }) {
    final uri = _buildUri(host, path, queryParameters);

    return _client.post(uri, headers: headers, body: body);
  }

  Future<http.Response> put(
    String host,
    String path, {
    Map<String, String>? headers,
    Map<String, String>? queryParameters,
    Object? body,
  }) {
    final uri = _buildUri(host, path, queryParameters);

    return _client.put(uri, headers: headers, body: body);
  }

  Future<http.Response> patch(
    String host,
    String path, {
    Map<String, String>? headers,
    Map<String, String>? queryParameters,
    Object? body,
  }) {
    final uri = _buildUri(host, path, queryParameters);

    return _client.patch(uri, headers: headers, body: body);
  }

  Future<http.Response> delete(
    String host,
    String path, {
    Map<String, String>? headers,
    Map<String, String>? queryParameters,
    Object? body,
  }) {
    final uri = _buildUri(host, path, queryParameters);

    return _client.delete(uri, headers: headers, body: body);
  }

  void close() {
    _client.close();
  }
}
