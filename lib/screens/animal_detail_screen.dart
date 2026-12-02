import 'package:flutter/material.dart';
import '../utils/favourite_manager.dart';
import '../utils/app_styles.dart';

class AnimalDetailScreen extends StatelessWidget {
  const AnimalDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final animal = ModalRoute.of(context)!.settings.arguments
    as Map<String, String>;

    final animalName = animal['name']!;
    final imagePath = animal['image']!;
    final description = animal['description']!;

    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 320,
            pinned: true,
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(animalName),
              background: Hero(
                tag: 'animal-$animalName',
                child: Image.asset(imagePath, fit: BoxFit.cover),
              ),
            ),
            actions: [
              ValueListenableBuilder<Set<String>>(
                valueListenable: FavouriteManager.favourites,
                builder: (context, favourites, child) {
                  final isFavourite = favourites.contains(animalName);
                  return IconButton(
                    icon: Icon(
                      isFavourite ? Icons.favorite : Icons.favorite_border,
                      color: isFavourite ? Colors.redAccent : Colors.white,
                    ),
                    onPressed: () =>
                        FavouriteManager.toggleFavourite(animalName),
                  );
                },
              ),
            ],
          ),

          SliverToBoxAdapter(
            child: Transform.translate(
              offset: const Offset(0, -24),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(animalName, style: AppStyles.detailTitle),
                    const SizedBox(height: 12),
                    Text('About This Animal', style: AppStyles.sectionTitle),
                    const SizedBox(height: 8),
                    Text(
                      description,
                      style: const TextStyle(fontSize: 16, height: 1.5),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}