// YOUR CODE
import 'package:final_exam/models/restaurant.dart';
import 'package:final_exam/models/restaurant_comment.dart';
import 'package:final_exam/ui/screens/restaurant_comments_form.dart';
import 'package:final_exam/ui/screens/restaurants_view.dart';
import 'package:final_exam/ui/widgets/chip/restaurant_type_chip.dart';
import 'package:final_exam/ui/widgets/chip/stars_chip.dart';
import 'package:flutter/material.dart';

class RestaurantCommentsView extends StatefulWidget {
  RestaurantCommentsView({Key? key, required this.restaurant})
    : super(key: key);
  final Restaurant restaurant;
  

  @override
  _RestaurantCommentsViewState createState() => _RestaurantCommentsViewState();
}

class _RestaurantCommentsViewState extends State<RestaurantCommentsView> {
  double get ratingSum => calculateAverageStar(widget.restaurant);

  double calculateAverageStar(Restaurant restaurant) {
    double total = 0;
    for (var comment in restaurant.comments) {
      total = total + comment.stars;
    }
    return total/restaurant.comments.length;
  }

  void _onCreate() async {
    RestaurantComment? result = await showModalBottomSheet<RestaurantComment>(
      isScrollControlled: false,
      context: context,
      builder: (c) => const RestaurantCommentsForm(),
    );

    if (result != null) {
      setState(() {
        widget.restaurant.comments.add(result);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.amber),
      body: Padding(
        padding: EdgeInsetsGeometry.all(10),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(widget.restaurant.name),
            SizedBox(height: 10),
            Text(widget.restaurant.address),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              // children: [
              //   Icon(Icons.star),
              //   Text("0.0", style: TextStyle()),
              //   SizedBox(width: 10),
              //   Container(
              //     child: Text(widget.restaurant.type.name, style: TextStyle()),
              //   ),

              //
              children: [
                // Chip(
                //   avatar: Icon(Icons.star, size: 18),
                //   // label: Text((calculateAverageStar(restaurant).)),
                //   label: Text("0.0"),
                // ),
                StarsChip(numberRating: ratingSum),
                SizedBox(width: 10),
                //   Container(
                //   child: Text(restaurant.type.name, style: TextStyle( ))
                // ),
                // Chip(
                //   label: Text(restaurant.type.name),
                //   backgroundColor: restaurant.type.color,
                // ),
                RestaurantTypeChip(
                  name: widget.restaurant.type.name,
                  color: widget.restaurant.type.color,
                ),
              ],
            ),
            SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: widget.restaurant.comments.length,
                itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: commentCard(
                    restaurantComment: widget.restaurant.comments[index],
                  ),
                ),
              ),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [AddButton(onTap: _onCreate)],
            ),
          ],
        ),
      ),
    );
  }
}

class commentCard extends StatefulWidget {
  commentCard({Key? key, required this.restaurantComment}) : super(key: key);
  RestaurantComment restaurantComment;
  @override
  _commentCardState createState() => _commentCardState();
}

class _commentCardState extends State<commentCard> {
  @override
  Widget build(BuildContext context) {
    return ListTile(
      tileColor: Colors.grey,
      leading: Container(width: 15, height: 15),
      title: Text(widget.restaurantComment.Feedback),
      trailing: Text(widget.restaurantComment.stars.toString()),
    );
  }
}

class AddButton extends StatelessWidget {
  final void Function() onTap;

  const AddButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,

      style: TextButton.styleFrom(
        backgroundColor: Colors.cyan,
        padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 30),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        elevation: 8,
      ),

      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.add, color: Colors.white, size: 25),

          const SizedBox(width: 6),
        ],
      ),
    );
  }
}
