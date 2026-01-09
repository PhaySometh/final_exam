import 'package:final_exam/models/restaurant_type.dart';
import 'package:final_exam/ui/screens/restaurant_comments_view.dart';
import 'package:final_exam/ui/widgets/chip/restaurant_type_chip.dart';
import 'package:final_exam/ui/widgets/chip/stars_chip.dart';
import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../theme.dart';

class RestaurantsView extends StatefulWidget {
  const RestaurantsView({super.key, required this.restaurants});

  final List<Restaurant> restaurants;

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  late List<Restaurant> restaurants;
  bool showOnlyKhmer = false;

  @override
  void initState() {
    super.initState();
    restaurants = widget.restaurants;
  }

  List<Restaurant> get filteredRestaurants {
    if (showOnlyKhmer) {
      return restaurants.where((r) => r.type == RestaurantType.khmer).toList();
    }
    return restaurants;
  }

  double getAverageRating(Restaurant restaurant) {
    if (restaurant.comment == null || restaurant.comment!.isEmpty) {
      return 0.0;
    }
    final sum = restaurant.comment!.fold<int>(
      0,
      (prev, comment) => prev + comment.star,
    );
    return sum / restaurant.comment!.length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 15, right: 20, top: 10),
            child: Row(
              children: [
                Checkbox(
                  value: showOnlyKhmer,
                  onChanged: (bool? value) {
                    setState(() {
                      showOnlyKhmer = value!;
                    });
                  },
                ),
                const Text("Show only Khmer restuarants"),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ListView.builder(
                itemCount: filteredRestaurants.length,
                itemBuilder: (context, index) {
                  final restaurant = filteredRestaurants[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: CustomWidget(
                      restaurant: restaurant,
                      averageRating: getAverageRating(restaurant),
                      onTap: () async {
                        final updatedRestaurant =
                            await Navigator.push<Restaurant>(
                              context,
                              MaterialPageRoute(
                                builder: (context) => RestaurantCommentsView(
                                  restaurants: restaurant,
                                ),
                              ),
                            );
                        if (updatedRestaurant != null) {
                          setState(() {
                            final originalIndex = restaurants.indexWhere(
                              (r) => r.name == updatedRestaurant.name,
                            );
                            if (originalIndex != -1) {
                              restaurants[originalIndex] = updatedRestaurant;
                            }
                          });
                        }
                      },
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CustomWidget extends StatelessWidget {
  const CustomWidget({
    super.key,
    required this.restaurant,
    required this.averageRating,
    required this.onTap,
  });

  final Restaurant restaurant;
  final double averageRating;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(restaurant.name, style: const TextStyle(fontSize: 20)),
              const SizedBox(height: 10),
              Row(
                children: [
                  StarsChip(rating: averageRating),
                  const SizedBox(width: 10),
                  RestaurantTypeChip(type: restaurant.type),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
