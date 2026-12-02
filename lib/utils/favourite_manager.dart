
import 'package:flutter/material.dart';

class FavouriteManager {
  static final ValueNotifier<Set<String>> favourites =
  ValueNotifier<Set<String>>({});

  static void toggleFavourite(String animalName) {
    final updatedFavourites =
    Set<String>.from(favourites.value);

    if (updatedFavourites.contains(animalName)) {
      updatedFavourites.remove(animalName);
    } else {
      updatedFavourites.add(animalName);
    }

    favourites.value = updatedFavourites;
  }
}
