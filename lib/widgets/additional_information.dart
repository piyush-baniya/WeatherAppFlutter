import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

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
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              AdditionalInfoCard(),
              AdditionalInfoCard(),
              AdditionalInfoCard(),
            ],
          ),
        ),
      ],
    );
  }
}

class AdditionalInfoCard extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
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
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
