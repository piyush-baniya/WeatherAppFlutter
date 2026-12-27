import 'package:flutter/material.dart';

class AdditionalInformation extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Additional Information",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 6),
        Row(
          children: [
            Card(
              elevation: 6,
              child: SizedBox(
                width: 100,
                child: Column(
                  children: [
                    SizedBox(height: 8),
                    Icon(Icons.water_drop, size: 30),
                    SizedBox(height: 8),
                    Text("Humidity"),
                    SizedBox(height: 8),
                    Text(
                      "94",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                  ],
                ),
              ),
            ),

            Card(
              elevation: 6,
              child: SizedBox(
                width: 100,
                child: Column(
                  children: [
                    SizedBox(height: 8),
                    Icon(Icons.wind_power, size: 30),
                    SizedBox(height: 8),
                    Text("Wind Speed"),
                    SizedBox(height: 8),
                    Text(
                      "7.67",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                  ],
                ),
              ),
            ),

            Card(
              elevation: 6,
              child: SizedBox(
                width: 100,
                child: Column(
                  children: [
                    SizedBox(height: 8),
                    Icon(Icons.umbrella, size: 30),
                    SizedBox(height: 8),
                    Text("Pressure"),
                    SizedBox(height: 8),
                    Text(
                      "1006",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
