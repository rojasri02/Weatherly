
import 'package:flutter/material.dart';

import '../utils/app_theme.dart';

class CitySearchScreen extends StatefulWidget {
  const CitySearchScreen({super.key});

  @override
  State<CitySearchScreen> createState() => _CitySearchScreenState();
}

class _CitySearchScreenState extends State<CitySearchScreen> {
  final TextEditingController _searchController =
  TextEditingController();

  final List<String> _popularCities = [
    'Madurai',
    'Chennai',
    'Coimbatore',
    'Bengaluru',
    'Mumbai',
    'Delhi',
    'Hyderabad',
    'Kochi',
  ];

  void _selectCity(String city) {
    if (city.trim().isEmpty) return;

    Navigator.pop(context, city.trim());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          'Search City',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppColors.background,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Find your city',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: AppColors.deepNavy,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Search weather information for any city.',
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.mutedText,
                ),
              ),
              const SizedBox(height: 25),

              TextField(
                controller: _searchController,
                textInputAction: TextInputAction.search,
                onSubmitted: _selectCity,
                decoration: InputDecoration(
                  hintText: 'Enter city name...',
                  prefixIcon: const Icon(
                    Icons.search_rounded,
                    color: AppColors.deepNavy,
                  ),
                  suffixIcon: IconButton(
                    onPressed: () {
                      _selectCity(_searchController.text);
                    },
                    icon: const Icon(
                      Icons.arrow_forward_rounded,
                      color: AppColors.deepNavy,
                    ),
                  ),
                  filled: true,
                  fillColor: AppColors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                'Popular Cities',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: AppColors.deepNavy,
                ),
              ),

              const SizedBox(height: 15),

              Expanded(
                child: ListView.separated(
                  itemCount: _popularCities.length,
                  separatorBuilder: (context, index) =>
                  const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final city = _popularCities[index];

                    return Material(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(16),
                      child: ListTile(
                        onTap: () => _selectCity(city),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        leading: Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: AppColors.skyBlue.withValues(
                              alpha: 0.5,
                            ),
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: const Icon(
                            Icons.location_city_rounded,
                            color: AppColors.deepNavy,
                          ),
                        ),
                        title: Text(
                          city,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            color: AppColors.deepNavy,
                          ),
                        ),
                        trailing: const Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 16,
                          color: AppColors.mutedText,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
