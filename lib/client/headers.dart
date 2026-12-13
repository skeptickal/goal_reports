class DefaultHeaders {
  static Map<String, String> getHeaders() {
    return {'Accept': 'application/json'};
  }

  static Map<String, String> authenticated(String token) {
    return copyWith({'Authorization': 'Bearer $token'});
  }

  static Map<String, String> copyWith(Map<String, String>? additionalHeaders) {
    return {...getHeaders(), ...?additionalHeaders};
  }
}
