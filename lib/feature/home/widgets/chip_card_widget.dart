import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class CategoryChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const CategoryChip({
    super.key,
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Chip(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        avatar: Icon(icon, color: Colors.deepOrange),
        label: Text(label),
        backgroundColor: Colors.white,
      ),
    );
  }
}
