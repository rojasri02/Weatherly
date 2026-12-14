
import 'dart:convert';

import 'package:http/http.dart' as http;

class AirQualityApiService {
  static const String _baseUrl =
      'https://api.openweathermap.org/data/2.5/air_pollution';

  static const String _apiKey = String.fromEnvironment(
    'OPENWEATHER_API_KEY',
  );

  Future<int> getAirQuality({
    required double latitude,
    required double longitude,
  }) async {
    if (_apiKey.isEmpty) {
      throw Exception('API key is missing.');
    }

    final uri = Uri.parse(_baseUrl).replace(
      queryParameters: {
        'lat': latitude.toString(),
        'lon': longitude.toString(),
        'appid': _apiKey,
      },
    );

    try {
      final response = await http
          .get(uri)
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body)
        as Map<String, dynamic>;

        final list = data['list'] as List<dynamic>;

        if (list.isEmpty) {
          throw Exception('Air quality data unavailable.');
        }

        final firstItem = list.first as Map<String, dynamic>;
        final main = firstItem['main'] as Map<String, dynamic>;

        return (main['aqi'] as num).toInt();
      }

      if (response.statusCode == 401) {
        throw Exception('Invalid API key.');
      }

      throw Exception(
        'Air quality service error: ${response.statusCode}',
      );
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Unable to load air quality data.');
    }
  }
}
