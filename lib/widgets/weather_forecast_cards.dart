import 'package:flutter/material.dart';

class WeatherForecastCards extends StatelessWidget {
  const new({super.key});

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
            SizedBox(height: 6),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  HourlyForecastItem(
                    time: "3:00",
                    icon: Icons.cloud,
                    value: "301.7",
                  ),

                  HourlyForecastItem(
                    time: "4:00",
                    icon: Icons.cloud,
                    value: "301.7",
                  ),

                  HourlyForecastItem(
                    time: "5:00",
                    icon: Icons.cloud,
                    value: "301.7",
                  ),

                  HourlyForecastItem(
                    time: "6:00",
                    icon: Icons.cloud,
                    value: "301.7",
                  ),

                  HourlyForecastItem(
                    time: "7:00",
                    icon: Icons.cloud,
                    value: "301.7",
                  ),

                  HourlyForecastItem(
                    time: "8:00",
                    icon: Icons.cloud,
                    value: "301.7",
                  ),
                ],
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
            ),
            SizedBox(height: 8),
            Icon(icon, size: 32),
            SizedBox(height: 8),
            Text(value),
          ],
        ),
      ),
    );
  }
}
