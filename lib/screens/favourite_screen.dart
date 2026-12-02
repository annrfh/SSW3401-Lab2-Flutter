import 'package:flutter/material.dart';
import '../models/animal_data.dart';
import '../utils/favourite_manager.dart';
import '../routes.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Favourites ❤️'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),

      body: ValueListenableBuilder<Set<String>>(
        valueListenable: FavouriteManager.favourites,
        builder: (context, favourites, child) {
          final favouriteAnimals = zooAnimals
              .where((animal) => favourites.contains(animal['name']))
              .toList();

          if (favouriteAnimals.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 80,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'No Favourites Yet!',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Explore animals and save your favourites.',
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: favouriteAnimals.length,
            itemBuilder: (context, index) {
              final animal = favouriteAnimals[index];

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: Image.asset(
                    animal['image']!,
                    width: 65,
                    height: 65,
                    fit: BoxFit.cover,
                  ),

                  title: Text(animal['name']!),

                  trailing: const Icon(
                    Icons.favorite,
                    color: Colors.red,
                  ),

                  onTap: () => Navigator.pushNamed(
                    context,
                    AppRoutes.animalDetail,
                    arguments: animal,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}