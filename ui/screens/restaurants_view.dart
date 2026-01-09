import 'package:final_exam/ui/screens/restaurant_comments_view.dart';
import 'package:final_exam/ui/widgets/chip/restaurant_type_chip.dart';
import 'package:final_exam/ui/widgets/chip/stars_chip.dart';
import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../theme.dart';

class RestaurantsView extends StatefulWidget {
  const RestaurantsView({super.key, required this.restaurants});

  final List<Restaurant> restaurants;
  // final List<int> ratingForEach;

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  // double calculateAverageStar(List<Restaurant> restaurants) {
  //   double total = 0;

  //   for (var restaurant in widgetrestaurants) {
  //     for (var comment in restaurant.comments) {
  //       total = total + comment.stars;
  //             return total / restaurant.comments.length;

  //     }
  //     return widget.ratingForEach.add(total);
  //   }
  // }

  // double get ratingSum => calculateAverageStar(widget.restaurants);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),

      body: widget.restaurants.isEmpty
          ? const Center(child: Text('No restaurant'))
          : ListView.builder(
              itemCount: widget.restaurants.length,
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.all(10.0),

                child: restaurantItem(
                  restaurant: widget.restaurants[index],
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => RestaurantCommentsView(
                          restaurant: widget.restaurants[index],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ), // YOUR CODE
    );
  }
}

class restaurantItem extends StatelessWidget {
  const restaurantItem({
    Key? key,
    required this.restaurant,
    required this.onTap,
  }) : super(key: key);
  final Restaurant restaurant;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        child: Container(
          width: 80,
          height: 100,
          decoration: BoxDecoration(color: Colors.grey),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [Text(restaurant.name)],
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Container(
                      child: Row(
                        children: [
                          // Chip(
                          //   avatar: Icon(Icons.star, size: 18),
                          //   // label: Text((calculateAverageStar(restaurant).)),
                          //   label: Text("0.0"),
                          // ),
                          StarsChip(numberRating: 0),
                          SizedBox(width: 10),
                          //   Container(
                          //   child: Text(restaurant.type.name, style: TextStyle( ))
                          // ),
                          // Chip(
                          //   label: Text(restaurant.type.name),
                          //   backgroundColor: restaurant.type.color,
                          // ),
                          RestaurantTypeChip(
                            name: restaurant.type.name,
                            color: restaurant.type.color,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
