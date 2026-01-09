// YOUR CODE

import 'package:final_exam/models/restaurant_comment.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class RestaurantCommentsForm extends StatefulWidget {
  const RestaurantCommentsForm({super.key});

  @override
  State<RestaurantCommentsForm> createState() => _RestaurantCommentsFormState();
}

class _RestaurantCommentsFormState extends State<RestaurantCommentsForm> {
  final titleControler = TextEditingController();
  StarRating amountControler = StarRating.zero;
  final _formKey = GlobalKey<FormState>();

  // List<int> numberDropdown = [0, 1, 2, 3, 4, 5];
  @override
  void dispose() {
    super.dispose();
    titleControler.dispose();
  }

  void onCreate() {
    final title = titleControler.text;
    final amount = amountControler;

    if (_formKey.currentState!.validate()) {
      final RestaurantComment newComment = RestaurantComment(
        amount.rating,
        title,
      );

      Navigator.pop<RestaurantComment>(context, newComment);
    }
  }

  String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return "Enter a name";
    }

    return null; //valid
  }

  String? validatorRating(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Enter a rat";
    }

    final number = int.tryParse(value);
    if (number == null) {
      return "Enter a valid number";
    }

    if (number < 0) {
      return "Number cannot be negative";
    }

    if (number > 5) {
      return "Nnumber cannot be bigger then 5";
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 20),

            DropdownButtonFormField<StarRating>(
              // validator: validatorRating,
              initialValue: amountControler,
              items: StarRating.values
                  .map(
                    (g) => DropdownMenuItem<StarRating>(
                      value: g,
                      child: Row(
                        children: [
                          Container(width: 15, height: 15),
                          SizedBox(width: 10),
                          Text(g.rating.toString()),
                        ],
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    amountControler = value;
                  });
                }
              },
            ),

            TextFormField(
              validator: validateName,
              controller: titleControler,
              decoration: InputDecoration(label: Text("Any Feedback")),
              maxLength: 50,
            ),
            ElevatedButton(
              onPressed: onCreate,

              style: TextButton.styleFrom(
                backgroundColor: Colors.blue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                elevation: 8,
              ),

              child: Text("Comment"),
            ),
          ],
        ),
      ),
    );
  }
}
