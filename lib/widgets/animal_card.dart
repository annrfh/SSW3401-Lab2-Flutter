import 'package:flutter/material.dart';
import '../utils/app_styles.dart';
import '../utils/favourite_manager.dart';

class AnimalCard extends StatelessWidget {
  final String name;
  final String imagePath;
  final VoidCallback onTap;

  const AnimalCard({
    super.key,
    required this.name,
    required this.imagePath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        clipBehavior: Clip.antiAlias,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Hero(
              tag: 'animal-$name',
              child: Image.asset(imagePath, fit: BoxFit.cover),
            ),

            // Dark gradient so the name is readable
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.center,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black87],
                ),
              ),
            ),

            // Favourite heart
            Positioned(
              top: 8,
              right: 8,
              child: ValueListenableBuilder<Set<String>>(
                valueListenable: FavouriteManager.favourites,
                builder: (context, favourites, _) {
                  final isFav = favourites.contains(name);
                  return GestureDetector(
                    onTap: () => FavouriteManager.toggleFavourite(name),
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isFav ? Icons.favorite : Icons.favorite_border,
                        color: isFav ? Colors.red : Colors.grey,
                        size: 20,
                      ),
                    ),
                  );
                },
              ),
            ),

            // Name
            Positioned(
              left: 12,
              right: 12,
              bottom: 12,
              child: Text(
                name,
                style: AppStyles.cardTitle.copyWith(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}