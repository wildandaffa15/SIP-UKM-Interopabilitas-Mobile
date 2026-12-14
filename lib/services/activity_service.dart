import 'api_client.dart';

class ActivityService {
  ActivityService(this._api);
  final ApiClient _api;

  Future<List<dynamic>> getAll({Map<String, dynamic>? query}) async {
    final response = await _api.get('/kegiatan', query: query);
    final data = ApiClient.unwrapData(response);
    if (data is List) return data;
    if (data is Map && data['items'] is List) {
      return data['items'] as List;
    }
    throw const FormatException('Format daftar kegiatan dari API tidak sesuai.');
  }

  Future<Map<String, dynamic>> getDetail(int id) async {
    final response = await _api.get('/kegiatan/$id');
    final data = ApiClient.unwrapData(response);
    if (data is! Map) {
      throw const FormatException('Format detail kegiatan dari API tidak sesuai.');
    }
    return Map<String, dynamic>.from(data);
  }

  Future<dynamic> register(int activityId) {
    return _api.post(
      '/registrasi-kegiatan',
      body: {'kegiatan_id': activityId},
    );
  }

  Future<List<dynamic>> myRegistrations() async {
    final response = await _api.get('/registrasi-kegiatan/saya');
    final data = ApiClient.unwrapData(response);
    if (data is List) return data;
    if (data is Map && data['items'] is List) {
      return data['items'] as List;
    }
    throw const FormatException('Format riwayat registrasi tidak sesuai.');
  }
}
