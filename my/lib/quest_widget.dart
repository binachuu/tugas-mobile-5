import 'package:flutter/material.dart';

class QuestWidget extends StatelessWidget {
  final String title;
  final String reward;

  const QuestWidget({
    super.key,
    required this.title,
    required this.reward,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Quest clicked!"),
          ),
        );
      },
      child: Ink(
        padding: .all(12),
        decoration: BoxDecoration(
          color: Colors.grey.withAlpha(14),
          borderRadius: .circular(14),
          border: .all(color: Colors.black.withAlpha(20)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(10),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.purpleAccent.withAlpha(12),
                borderRadius: .circular(12),
              ),
              child: Icon(
                Icons.task_alt,
                color: Colors.purpleAccent,
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: .bold,
                    ),
                  ),
                  SizedBox(
                    height: 2,
                  ),
                  Text("Reward: $reward"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
