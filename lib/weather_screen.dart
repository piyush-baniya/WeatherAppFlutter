import 'package:flutter/material.dart';
import 'package:weather_app/widgets/additional_information.dart';
import 'package:weather_app/widgets/main_weather_card.dart';
import 'package:weather_app/widgets/weather_forecast_cards.dart';

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        forceMaterialTransparency: true,
        title: const Text(
          "Weather App",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.refresh))],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // main card
              MainWeatherCard(),
              SizedBox(height: 20),

              // weather forecast cards
              WeatherForecastCards(),
              const SizedBox(height: 20),

              // Additional information
              AdditionalInformation(),
            ],
          ),
        ),
      ),
    );
  }
}
