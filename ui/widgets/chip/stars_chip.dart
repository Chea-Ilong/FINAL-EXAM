// Widget to disaply a restaurant stars chip

import 'package:flutter/material.dart';
class StarsChip extends StatelessWidget {
  const StarsChip({Key? key, required this.numberRating}) : super(key: key);
  final double numberRating;

  @override 
  Widget build(BuildContext context) {
    return Chip(avatar: Icon(Icons.star, size: 18), label: Text(numberRating.toString()));
  }
}
