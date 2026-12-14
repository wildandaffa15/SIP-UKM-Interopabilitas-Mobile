import 'api_client.dart';

class ProfileService {
  ProfileService(this._api);
  final ApiClient _api;

  Future<Map<String, dynamic>> get() async {
    final response = await _api.get('/profil');
    final data = ApiClient.unwrapData(response);
    if (data is! Map) {
      throw const FormatException('Format profil dari API tidak sesuai.');
    }
    return Map<String, dynamic>.from(data);
  }

  Future<Map<String, dynamic>> update(Map<String, dynamic> payload) async {
    final response = await _api.put('/profil', body: payload);
    final data = ApiClient.unwrapData(response);
    if (data is! Map) {
      throw const FormatException('Format hasil pembaruan profil tidak sesuai.');
    }
    return Map<String, dynamic>.from(data);
  }
}
