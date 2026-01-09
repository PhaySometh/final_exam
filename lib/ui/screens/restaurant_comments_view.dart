// YOUR CODE
import 'package:final_exam/models/restaurant.dart';
import 'package:final_exam/ui/screens/restaurant_comments_form.dart';
import 'package:final_exam/ui/widgets/chip/restaurant_type_chip.dart';
import 'package:final_exam/ui/widgets/chip/stars_chip.dart';
import 'package:final_exam/ui/widgets/rating_stars.dart';
import 'package:flutter/material.dart';

class RestaurantCommentsView extends StatefulWidget {
  const RestaurantCommentsView({super.key, required this.restaurants});

  final Restaurant restaurants;

  @override
  State<RestaurantCommentsView> createState() => _RestaurantCommentsViewState();
}

class _RestaurantCommentsViewState extends State<RestaurantCommentsView> {
  late Restaurant restaurant;

  @override
  void initState() {
    super.initState();
    restaurant = widget.restaurants;
  }

  void onClickAdd() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: RestaurantCommentsForm(
            onSubmit: (comment) {
              setState(() {
                restaurant = Restaurant(
                  name: restaurant.name,
                  address: restaurant.address,
                  type: restaurant.type,
                  comment: [...(restaurant.comment ?? []), comment],
                );
              });
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context, restaurant);
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: DetailWidget(restaurants: restaurant),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          onClickAdd();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class DetailWidget extends StatefulWidget {
  const DetailWidget({super.key, required this.restaurants});

  final Restaurant restaurants;

  @override
  State<DetailWidget> createState() => _DetailWidgetState();
}

class _DetailWidgetState extends State<DetailWidget> {
  double get averageRating {
    if (widget.restaurants.comment == null ||
        widget.restaurants.comment!.isEmpty) {
      return 0.0;
    }
    final sum = widget.restaurants.comment!.fold<int>(
      0,
      (prev, comment) => prev + comment.star,
    );
    return sum / widget.restaurants.comment!.length;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: const BoxDecoration(
            color: Color.fromRGBO(100, 181, 246, 1),
          ),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                Text(
                  widget.restaurants.name,
                  style: const TextStyle(fontSize: 30),
                ),
                Text(widget.restaurants.address),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    RestaurantTypeChip(type: widget.restaurants.type),
                    const SizedBox(width: 10),
                    StarsChip(rating: averageRating),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        Expanded(
          child:
              widget.restaurants.comment == null ||
                  widget.restaurants.comment!.isEmpty
              ? Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Center(child: Text('No Comments Yet!')),
                )
              : ListView.builder(
                  itemCount: widget.restaurants.comment!.length,
                  itemBuilder: (context, index) {
                    final comment = widget.restaurants.comment![index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RatingStars(
                              rating: comment.star.toDouble(),
                              size: 20,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              comment.feedback,
                              style: const TextStyle(fontSize: 16),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
