class RestaurantComment {
  int stars;
  String Feedback;

  RestaurantComment(this.stars, this.Feedback);
}

enum StarRating {
  zero(0),
  one(1),
  two(2),
  three(3),
  four(4),
  five(5);

  final int rating;
  const StarRating(this.rating);
}
