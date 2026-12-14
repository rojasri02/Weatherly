
import 'package:flutter/material.dart';
import '../models/weather_model.dart';
import '../utils/app_theme.dart';

class WeatherCard extends StatelessWidget {
  final WeatherModel weather;

  const WeatherCard({
    super.key,
    required this.weather,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            AppColors.skyBlue,
            Color(0xFFE5F3F1),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.location_on_rounded,
                color: AppColors.deepNavy,
                size: 19,
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  '${weather.cityName}, ${weather.country}',
                  style: const TextStyle(
                    color: AppColors.deepNavy,
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const Icon(
                Icons.wb_sunny_rounded,
                color: Color(0xFFE69A55),
                size: 27,
              ),
            ],
          ),

          const SizedBox(height: 22),

          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${weather.temperature.round()}°',
                      style: const TextStyle(
                        color: AppColors.deepNavy,
                        fontSize: 68,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    Text(
                      weather.description.toUpperCase(),
                      style: const TextStyle(
                        color: AppColors.deepNavy,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Feels like ${weather.feelsLike.round()}°C',
                      style: const TextStyle(
                        color: AppColors.deepNavy,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              Image.network(
                'https://openweathermap.org/img/wn/${weather.icon}@4x.png',
                width: 125,
                height: 125,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.cloud_rounded,
                    size: 95,
                    color: AppColors.deepNavy,
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
