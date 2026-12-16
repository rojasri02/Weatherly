# 🌤️ Weatherly – Real-Time Weather Forecast App

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.50.2-blue?logo=flutter" />
  <img src="https://img.shields.io/badge/Dart-3.14.2-blue?logo=dart" />
  <img src="https://img.shields.io/badge/Platform-Android-green?logo=android" />
  <img src="https://img.shields.io/badge/API-OpenWeatherMap-orange" />
  <img src="https://img.shields.io/badge/Status-Completed-success" />
</p>

## 📌 Project Overview

Weatherly is a Flutter-based Android weather application developed using Dart and OpenWeatherMap APIs.

The application provides real-time weather information, air quality details, hourly weather updates, and a 5-day weather forecast.

Users can search for different cities and view their weather conditions, including temperature, feels-like temperature, humidity, wind speed, atmospheric pressure, visibility, sunrise, and sunset timings.

Weatherly also includes an interactive temperature chart to visualize upcoming temperature changes.

The application features a colorful, modern weather-themed user interface with illustrated weather cards, rounded layouts, pastel colors, and simple navigation.

## ✨ Key Features

- **Real-Time Weather:** Displays current weather information for the selected city.
- **City Search:** Search for different cities and retrieve their weather information.
- **Temperature Details:** Displays current temperature and feels-like temperature.
- **Weather Conditions:** Shows weather descriptions and weather icons.
- **Air Quality Index (AQI):** Retrieves air quality information using the OpenWeatherMap Air Pollution API.
- **Humidity:** Displays current humidity percentage.
- **Wind Speed:** Displays current wind speed.
- **Atmospheric Pressure:** Shows atmospheric pressure.
- **Visibility:** Displays visibility distance in kilometers.
- **Sunrise & Sunset:** Displays sunrise and sunset timings.
- **Hourly Forecast:** Displays upcoming hourly weather conditions.
- **5-Day Forecast:** Provides weather predictions for the next five days.
- **Temperature Chart:** Visualizes temperature changes using forecast data.
- **Refresh Weather:** Allows users to reload weather information.
- **Loading Indicator:** Displays loading feedback while retrieving API data.
- **Error Handling:** Handles API errors and unavailable weather information.

## 🛠️ Technologies Used

| Technology / Package | Purpose |
|---|---|
| Flutter | Android application development |
| Dart | Programming language |
| Android Studio | Development environment |
| OpenWeatherMap Current Weather API | Current weather information |
| OpenWeatherMap 5-Day Forecast API | Weather forecast information |
| OpenWeatherMap Air Pollution API | Air Quality Index information |
| http | HTTP requests and REST API integration |
| intl | Date and time formatting |
| fl_chart | Temperature chart visualization |
| geolocator | Location-related functionality and package support |
| Material Design | User interface components |

## 🎨 UI Theme – Colorful Illustrated Weather

Weatherly follows a colorful and modern weather dashboard design.

**Design Features**

- Clean and light background.
- Sky-blue weather cards.
- Sun and cloud illustrations.
- Orange temperature graph.
- Blue AQI card.
- Green rainy-weather illustration.
- Rounded cards with soft shadows.
- Dark navy text.
- Pastel colors and weather-related icons.

**Color Palette**

| Color | Hex Code |
|---|---|
| Sky Blue | `#87CEEB` |
| Soft Orange | `#FFA45B` |
| Navy | `#26364A` |
| Muted Grey | `#8793A0` |
| Light Background | `#F7F8FA` |

## ⚙️ How the Application Works

Weatherly retrieves weather information through REST API requests.

### 1. Current Weather Information

1. The user opens the Weatherly application.
2. The application requests current weather information for the selected city.
3. The OpenWeatherMap API returns weather data in JSON format.
4. The application parses the response using the WeatherModel.
5. The dashboard displays the current weather information.

### 2. City Search

1. The user opens the City Search screen.
2. The user enters a city name.
3. The application requests weather information for that city.
4. The API returns the corresponding weather details.
5. The application displays the selected city's weather result.

### 3. Air Quality Index (AQI)

1. The application obtains the selected city's latitude and longitude from the weather response.
2. It sends a request to the OpenWeatherMap Air Pollution API.
3. The API returns the Air Quality Index.
4. The application displays the AQI value and corresponding category.

### 4. Weather Forecast

1. The application requests forecast data from the OpenWeatherMap 5-Day Forecast API.
2. The API returns forecast information at 3-hour intervals.
3. The application parses the response using the ForecastModel.
4. Hourly forecast information is displayed.
5. Forecast information is used to display the 5-day forecast and temperature chart.

### 5. Additional Weather Details

The dashboard displays:

- Humidity
- Wind Speed
- Atmospheric Pressure
- Visibility
- Sunrise
- Sunset

If a value is unavailable, the application displays an unavailable message instead of showing fabricated information.

## 🔄 Application Workflow

```text
                 Start
                   |
                   v
              Splash Screen
                   |
                   v
           Weather Dashboard
                   |
                   v
          Request Weather Data
                   |
                   v
          OpenWeatherMap API
                   |
                   v
              JSON Response
                   |
                   v
             Parse Weather
                   |
                   v
          Display Dashboard
                   |
          +--------+---------+
          |        |         |
          v        v         v
       Refresh   City      Forecast
                 Search
                   |
                   v
             Enter City Name
                   |
                   v
             Fetch City Data
                   |
                   v
            Display Weather
                   |
                   v
              Updated Data
```

