// Widget to disaply a restaurant type chip
// Widget to disaply a restaurant stars chip

import 'package:flutter/material.dart';

class RestaurantTypeChip extends StatelessWidget {
  const RestaurantTypeChip({Key? key, required this.name, required this.color})
    : super(key: key);
  final String name;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Chip(label: Text(name), backgroundColor: color);
  }
}
