
class ForecastModel {
  final DateTime dateTime;
  final double temperature;
  final double feelsLike;
  final String condition;
  final String description;
  final String icon;
  final int humidity;
  final double windSpeed;

  const ForecastModel({
    required this.dateTime,
    required this.temperature,
    required this.feelsLike,
    required this.condition,
    required this.description,
    required this.icon,
    required this.humidity,
    required this.windSpeed,
  });

  factory ForecastModel.fromJson(
      Map<String, dynamic> json, {
        int timezoneOffset = 0,
      }) {
    final main = json['main'] as Map<String, dynamic>;
    final weatherList = json['weather'] as List<dynamic>;
    final weather = weatherList.first as Map<String, dynamic>;
    final wind = json['wind'] as Map<String, dynamic>;

    final timestamp = (json['dt'] as num).toInt();

    return ForecastModel(
      dateTime: DateTime.fromMillisecondsSinceEpoch(
        (timestamp + timezoneOffset) * 1000,
        isUtc: true,
      ),
      temperature: (main['temp'] as num).toDouble(),
      feelsLike: (main['feels_like'] as num).toDouble(),
      condition: weather['main']?.toString() ?? '',
      description: weather['description']?.toString() ?? '',
      icon: weather['icon']?.toString() ?? '',
      humidity: (main['humidity'] as num).toInt(),
      windSpeed: (wind['speed'] as num?)?.toDouble() ?? 0.0,
    );
  }
}
