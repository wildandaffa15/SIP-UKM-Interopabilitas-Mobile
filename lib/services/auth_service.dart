import 'api_client.dart';

class AuthService {
  AuthService(this._api);
  final ApiClient _api;

  /// Kontrak request yang diharapkan: { "email": "...", "password": "..." }
  /// Kontrak response yang diharapkan memuat token dan user.
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await _api.post(
      '/auth/login',
      authenticated: false,
      body: {'email': email, 'password': password},
    );

    final data = ApiClient.unwrapData(response);
    if (data is! Map) {
      throw const FormatException('Respons login API tidak sesuai format.');
    }

    final token = data['token'] ?? data['access_token'];
    if (token == null || token.toString().isEmpty) {
      throw const FormatException(
        'Token tidak ditemukan pada respons login Express.js.',
      );
    }
    await _api.saveToken(token.toString());

    return Map<String, dynamic>.from(data);
  }

  Future<void> logout() async {
    try {
      await _api.post('/auth/logout');
    } finally {
      await _api.clearToken();
    }
  }

  Future<Map<String, dynamic>> me() async {
    final response = await _api.get('/auth/me');
    final data = ApiClient.unwrapData(response);
    if (data is! Map) {
      throw const FormatException('Respons profil pengguna tidak sesuai format.');
    }
    return Map<String, dynamic>.from(data);
  }
}
