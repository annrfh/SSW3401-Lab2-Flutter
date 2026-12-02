import 'package:flutter/material.dart';

class AppStyles {
  static const TextStyle headline = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.bold,
    color: Colors.black87,
  );

  // copyWith: reuse headline, change only what differs
  static final TextStyle cardTitle = headline.copyWith(fontSize: 18);
  static final TextStyle detailTitle = headline.copyWith(fontSize: 28);
  static final TextStyle sectionTitle = headline.copyWith(fontSize: 20);
}