import 'package:flutter/material.dart';

class RatingStars extends StatelessWidget {
  const RatingStars({
    super.key,
    required this.rating,
    this.size = 20,
    this.color = Colors.amber,
  });

  final double rating;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        if (index < rating.floor()) {
          // Full star
          return Icon(Icons.star, color: color, size: size);
        } else if (index < rating && rating - index >= 0.5) {
          // Half star
          return Icon(Icons.star_half, color: color, size: size);
        } else {
          // Empty star
          return Icon(Icons.star_border, color: color, size: size);
        }
      }),
    );
  }
}
