import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

import 'bpmgraphscreen.dart';
import 'chatbotscreen.dart';
import 'profilescreen.dart';
import 'healthtipsScreen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  // Firebase reference pour current BPM
  final DatabaseReference bpmRef = FirebaseDatabase.instance.ref("BPM/value");

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      _dashboardMainContent(),
      const BpmGraphScreen(),
      const ChatbotScreen(),
      const ProfileScreen(),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Smart Health Assistant"),
        foregroundColor: Colors.white,
        backgroundColor: const Color.fromRGBO(0, 74, 173, 1.0),
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: const Color.fromRGBO(0, 74, 173, 1.0),
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Dashboard"),
          BottomNavigationBarItem(
            icon: Icon(Icons.monitor_heart),
            label: "BPM",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: "Chatbot"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }

  // DASHBOARD PRINCIPAL
  Widget _dashboardMainContent() {
    return StreamBuilder<DatabaseEvent>(
      stream: bpmRef.onValue,
      builder: (context, snapshot) {
        int BPM = 0;
        String status = "Loading...";

        if (snapshot.hasData && snapshot.data != null) {
          final value = snapshot.data!.snapshot.value;

          // Lecture sécurisée du BPM
          if (value != null) {
            if (value is int) {
              BPM = value;
            } else if (value is String) {
              BPM = int.tryParse(value) ?? 0;
            } else if (value is Map && value['bpm'] != null) {
              BPM = int.tryParse(value['bpm'].toString()) ?? 0;
            }
          }

          // Définition du statut
          if (BPM < 60) {
            status = "Low";
          } else if (BPM <= 100) {
            status = "Normal";
          } else {
            status = "High";
          }
        }

        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Card pour le BPM
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text(
                      "Current Heart Rate",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      BPM == 0 ? "..." : "$BPM BPM",
                      style: const TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      status,
                      style: TextStyle(
                        color: status == "Normal"
                            ? Colors.green
                            : Colors.orange,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                "Quick Actions",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              // Boutons rapides
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _actionButton(
                    icon: Icons.show_chart,
                    label: "BPM Graph",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const BpmGraphScreen(),
                        ),
                      );
                    },
                  ),
                  _actionButton(
                    icon: Icons.chat,
                    label: "AI Chatbot",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ChatbotScreen(),
                        ),
                      );
                    },
                  ),
                  _actionButton(
                    icon: Icons.favorite,
                    label: "Health Tips",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const HealthTipsScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _actionButton({
    required IconData icon,
    required String label,
    required Function onTap,
  }) {
    return InkWell(
      onTap: () => onTap(),
      child: Container(
        width: 100,
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.blue.shade50,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, size: 35, color: const Color.fromRGBO(0, 74, 173, 1.0)),
            const SizedBox(height: 10),
            Text(label, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
