
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/forecast_model.dart';

class ForecastApiService {
  static const String _baseUrl =
      'https://api.openweathermap.org/data/2.5/forecast';

  static const String _apiKey = String.fromEnvironment(
    'OPENWEATHER_API_KEY',
  );

  Future<List<ForecastModel>> getForecastByCity(
      String city,
      ) async {
    if (_apiKey.isEmpty) {
      throw Exception(
        'OpenWeatherMap API key is missing.',
      );
    }

    if (city.trim().isEmpty) {
      throw Exception('Please enter a city name.');
    }

    final uri = Uri.parse(_baseUrl).replace(
      queryParameters: {
        'q': city.trim(),
        'appid': _apiKey,
        'units': 'metric',
      },
    );

    try {
      final response = await http
          .get(uri)
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body)
        as Map<String, dynamic>;

        final cityData =
        data['city'] as Map<String, dynamic>;

        final timezoneOffset =
            (cityData['timezone'] as num?)?.toInt() ?? 0;

        final forecastList =
        data['list'] as List<dynamic>;

        return forecastList.map((item) {
          return ForecastModel.fromJson(
            item as Map<String, dynamic>,
            timezoneOffset: timezoneOffset,
          );
        }).toList();
      }

      if (response.statusCode == 404) {
        throw Exception('City not found.');
      }

      if (response.statusCode == 401) {
        throw Exception('Invalid API key.');
      }

      if (response.statusCode == 429) {
        throw Exception('API request limit reached.');
      }

      throw Exception(
        'Forecast service error: ${response.statusCode}',
      );
    } catch (e) {
      if (e is Exception) {
        rethrow;
      }

      throw Exception(
        'Unable to connect. Check your internet connection.',
      );
    }
  }
}
