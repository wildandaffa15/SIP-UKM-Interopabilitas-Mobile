import 'api_client.dart';

class UkmService {
  UkmService(this._api);
  final ApiClient _api;

  Future<List<dynamic>> getAll({Map<String, dynamic>? query}) async {
    final response = await _api.get('/ukm', query: query);
    final data = ApiClient.unwrapData(response);
    if (data is List) return data;
    if (data is Map && data['items'] is List) {
      return data['items'] as List;
    }
    throw const FormatException('Format daftar UKM dari API tidak sesuai.');
  }

  Future<Map<String, dynamic>> getDetail(int id) async {
    final response = await _api.get('/ukm/$id');
    final data = ApiClient.unwrapData(response);
    if (data is! Map) {
      throw const FormatException('Format detail UKM dari API tidak sesuai.');
    }
    return Map<String, dynamic>.from(data);
  }

  Future<List<dynamic>> getDivisions(int id) async {
    final response = await _api.get('/ukm/$id/divisi');
    final data = ApiClient.unwrapData(response);
    if (data is List) return data;
    throw const FormatException('Format divisi UKM dari API tidak sesuai.');
  }

  Future<List<dynamic>> getActivities(int id) async {
    final response = await _api.get('/ukm/$id/kegiatan');
    final data = ApiClient.unwrapData(response);
    if (data is List) return data;
    throw const FormatException('Format kegiatan UKM dari API tidak sesuai.');
  }
}
