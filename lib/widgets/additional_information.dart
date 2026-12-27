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
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              AdditionalInfoCard(
                icon: Icons.water_drop,
                label: "Humidity",
                value: "91",
              ),

              AdditionalInfoCard(
                icon: Icons.air,
                label: "Wind Speed",
                value: "7.5",
              ),

              AdditionalInfoCard(
                icon: Icons.beach_access,
                label: "Pressure",
                value: "1000",
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class AdditionalInfoCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const new({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      child: SizedBox(
        width: 100,
        child: Column(
          children: [
            SizedBox(height: 8),
            Icon(icon, size: 30),
            SizedBox(height: 8),
            Text(label),
            SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
