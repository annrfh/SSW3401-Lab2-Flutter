import 'package:flutter/material.dart';
import 'screens/main_navigation.dart';
import 'screens/explore_screen.dart';
import 'screens/animal_detail_screen.dart';

class AppRoutes {
  static const String home = '/';
  static const String explore = '/explore';
  static const String animalDetail = '/animal-detail';

  static Map<String, WidgetBuilder> get routes => {
    home: (context) => const MainNavigation(),
    explore: (context) => const ExploreScreen(),
    animalDetail: (context) => const AnimalDetailScreen(),
  };
}