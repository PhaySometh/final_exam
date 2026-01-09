// Widget to display a restaurant stars chip
import 'package:flutter/material.dart';

class StarsChip extends StatelessWidget {
  const StarsChip({super.key, required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(rating.toStringAsFixed(1)),
      avatar: const Icon(Icons.star, color: Colors.amber),
    );
  }
}
