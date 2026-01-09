// Widget to display a restaurant type chip
import 'package:final_exam/models/restaurant_type.dart';
import 'package:flutter/material.dart';

class RestaurantTypeChip extends StatelessWidget {
  const RestaurantTypeChip({super.key, required this.type});

  final RestaurantType type;

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(type.name.toString().toUpperCase()),
      backgroundColor: type.color,
    );
  }
}
