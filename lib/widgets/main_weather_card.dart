import 'dart:ui';

import 'package:flutter/material.dart';

class MainWeatherCard extends StatelessWidget {
  final temp;
  final weather;
  const new({super.key, required this.temp, required this.weather});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Card(
        elevation: 10,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Text(
                    "$temp K",
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                  Icon(
                    weather == 'Clouds' || weather == 'Rain'
                        ? Icons.cloud
                        : Icons.sunny,
                    size: 64,
                  ),
                  SizedBox(height: 16),
                  Text(weather, style: TextStyle(fontSize: 20)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
