import 'package:flutter/material.dart';

class HealthTipsScreen extends StatelessWidget {
  const HealthTipsScreen({super.key});

  final List<Map<String, String>> tips = const [
    {
      "title": "Stay Hydrated",
      "desc":
          "Drink at least 6–8 cups of water a day to maintain proper body functions.",
    },
    {
      "title": "Regular Exercise",
      "desc": "Aim for a minimum of 30 minutes of physical activity daily.",
    },
    {
      "title": "Healthy Diet",
      "desc":
          "Eat more fruits, vegetables, whole grains, and avoid excessive sugar.",
    },
    {
      "title": "Sleep Well",
      "desc": "Try to get 7–8 hours of good sleep every night.",
    },
    {
      "title": "Reduce Stress",
      "desc":
          "Practice meditation, breathing exercises, or relaxation techniques.",
    },
    {
      "title": "Monitor Heart Rate",
      "desc": "Check your heart rate regularly to detect anomalies early.",
    },
    {
      "title": "Avoid Smoking",
      "desc": "Smoking increases risk of heart disease, stroke, and cancer.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Health Tips"),
        foregroundColor: Colors.white,
        backgroundColor: Color.fromRGBO(0, 74, 173, 1.0),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: tips.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 3,
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tips[index]["title"]!,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color.fromRGBO(0, 74, 173, 1.0),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    tips[index]["desc"]!,
                    style: const TextStyle(fontSize: 16, color: Colors.black87),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
