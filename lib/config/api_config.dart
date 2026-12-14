/// Konfigurasi alamat Express.js REST API.
///
/// Android Emulator: http://10.0.2.2:3000/api
/// Flutter Web/Desktop/HP fisik: sesuaikan dengan alamat server yang dapat
/// dijangkau perangkat. Jangan gunakan localhost dari HP fisik.
class ApiConfig {
  ApiConfig._();

  static const String baseUrl = 'http://10.0.2.2:3000/api';
  static const Duration timeout = Duration(seconds: 20);
}
