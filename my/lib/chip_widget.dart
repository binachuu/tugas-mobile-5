import 'package:flutter/material.dart';

class ChipWidget extends StatelessWidget {
  final IconData icon;
  final String label;
  final int value;
  final Color color;

  const ChipWidget({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      decoration: BoxDecoration(
        color: color.withAlpha(30),
        borderRadius: .circular(14),
        border: Border.all(
          color: color,
        ),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: color,
            size: 18,
          ),
          SizedBox(
            width: 8,
          ),
          Text("$label: "),
          Text(
            "$value",
            style: TextStyle(fontWeight: .bold),
          ),
        ],
      ),
    );
  }
}