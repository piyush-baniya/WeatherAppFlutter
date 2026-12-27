import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:weather_app/secrets.dart';
import 'package:weather_app/widgets/additional_information.dart';
import 'package:weather_app/widgets/main_weather_card.dart';
import 'package:weather_app/widgets/weather_forecast_cards.dart';
import 'package:http/http.dart' as http;

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  Future<Map<String, dynamic>> getCurrentWeather() async {
    try {
      String cityName = "Kathmandu";
      String countryCode = "Np";
      final res = await http.get(
        Uri.parse(
          "https://api.openweathermap.org/data/2.5/forecast?q=$cityName,$countryCode&APPID=$openWeatherAPIKey",
        ),
      );

      final data = jsonDecode(res.body);

      if (data['cod'] != '200') {
        throw data['message'];
      }

      return data;
    } catch (e) {
      throw e.toString();
    }
  }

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
        actions: [
          IconButton(
            onPressed: () {
              setState(() {});
            },
            icon: Icon(Icons.refresh),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: FutureBuilder(
          future: getCurrentWeather(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(
                child: Column(
                  children: [
                    CircularProgressIndicator.adaptive(),
                    Text(
                      "Loading Please Wait...",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              );
            }

            if (snapshot.hasError) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  snapshot.error.toString(),
                  style: TextStyle(color: Colors.red),
                ),
              );
            }

            final data = snapshot.data!;
            final currentTemp = data['list'][0]['main']['temp'];
            final sky = data['list'][0]['weather'][0]['main'];
            final currentHumidity = data['list'][0]['main']['humidity']
                .toString();
            final currentPressure = data['list'][0]['main']['pressure']
                .toString();
            final currentWindSpeed = data['list'][0]['wind']['speed']
                .toString();

            return Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // main card
                  MainWeatherCard(temp: currentTemp, weather: sky),
                  SizedBox(height: 20),

                  // weather forecast cards
                  WeatherForecastCards(forecastData: data),
                  const SizedBox(height: 20),

                  // Additional information
                  AdditionalInformation(
                    humidity: currentHumidity,
                    pressure: currentPressure,
                    windSpeed: currentWindSpeed,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
