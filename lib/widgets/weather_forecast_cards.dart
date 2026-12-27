import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class WeatherForecastCards extends StatelessWidget {
  final Map<String, dynamic> forecastData;
  const new({super.key, required this.forecastData});

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Weather Forecast",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(
              height: 120,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 6,
                itemBuilder: (context, index) {
                  final hourlyForecast = forecastData['list'][index + 1];
                  final hourlyTime = DateTime.parse(hourlyForecast['dt_txt']);
                  return HourlyForecastItem(
                    time: DateFormat.j().format(hourlyTime),
                    value: hourlyForecast['main']['temp'].toString(),
                    icon:
                        hourlyForecast['weather'][0]['main'] == 'Clouds' ||
                            hourlyForecast['weather'][0]['main'] == 'Rain'
                        ? Icons.cloud
                        : Icons.sunny,
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

class HourlyForecastItem extends StatelessWidget {
  final String time;
  final IconData icon;
  final String value;
  const new({
    super.key,
    required this.time,
    required this.icon,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      child: Container(
        width: 100,
        padding: const EdgeInsets.all(8.0),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
        child: Column(
          children: [
            Text(
              time,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 8),
            Icon(icon, size: 32),
            SizedBox(height: 8),
            Text("$value K"),
          ],
        ),
      ),
    );
  }
}
