
import 'package:flutter/material.dart';

import '../models/forecast_model.dart';
import '../services/forecast_api_service.dart';
import '../utils/app_theme.dart';
import '../widgets/loading_widget.dart';
import '../widgets/temperature_chart.dart';

class ForecastScreen extends StatefulWidget {
  final String city;

  const ForecastScreen({
    super.key,
    required this.city,
  });

  @override
  State<ForecastScreen> createState() => _ForecastScreenState();
}

class _ForecastScreenState extends State<ForecastScreen> {
  final ForecastApiService _forecastService =
  ForecastApiService();

  bool _isLoading = true;
  String? _errorMessage;

  List<ForecastModel> _forecast = [];

  @override
  void initState() {
    super.initState();
    _loadForecast();
  }

  // Fetch forecast data from API
  Future<void> _loadForecast() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final result =
      await _forecastService.getForecastByCity(widget.city);

      if (!mounted) return;

      setState(() {
        _forecast = result;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _errorMessage =
            e.toString().replaceFirst('Exception: ', '');
        _isLoading = false;
      });
    }
  }

  // Group 3-hour forecast records by date
  List<List<ForecastModel>> _groupByDay() {
    final Map<String, List<ForecastModel>> grouped = {};

    for (final item in _forecast) {
      final date = item.dateTime;

      final key =
          '${date.year}-${date.month}-${date.day}';

      grouped.putIfAbsent(key, () => []);
      grouped[key]!.add(item);
    }

    final days = grouped.values.toList();

    return days.length > 5
        ? days.sublist(0, 5)
        : days;
  }

  String _dayName(DateTime date) {
    const days = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];

    return days[date.weekday - 1];
  }

  String _dateLabel(DateTime date) {
    return '${date.day}/${date.month}';
  }

  IconData _weatherIcon(String condition) {
    switch (condition.toLowerCase()) {
      case 'clear':
        return Icons.wb_sunny_rounded;

      case 'clouds':
        return Icons.cloud_rounded;

      case 'rain':
      case 'drizzle':
        return Icons.grain_rounded;

      case 'thunderstorm':
        return Icons.thunderstorm_rounded;

      case 'snow':
        return Icons.ac_unit_rounded;

      case 'mist':
      case 'fog':
      case 'haze':
        return Icons.cloud_queue_rounded;

      default:
        return Icons.wb_cloudy_rounded;
    }
  }

  // Calculate daily average temperature
  double _averageTemperature(List<ForecastModel> items) {
    final total = items.fold<double>(
      0,
          (sum, item) => sum + item.temperature,
    );

    return total / items.length;
  }

  // Daily forecast card
  Widget _buildForecastCard(List<ForecastModel> dayData) {
    final first = dayData.first;

    final averageTemp = _averageTemperature(dayData);

    final averageHumidity = dayData
        .map((item) => item.humidity)
        .reduce((a, b) => a + b) /
        dayData.length;

    final averageWind = dayData
        .map((item) => item.windSpeed)
        .reduce((a, b) => a + b) /
        dayData.length;

    return Container(
      margin: const EdgeInsets.only(bottom: 13),
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: AppColors.skyBlue.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              _weatherIcon(first.condition),
              color: AppColors.deepNavy,
              size: 29,
            ),
          ),

          const SizedBox(width: 13),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _dayName(first.dateTime),
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: AppColors.deepNavy,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  '${first.description} • ${_dateLabel(first.dateTime)}',
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.mutedText,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  'Humidity ${averageHumidity.round()}% '
                      '• Wind ${averageWind.toStringAsFixed(1)} m/s',
                  style: const TextStyle(
                    fontSize: 10,
                    color: AppColors.mutedText,
                  ),
                ),
              ],
            ),
          ),

          Text(
            '${averageTemp.round()}°C',
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: AppColors.deepNavy,
            ),
          ),
        ],
      ),
    );
  }

  // Forecast content
  Widget _buildForecastContent() {
    final groupedDays = _groupByDay();

    if (groupedDays.isEmpty) {
      return const Center(
        child: Text('No forecast data available.'),
      );
    }

    final temperatures = groupedDays
        .map(_averageTemperature)
        .toList();

    final labels = groupedDays.map((dayData) {
      return _dayName(dayData.first.dateTime)
          .substring(0, 3);
    }).toList();

    return RefreshIndicator(
      color: AppColors.deepNavy,
      onRefresh: _loadForecast,

      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(20),

        children: [
          Text(
            widget.city,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.mutedText,
            ),
          ),

          const SizedBox(height: 5),

          const Text(
            '5-Day Forecast',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: AppColors.deepNavy,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Temperature trends for the coming days.',
            style: TextStyle(
              fontSize: 13,
              color: AppColors.mutedText,
            ),
          ),

          const SizedBox(height: 22),

          // Temperature chart
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Average Temperature',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: AppColors.deepNavy,
                  ),
                ),

                const SizedBox(height: 15),

                TemperatureChart(
                  temperatures: temperatures,
                  labels: labels,
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          const Text(
            'Daily Weather',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: AppColors.deepNavy,
            ),
          ),

          const SizedBox(height: 14),

          ...groupedDays.map(_buildForecastCard),

          const SizedBox(height: 15),

          const Text(
            'Forecast information provided by OpenWeatherMap.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11,
              color: AppColors.mutedText,
            ),
          ),
        ],
      ),
    );
  }

  // Main screen
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        title: const Text(
          'Weather Forecast',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(
        child: _isLoading
            ? const LoadingWidget(
          message: 'Getting 5-day forecast...',
        )
            : _errorMessage != null
            ? Center(
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.cloud_off_rounded,
                  size: 55,
                  color: AppColors.deepNavy,
                ),

                const SizedBox(height: 15),

                const Text(
                  'Forecast unavailable',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: AppColors.deepNavy,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  _errorMessage!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.mutedText,
                  ),
                ),

                const SizedBox(height: 18),

                ElevatedButton.icon(
                  onPressed: _loadForecast,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Try Again'),
                ),
              ],
            ),
          ),
        )
            : _buildForecastContent(),
      ),
    );
  }
}
