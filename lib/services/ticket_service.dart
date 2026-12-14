import 'api_client.dart';

class TicketService {
  TicketService(this._api);
  final ApiClient _api;

  Future<List<dynamic>> getMine() async {
    final response = await _api.get('/tiket');
    final data = ApiClient.unwrapData(response);
    if (data is List) return data;
    if (data is Map && data['items'] is List) {
      return data['items'] as List;
    }
    throw const FormatException('Format daftar tiket dari API tidak sesuai.');
  }

  Future<Map<String, dynamic>> getDetail(String code) async {
    final response = await _api.get('/tiket/${Uri.encodeComponent(code)}');
    final data = ApiClient.unwrapData(response);
    if (data is! Map) {
      throw const FormatException('Format detail tiket dari API tidak sesuai.');
    }
    return Map<String, dynamic>.from(data);
  }
}