## 📱 Application Screens

| Screen | Description |
|---|---|
| Splash Screen | Displays the Weatherly application introduction. |
| Weather Dashboard | Displays current weather and main weather information. |
| Weather Details | Displays AQI, humidity, wind, pressure, visibility, sunrise and sunset. |
| City Search | Allows users to search for different cities. |
| Search Result | Displays weather information for the selected city. |
| Forecast Screen | Displays hourly and 5-day weather forecasts. |

## 📸 Application Screenshots

### 1. Splash Screen

![Weatherly Splash Screen](screenshots/splash.png)

### 2. Weather Dashboard

![Weatherly Dashboard](screenshots/dashboard.png)

### 3. Weather Details

![Weatherly Weather Details](screenshots/weather%20details.png)

### 4. City Search

![Weatherly City Search](screenshots/citysearch.png)

### 5. Selected City Weather Result

![Weatherly Search Result](screenshots/result.png)

### 6. Weather Forecast

![Weatherly Forecast](screenshots/forecast.png)

## 📂 Project Structure

```text
weatherly/
│
├── android/
│
├── assets/
│
├── lib/
│   │
│   ├── main.dart
│   │
│   ├── models/
│   │   ├── weather_model.dart
│   │   └── forecast_model.dart
│   │
│   ├── screens/
│   │   ├── splash_screen.dart
│   │   ├── dashboard_screen.dart
│   │   ├── city_search_screen.dart
│   │   └── forecast_screen.dart
│   │
│   ├── services/
│   │   ├── weather_api_service.dart
│   │   ├── forecast_api_service.dart
│   │   └── air_quality_api_service.dart
│   │
│   ├── utils/
│   │   └── app_theme.dart
│   │
│   └── widgets/
│       ├── loading_widget.dart
│       ├── temperature_chart.dart
│       └── weather_card.dart
│
├── screenshots/
│   ├── citysearch.png
│   ├── dashboard.png
│   ├── forecast.png
│   ├── result.png
│   ├── splash.png
│   └── weather details.png
│
├── pubspec.yaml
├── pubspec.lock
├── .gitignore
└── README.md
```

## 🚀 Installation and Setup

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio
- Android Emulator or Android Device
- OpenWeatherMap API Key

### Step 1: Clone the Repository

```bash
git clone https://github.com/rojasri02/Weatherly-Flutter-Weather-App.git
```

### Step 2: Navigate to the Project Directory

```bash
cd Weatherly-Flutter-Weather-App
```

### Step 3: Install Dependencies

```bash
flutter pub get
```

### Step 4: Configure the API Key

1. Create an account on [OpenWeatherMap](https://openweathermap.org/).
2. Generate an API key.
3. Keep the API key private.

Weatherly reads the API key using Dart environment variables.

The API key is not hardcoded in the application source files.

### Step 5: Run the Application

Replace `YOUR_OPENWEATHER_API_KEY` with your own API key.

```bash
flutter run --dart-define=OPENWEATHER_API_KEY=YOUR_OPENWEATHER_API_KEY
```

## 📖 How to Use the Application

1. Launch Weatherly on an Android device or emulator.
2. Wait for the current weather information to load.
3. View the current temperature and weather condition.
4. Scroll down to view AQI and additional weather details.
5. Check humidity, wind speed, pressure, and visibility.
6. View sunrise and sunset timings.
7. Check the hourly forecast.
8. View temperature changes in the temperature chart.
9. Open the City Search screen.
10. Enter a city name to search for its weather.
11. View the selected city's weather result.
12. Open the Forecast screen.
13. View the upcoming 5-day weather forecast.
14. Use the refresh option to retrieve updated weather information.

## 🧪 Testing

The following functionalities were tested using the Android Emulator:

- Current weather data retrieval.
- City search functionality.
- Selected city weather updates.
- AQI retrieval.
- Humidity display.
- Wind speed display.
- Atmospheric pressure display.
- Visibility display.
- Sunrise and sunset timings.
- Hourly forecast.
- 5-day forecast.
- Temperature chart.
- Weather refresh functionality.
- API loading and response handling.

## 📦 Build APK

To generate a release APK, run:

```bash
flutter build apk --release --dart-define=OPENWEATHER_API_KEY=YOUR_OPENWEATHER_API_KEY
```

**APK Output Location**

```text
build/app/outputs/flutter-apk/app-release.apk
```

The generated APK can be transferred to a compatible Android device for installation.

**Security Note:** A key passed through `--dart-define` is not a secure secret once included in a distributed APK. Do not commit the key to GitHub. Apply API restrictions and monitor API usage.

## 🎯 Project Objectives

- To develop an Android application using Flutter and Dart.
- To understand REST API integration.
- To retrieve real-time weather information.
- To implement JSON parsing and data models.
- To implement city-based weather search.
- To integrate Air Quality Index information.
- To visualize weather forecast data using charts.
- To develop a user-friendly mobile application.

## 🔮 Future Enhancements

- UV Index integration.
- Weather notifications and alerts.
- Weather widgets.
- Weather maps.
- Additional weather analytics.

## 👩‍💻 Developed By

**Rojasri K**

B.Tech – Information Technology

GitHub: [rojasri02](https://github.com/rojasri02)

## ⭐ Support

If you find this project useful, consider giving this repository a star on GitHub!
