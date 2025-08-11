import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

Widget ratingWidet() {
  return RatingBarIndicator(
    rating: 4.2, // your average rating
    itemBuilder: (context, index) => const Icon(
      Icons.star,
      color: Colors.amber,
    ),
    itemCount: 5,
    itemSize: 18.0,
    direction: Axis.horizontal,
  );
}
