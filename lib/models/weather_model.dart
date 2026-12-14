class WeatherModel {
  final String cityName;
  final String country;
  final double temperature;
  final double feelsLike;
  final String condition;
  final String description;
  final String icon;
  final int humidity;
  final double windSpeed;
  final int pressure;
  final DateTime sunrise;
  final DateTime sunset;
  final int visibility;
  final double latitude;
  final double longitude;

  const WeatherModel({
    required this.cityName,
    required this.country,
    required this.temperature,
    required this.feelsLike,
    required this.condition,
    required this.description,
    required this.icon,
    required this.humidity,
    required this.windSpeed,
    required this.pressure,
    required this.sunrise,
    required this.sunset,
    required this.visibility,
    required this.latitude,
    required this.longitude,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    final main = json['main'] as Map<String, dynamic>;
    final weatherList = json['weather'] as List<dynamic>;
    final weather = weatherList.first as Map<String, dynamic>;
    final sys = json['sys'] as Map<String, dynamic>;
    final wind = json['wind'] as Map<String, dynamic>;
    final coordinates = json['coord'] as Map<String, dynamic>;

    final timezone = (json['timezone'] as num?)?.toInt() ?? 0;

    DateTime convertTime(dynamic value) {
      final seconds = (value as num).toInt() + timezone;
      return DateTime.fromMillisecondsSinceEpoch(
        seconds * 1000,
        isUtc: true,
      );
    }

    return WeatherModel(
      cityName: json['name']?.toString() ?? '',
      country: sys['country']?.toString() ?? '',
      temperature: (main['temp'] as num).toDouble(),
      feelsLike: (main['feels_like'] as num).toDouble(),
      condition: weather['main']?.toString() ?? '',
      description: weather['description']?.toString() ?? '',
      icon: weather['icon']?.toString() ?? '',
      humidity: (main['humidity'] as num).toInt(),
      windSpeed: (wind['speed'] as num?)?.toDouble() ?? 0.0,
      pressure: (main['pressure'] as num).toInt(),
      sunrise: convertTime(sys['sunrise']),
      sunset: convertTime(sys['sunset']),
      visibility: (json['visibility'] as num?)?.toInt() ?? 0,
      latitude: (coordinates['lat'] as num).toDouble(),
      longitude: (coordinates['lon'] as num).toDouble(),
    );
  }
}