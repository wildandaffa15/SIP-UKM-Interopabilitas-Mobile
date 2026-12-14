import 'api_client.dart';

class MembershipService {
  MembershipService(this._api);
  final ApiClient _api;

  Future<dynamic> submit({
    required int ukmId,
    required Map<String, dynamic> answers,
  }) {
    return _api.post(
      '/pendaftaran-anggota',
      body: {
        'ukm_id': ukmId,
        'jawaban_formulir': answers,
      },
    );
  }

  Future<List<dynamic>> myApplications() async {
    final response = await _api.get('/pendaftaran-anggota/saya');
    final data = ApiClient.unwrapData(response);
    if (data is List) return data;
    if (data is Map && data['items'] is List) {
      return data['items'] as List;
    }
    throw const FormatException('Format riwayat pengajuan tidak sesuai.');
  }

  Future<Map<String, dynamic>> getMyApplicationDetail(int id) async {
    final response = await _api.get('/pendaftaran-anggota/$id');
    final data = ApiClient.unwrapData(response);
    if (data is! Map) {
      throw const FormatException('Format detail pengajuan tidak sesuai.');
    }
    return Map<String, dynamic>.from(data);
  }
}
