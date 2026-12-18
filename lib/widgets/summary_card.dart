import 'package:flutter/material.dart';

class SummaryCard extends StatelessWidget {
  final String value;
  final String label;
  final Color background;
  final Color labelColor;

  const SummaryCard({
    super.key,
    required this.value,
    required this.label,
    required this.background,
    required this.labelColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: const TextStyle(fontSize: 34, fontWeight: FontWeight.w800, color: Color(0xFF3B2A20)),
          ),
          Text(label, style: TextStyle(fontSize: 13, color: labelColor)),
        ],
      ),
    );
  }
}