# 🌦️ Weather App

A simple weather app built with Flutter and Dart. It shows weather information for Kathmandu, Nepal, using the OpenWeatherMap API.

This is my first Flutter project. I built it to learn Flutter, create reusable widgets, and work with APIs.

## 📱 App Screenshot

<p align="center">
  <img src="assets/weather_App_Home.png" alt="Weather App home screen" width="320">
</p>

## ✨ Features

- View the latest temperature and weather conditions.
- View the next six weather forecasts in 3-hour intervals.
- See humidity, wind speed, and atmospheric pressure.
- Refresh weather data with the refresh button.
- View loading and error messages when fetching weather data.
- Enjoy a simple dark-themed user interface.

Temperatures are displayed in Kelvin (K). The app currently uses Kathmandu as its default location.

## 🛠️ Technologies Used

- **Flutter** – for building the user interface.
- **Dart** – the programming language used in the app.
- **OpenWeatherMap API** – for getting weather forecast data.
- **HTTP** – for sending API requests.
- **Intl** – for formatting forecast times.

## 🚀 Getting Started

### Requirements

Before running the project, make sure you have:

- [Flutter SDK](https://docs.flutter.dev/get-started/install) with Dart 3.13.1 or a compatible newer 3.x version.
- Git.
- An emulator or a connected device.
- An internet connection.
- An [OpenWeatherMap API key](https://home.openweathermap.org/api_keys).

### Installation

**1. Clone the repository.**

```bash
git clone https://github.com/piyush-baniya/WeatherAppFlutter.git
cd WeatherAppFlutter
```

**2. Install the dependencies.**

```bash
flutter pub get
```

**3. Set up your API key.**

Create a file named `secrets.dart` inside the `lib` folder and add the following code:

```dart
const String openWeatherAPIKey = 'YOUR_API_KEY';
```

Replace `YOUR_API_KEY` with your own OpenWeatherMap API key.

Do not upload your API key to GitHub. Keep `lib/secrets.dart` in your local project only.

**4. Run the app.**

Start an emulator or connect a device, then run:

```bash
flutter run
```

## 📂 Project Structure

```text
WeatherAppFlutter/
├── assets/
│   └── weather_App_Home.png
├── lib/
│   ├── widgets/
│   │   ├── additional_information.dart
│   │   ├── main_weather_card.dart
│   │   └── weather_forecast_cards.dart
│   ├── main.dart
│   ├── weather_screen.dart
│   └── secrets.dart (create locally)
├── pubspec.yaml
└── README.md
```

- `main.dart` – starts the Flutter application.
- `weather_screen.dart` – fetches weather data and displays the home screen.
- `widgets/` – contains reusable widgets for the weather cards and additional information.
- `assets/` – contains the app screenshot.
- `pubspec.yaml` – contains project settings and dependencies.

## 📖 How to Use

1. Open the app and wait for the weather data to load.
2. Check the temperature and weather conditions on the main card.
3. Scroll the forecast cards horizontally to see upcoming weather.
4. Check the additional information for humidity, wind speed, and pressure.
5. Tap the refresh button to update the weather data.

## 👨‍💻 Developer

Built by [Piyush Baniya](https://github.com/piyush-baniya).

If you like this project, feel free to give it a ⭐ on GitHub.
