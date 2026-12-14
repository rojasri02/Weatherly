
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/weather_model.dart';
import '../models/forecast_model.dart';
import '../services/weather_api_service.dart';
import '../services/forecast_api_service.dart';
import '../services/air_quality_api_service.dart';
import '../widgets/loading_widget.dart';
import '../widgets/temperature_chart.dart';
import 'city_search_screen.dart';
import 'forecast_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final WeatherApiService _weatherService = WeatherApiService();
  final ForecastApiService _forecastService = ForecastApiService();
  final AirQualityApiService _airQualityService = AirQualityApiService();

  WeatherModel? _weather;
  List<ForecastModel> _forecast = [];

  int? _aqi;
  bool _isAqiLoading = false;
  String? _aqiError;

  bool _isLoading = true;
  String? _errorMessage;

  String _selectedCity = 'Madurai';

  static const Color navy = Color(0xFF26364A);
  static const Color orange = Color(0xFFFFA45B);
  static const Color muted = Color(0xFF8793A0);

  @override
  void initState() {
    super.initState();
    _loadWeather(_selectedCity);
  }

  Future<void> _loadWeather(String city) async {
    setState(() {
      _isLoading = true;
      _isAqiLoading = false;
      _errorMessage = null;
      _aqi = null;
      _aqiError = null;
    });

    try {
      final results = await Future.wait([
        _weatherService.getWeatherByCity(city),
        _forecastService.getForecastByCity(city),
      ]);

      if (!mounted) return;

      final weather = results[0] as WeatherModel;
      final forecast = results[1] as List<ForecastModel>;

      setState(() {
        _weather = weather;
        _forecast = forecast;
        _selectedCity = weather.cityName;
        _isLoading = false;
        _isAqiLoading = true;
      });

      try {
        final aqi = await _airQualityService.getAirQuality(
          latitude: weather.latitude,
          longitude: weather.longitude,
        );

        if (!mounted) return;

        setState(() {
          _aqi = aqi;
          _isAqiLoading = false;
        });
      } catch (e) {
        if (!mounted) return;

        setState(() {
          _aqiError = e.toString().replaceFirst('Exception: ', '');
          _isAqiLoading = false;
        });
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _errorMessage = e.toString().replaceFirst('Exception: ', '');
        _isLoading = false;
      });
    }
  }

  Future<void> _openCitySearch() async {
    final city = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (_) => const CitySearchScreen(),
      ),
    );

    if (!mounted) return;

    if (city != null && city.trim().isNotEmpty) {
      _loadWeather(city.trim());
    }
  }

  void _openForecast() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ForecastScreen(city: _selectedCity),
      ),
    );
  }

  String _formatTime(DateTime time) {
    return DateFormat('h:mm a').format(time);
  }

  String _weatherIcon(String icon) {
    return 'https://openweathermap.org/img/wn/${icon}@2x.png';
  }

  Widget _sectionTitle(
      String title, {
        String? action,
        VoidCallback? onTap,
      }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
            color: navy,
          ),
        ),
        if (action != null)
          TextButton(
            onPressed: onTap,
            child: Text(
              action,
              style: const TextStyle(
                color: orange,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: const Color(0xFFFFD9B9),
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Icon(
            Icons.wb_sunny_rounded,
            color: navy,
            size: 29,
          ),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Weatherly',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: navy,
                ),
              ),
              Text(
                'Your weather, beautifully explained',
                style: TextStyle(fontSize: 11, color: muted),
              ),
            ],
          ),
        ),
        _roundButton(Icons.search_rounded, _openCitySearch),
        const SizedBox(width: 7),
        _roundButton(
          Icons.refresh_rounded,
              () => _loadWeather(_selectedCity),
        ),
      ],
    );
  }

  Widget _roundButton(IconData icon, VoidCallback onTap) {
    return Material(
      color: const Color(0xFFF0F0ED),
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: 42,
          height: 42,
          child: Icon(icon, color: navy, size: 22),
        ),
      ),
    );
  }

  Widget _buildWeatherCard() {
    final weather = _weather!;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFFA7E0E5),
            Color(0xFFD5E9E9),
            Color(0xFFFFD9C4),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(27),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -8,
            top: 0,
            child: Icon(
              Icons.cloud_rounded,
              size: 115,
              color: Colors.white.withValues(alpha: 0.65),
            ),
          ),
          Positioned(
            right: 35,
            top: 12,
            child: Icon(
              Icons.wb_sunny_rounded,
              size: 62,
              color: const Color(0xFFFFB65E).withValues(alpha: 0.9),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.location_on_rounded,
                    color: navy,
                    size: 17,
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Text(
                      '${weather.cityName}, ${weather.country}',
                      style: const TextStyle(
                        color: navy,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ),
                  const Text(
                    'LIVE WEATHER',
                    style: TextStyle(
                      color: navy,
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${weather.temperature.round()}°C',
                          style: const TextStyle(
                            fontSize: 57,
                            height: 1,
                            color: navy,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          weather.description.toUpperCase(),
                          style: const TextStyle(
                            fontSize: 12,
                            color: navy,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Feels like ${weather.feelsLike.round()}°C',
                          style: const TextStyle(
                            color: navy,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Image.network(
                    _weatherIcon(weather.icon),
                    width: 125,
                    height: 125,
                    fit: BoxFit.contain,
                    errorBuilder: (_, _, _) => const Icon(
                      Icons.cloud_rounded,
                      size: 90,
                      color: navy,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildWeatherDetails() {
    final weather = _weather!;

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _detailCard(
                'Humidity',
                '${weather.humidity}%',
                Icons.water_drop_rounded,
                const Color(0xFFD7EAFB),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _detailCard(
                'Wind Speed',
                '${weather.windSpeed.toStringAsFixed(1)} m/s',
                Icons.air_rounded,
                const Color(0xFFFFDFC8),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _detailCard(
                'Pressure',
                '${weather.pressure} hPa',
                Icons.speed_rounded,
                const Color(0xFFE1EFB9),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _detailCard(
                'Feels Like',
                '${weather.feelsLike.round()}°C',
                Icons.thermostat_rounded,
                const Color(0xFFE8DDF9),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _detailCard(
          'Visibility',
          weather.visibility > 0
              ? '${(weather.visibility / 1000).toStringAsFixed(1)} km'
              : 'Unavailable',
          Icons.visibility_rounded,
          const Color(0xFFD9EDE8),
        ),
      ],
    );
  }

  Widget _detailCard(
      String title,
      String value,
      IconData icon,
      Color color,
      ) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: navy.withValues(alpha: 0.035),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 43,
            height: 43,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: navy, size: 23),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: muted,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 4),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    value,
                    style: const TextStyle(
                      color: navy,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAqiCard() {
    String quality = 'Unavailable';
    Color qualityColor = muted;
    String description = 'Air quality data unavailable.';

    switch (_aqi) {
      case 1:
        quality = 'Good';
        qualityColor = const Color(0xFF65A66F);
        description = 'Air quality is good.';
        break;
      case 2:
        quality = 'Fair';
        qualityColor = const Color(0xFF9CBF62);
        description = 'Air quality is fair.';
        break;
      case 3:
        quality = 'Moderate';
        qualityColor = const Color(0xFFE5B44F);
        description = 'Air quality is moderate.';
        break;
      case 4:
        quality = 'Poor';
        qualityColor = const Color(0xFFE58B50);
        description = 'Air quality is poor.';
        break;
      case 5:
        quality = 'Very Poor';
        qualityColor = const Color(0xFFD96666);
        description = 'Air quality is very poor.';
        break;
    }

    if (_aqiError != null) {
      description = 'Could not load air quality data.';
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: navy.withValues(alpha: 0.035),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: qualityColor.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(
              Icons.air_rounded,
              color: qualityColor,
              size: 28,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Air Quality Index',
                  style: TextStyle(color: muted, fontSize: 12),
                ),
                const SizedBox(height: 5),
                Text(
                  _isAqiLoading
                      ? 'Loading...'
                      : _aqi != null
                      ? '$_aqi / 5 • $quality'
                      : quality,
                  style: TextStyle(
                    color: qualityColor,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  _isAqiLoading
                      ? 'Getting air quality data'
                      : description,
                  style: const TextStyle(color: muted, fontSize: 11),
                ),
              ],
            ),
          ),
          Icon(
            _aqi != null
                ? Icons.check_circle_rounded
                : Icons.info_outline_rounded,
            color: qualityColor,
          ),
        ],
      ),
    );
  }

  Widget _buildHourlyForecast() {
    if (_forecast.isEmpty) {
      return const Text('Hourly forecast unavailable.');
    }

    final hours = _forecast.take(6).toList();

    return SizedBox(
      height: 135,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: hours.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final item = hours[index];

          return Container(
            width: 88,
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: index == 0
                  ? const Color(0xFFFFE0C8)
                  : Colors.white,
              borderRadius: BorderRadius.circular(19),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text(
                  index == 0
                      ? 'Now'
                      : DateFormat('h a').format(item.dateTime),
                  style: const TextStyle(
                    color: navy,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Image.network(
                  _weatherIcon(item.icon),
                  width: 43,
                  height: 43,
                  errorBuilder: (_, _, _) => const Icon(
                    Icons.cloud_rounded,
                    color: navy,
                    size: 32,
                  ),
                ),
                Text(
                  '${item.temperature.round()}°',
                  style: const TextStyle(
                    color: navy,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildTemperatureGraph() {
    if (_forecast.isEmpty) {
      return const SizedBox.shrink();
    }

    final items = _forecast.take(8).toList();

    return TemperatureChart(
      temperatures: items.map((e) => e.temperature).toList(),
      labels: items.map((e) => DateFormat('ha').format(e.dateTime)).toList(),
    );
  }

  Widget _buildSunriseSunset() {
    final weather = _weather!;

    return Container(
      padding: const EdgeInsets.all(19),
      decoration: BoxDecoration(
        color: const Color(0xFFE6F1F1),
        borderRadius: BorderRadius.circular(23),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Sunrise & Sunset',
            style: TextStyle(
              color: navy,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 17),
          Row(
            children: [
              const Icon(
                Icons.wb_twilight_rounded,
                color: orange,
                size: 36,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Sunrise',
                      style: TextStyle(color: muted, fontSize: 11),
                    ),
                    Text(
                      _formatTime(weather.sunrise),
                      style: const TextStyle(
                        color: navy,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                height: 42,
                width: 1,
                color: navy.withValues(alpha: 0.12),
              ),
              const SizedBox(width: 15),
              const Icon(
                Icons.wb_sunny_outlined,
                color: orange,
                size: 34,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Sunset',
                      style: TextStyle(color: muted, fontSize: 11),
                    ),
                    Text(
                      _formatTime(weather.sunset),
                      style: const TextStyle(
                        color: navy,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildForecastPreview() {
    if (_forecast.isEmpty) {
      return const SizedBox.shrink();
    }

    final daily = <String, ForecastModel>{};

    for (final item in _forecast) {
      final key = DateFormat('yyyy-MM-dd').format(item.dateTime);
      daily.putIfAbsent(key, () => item);
    }

    final entries = daily.values.take(5).toList();

    return Column(
      children: entries.map((item) {
        return Container(
          margin: const EdgeInsets.only(bottom: 9),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(17),
          ),
          child: Row(
            children: [
              SizedBox(
                width: 70,
                child: Text(
                  DateFormat('EEE').format(item.dateTime),
                  style: const TextStyle(
                    color: navy,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Image.network(
                _weatherIcon(item.icon),
                width: 38,
                height: 38,
                errorBuilder: (_, _, _) =>
                const Icon(Icons.cloud, color: navy),
              ),
              Expanded(
                child: Text(
                  item.description,
                  style: const TextStyle(color: muted, fontSize: 12),
                ),
              ),
              Text(
                '${item.temperature.round()}°C',
                style: const TextStyle(
                  color: navy,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildError() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.cloud_off_rounded,
            color: navy,
            size: 55,
          ),
          const SizedBox(height: 14),
          const Text(
            'Weather unavailable',
            style: TextStyle(
              color: navy,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _errorMessage ?? 'Something went wrong.',
            textAlign: TextAlign.center,
            style: const TextStyle(color: muted, fontSize: 13),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () => _loadWeather(_selectedCity),
            icon: const Icon(Icons.refresh_rounded),
            label: const Text('Try Again'),
          ),
        ],
      ),
    );
  }

  Widget _buildDashboard() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildWeatherCard(),
        const SizedBox(height: 23),

        _sectionTitle('Weather Highlights'),
        const SizedBox(height: 12),
        _buildWeatherDetails(),

        const SizedBox(height: 15),
        _buildAqiCard(),

        const SizedBox(height: 25),
        _sectionTitle('How is the temperature today?'),
        const SizedBox(height: 10),
        _buildTemperatureGraph(),

        const SizedBox(height: 25),
        _sectionTitle('Hourly Forecast'),
        const SizedBox(height: 10),
        _buildHourlyForecast(),

        const SizedBox(height: 25),
        _buildSunriseSunset(),

        const SizedBox(height: 25),
        _sectionTitle(
          'Weather Prediction',
          action: 'See All',
          onTap: _openForecast,
        ),
        _buildForecastPreview(),

        const SizedBox(height: 14),
        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton.icon(
            onPressed: _openForecast,
            icon: const Icon(Icons.calendar_month_rounded),
            label: const Text('View 5-Day Forecast'),
            style: ElevatedButton.styleFrom(
              backgroundColor: orange,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(17),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F6),
      body: SafeArea(
        child: RefreshIndicator(
          color: navy,
          onRefresh: () => _loadWeather(_selectedCity),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(18, 15, 18, 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                const SizedBox(height: 24),
                const Text(
                  'Hello Roja 👋',
                  style: TextStyle(
                    color: navy,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Here is your weather update today.',
                  style: TextStyle(
                    color: navy.withValues(alpha: 0.55),
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 20),

                if (_isLoading)
                  const SizedBox(
                    height: 350,
                    child: LoadingWidget(),
                  )
                else if (_errorMessage != null)
                  _buildError()
                else if (_weather != null)
                    _buildDashboard(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
