import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../config/api_config.dart';
import 'api_exception.dart';

/// Client HTTP bersama untuk seluruh service Express.js.
class ApiClient {
  ApiClient({http.Client? httpClient})
      : _http = httpClient ?? http.Client();

  static const _tokenKey = 'sip_ukm_api_token';

  final http.Client _http;
  String? _token;

  Future<void> loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString(_tokenKey);
  }

  Future<void> saveToken(String token) async {
    _token = token;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
  }

  Future<void> clearToken() async {
    _token = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
  }

  String? get token => _token;
  bool get isAuthenticated => _token != null && _token!.isNotEmpty;

  Uri _uri(String path, [Map<String, dynamic>? query]) {
    final normalized = path.startsWith('/') ? path.substring(1) : path;
    final uri = Uri.parse('${ApiConfig.baseUrl}/$normalized');
    if (query == null || query.isEmpty) return uri;
    return uri.replace(
      queryParameters: query.map((key, value) => MapEntry(key, '$value')),
    );
  }

  Map<String, String> _headers({bool authenticated = true}) {
    return {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
      if (authenticated && isAuthenticated)
        'Authorization': 'Bearer $_token',
    };
  }

  dynamic _decode(http.Response response) {
    dynamic body;
    if (response.body.isNotEmpty) {
      try {
        body = jsonDecode(response.body);
      } on FormatException {
        body = response.body;
      }
    }

    if (response.statusCode < 200 || response.statusCode >= 300) {
      var message = 'Request gagal (${response.statusCode}).';
      if (body is Map) {
        message = (body['message'] ?? body['error'] ?? message).toString();
      } else if (body is String && body.isNotEmpty) {
        message = body;
      }
      throw ApiException(message, statusCode: response.statusCode);
    }
    return body;
  }

  Future<dynamic> get(
    String path, {
    Map<String, dynamic>? query,
    bool authenticated = true,
  }) async {
    try {
      final response = await _http
          .get(_uri(path, query), headers: _headers(authenticated: authenticated))
          .timeout(ApiConfig.timeout);
      return _decode(response);
    } on TimeoutException {
      throw const ApiException('Koneksi ke server timeout.');
    } on http.ClientException {
      throw const ApiException('Tidak dapat terhubung ke server API.');
    }
  }

  Future<dynamic> post(
    String path, {
    Map<String, dynamic>? body,
    bool authenticated = true,
  }) async {
    try {
      final response = await _http
          .post(
            _uri(path),
            headers: _headers(authenticated: authenticated),
            body: jsonEncode(body ?? <String, dynamic>{}),
          )
          .timeout(ApiConfig.timeout);
      return _decode(response);
    } on TimeoutException {
      throw const ApiException('Koneksi ke server timeout.');
    } on http.ClientException {
      throw const ApiException('Tidak dapat terhubung ke server API.');
    }
  }

  Future<dynamic> put(
    String path, {
    Map<String, dynamic>? body,
    bool authenticated = true,
  }) async {
    try {
      final response = await _http
          .put(
            _uri(path),
            headers: _headers(authenticated: authenticated),
            body: jsonEncode(body ?? <String, dynamic>{}),
          )
          .timeout(ApiConfig.timeout);
      return _decode(response);
    } on TimeoutException {
      throw const ApiException('Koneksi ke server timeout.');
    } on http.ClientException {
      throw const ApiException('Tidak dapat terhubung ke server API.');
    }
  }

  Future<dynamic> patch(
    String path, {
    Map<String, dynamic>? body,
    bool authenticated = true,
  }) async {
    try {
      final response = await _http
          .patch(
            _uri(path),
            headers: _headers(authenticated: authenticated),
            body: jsonEncode(body ?? <String, dynamic>{}),
          )
          .timeout(ApiConfig.timeout);
      return _decode(response);
    } on TimeoutException {
      throw const ApiException('Koneksi ke server timeout.');
    } on http.ClientException {
      throw const ApiException('Tidak dapat terhubung ke server API.');
    }
  }

  Future<dynamic> delete(String path, {bool authenticated = true}) async {
    try {
      final response = await _http
          .delete(_uri(path), headers: _headers(authenticated: authenticated))
          .timeout(ApiConfig.timeout);
      return _decode(response);
    } on TimeoutException {
      throw const ApiException('Koneksi ke server timeout.');
    } on http.ClientException {
      throw const ApiException('Tidak dapat terhubung ke server API.');
    }
  }

  /// API dapat mengirim JSON langsung atau membungkusnya dalam properti data.
  static dynamic unwrapData(dynamic response) {
    if (response is Map && response.containsKey('data')) {
      return response['data'];
    }
    return response;
  }

  void close() => _http.close();
}
