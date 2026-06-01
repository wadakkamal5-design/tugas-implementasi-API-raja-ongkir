import 'dart:convert';
import 'package:http/http.dart' as http;

class RajaOngkirService {
  static const String apiKey =
      'K6n4ZMgdbd349a38033908465jvGUO7Q';

  static const String baseUrl =
      'https://rajaongkir.komerce.id/api/v1';

  Future<List<dynamic>> getProvinces() async {
    final response = await http.get(
      Uri.parse('$baseUrl/destination/province'),
      headers: {
        'key': apiKey,
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['data'];
    }

    throw Exception('Gagal mengambil provinsi');
  }

  Future<List<dynamic>> getCities(String provinceId) async {
    final response = await http.get(
      Uri.parse(
        '$baseUrl/destination/city/$provinceId',
      ),
      headers: {
        'key': apiKey,
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['data'];
    }

    throw Exception('Gagal mengambil kota');
  }
}