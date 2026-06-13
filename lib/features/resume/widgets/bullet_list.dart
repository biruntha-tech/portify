import 'package:flutter/material.dart';

class BulletList extends StatelessWidget {
  final List<String> items;
  final double fontSize;
  final Color color;
  final FontWeight? fontWeight;

  const BulletList({
    super.key,
    required this.items,
    this.fontSize = 12,
    this.color = Colors.black87,
    this.fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: items.map((line) => Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('• ',
                    style: TextStyle(
                        fontSize: fontSize + 2,
                        color: color,
                        fontWeight: FontWeight.bold)),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    line.trim(),
                    style: TextStyle(
                        fontSize: fontSize,
                        color: color,
                        fontWeight: fontWeight,
                        height: 1.3),
                  ),
                ),
              ],
            ),
          )).toList(),
    );
  }
}
