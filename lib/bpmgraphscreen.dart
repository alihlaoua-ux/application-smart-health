import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

class BpmGraphScreen extends StatefulWidget {
  const BpmGraphScreen({super.key});

  @override
  State<BpmGraphScreen> createState() => _BpmGraphScreenState();
}

class _BpmGraphScreenState extends State<BpmGraphScreen> {
  final dbRef = FirebaseDatabase.instance.ref("BPM/value");

  List<FlSpot> bpmSpots = [];

  @override
  void initState() {
    super.initState();

    // Lecture du BPM depuis bpm/value
    dbRef.onValue.listen((DatabaseEvent event) {
      final bpmData = event.snapshot.value;

      print("Valeur Firebase reçue : $bpmData");

      if (bpmData != null) {
        double bpm = double.tryParse(bpmData.toString()) ?? 0;

        // Créer deux points pour afficher une ligne horizontale
        setState(() {
          bpmSpots = [FlSpot(0, bpm), FlSpot(1, bpm)];
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Heart Rate Graph"),
        foregroundColor: Colors.white,
        backgroundColor: Color.fromRGBO(0, 74, 173, 1.0),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "Current BPM",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            Expanded(
              child: bpmSpots.isEmpty
                  ? const Center(child: Text("No BPM data found"))
                  : LineChart(
                      LineChartData(
                        minX: 0,
                        maxX: 1,
                        minY: 0,
                        maxY: 200,
                        titlesData: FlTitlesData(show: true),
                        gridData: FlGridData(show: true),
                        borderData: FlBorderData(show: true),

                        lineBarsData: [
                          LineChartBarData(
                            spots: bpmSpots,
                            isCurved: false,
                            dotData: FlDotData(show: true),
                            color: Colors.red,
                            barWidth: 4,
                          ),
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
