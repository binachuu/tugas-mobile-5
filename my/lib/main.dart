import 'package:flutter/material.dart';
import 'package:my/chip_widget.dart';
import 'package:my/header_widget.dart';
import 'package:my/quest_widget.dart';

void main() {
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> questList = [
      {"title": "Kalahkan 3 Tikus", "reward": "20 MBG"},
      {"title": "Ambil Air Sungai", "reward": "10 XP"},
      {"title": "Bantu Nenek", "reward": "50 Gold"},
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text("My Kisah"),
        backgroundColor: const Color.fromARGB(255, 255, 159, 204),
      ),
      body: Padding(
        padding: const EdgeInsetsGeometry.all(12),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            HeaderWidget(
              name: "Monyet",
              role: "Pemburu THR",
              level: 999,
            ),
            const SizedBox(
              height: 8,
            ),
            Row(
              spacing: 8,
              children: [
                ChipWidget(
                  icon: Icons.favorite,
                  label: "HP",
                  value: 80,
                  color: Colors.red,
                ),
                ChipWidget(
                  icon: Icons.water_drop,
                  label: "MP",
                  value: 60,
                  color: Colors.blue,
                ),
                ChipWidget(
                  icon: Icons.shield,
                  label: "Shield",
                  value: 80,
                  color: Colors.orange,
                ),
              ],
            ),
            SizedBox(
              height: 8,
            ),
            Text(
              "Today's Quests",
              style: TextStyle(
                fontWeight: .bold,
                fontSize: 16,
              ),
            ),
            ...questList.map((quest) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: QuestWidget(
                  title: quest["title"]!,
                  reward: quest["reward"]!,
                )
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}
