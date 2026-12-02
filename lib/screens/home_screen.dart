import 'package:flutter/material.dart';
import '../models/animal_data.dart';
import '../routes.dart';
import '../utils/app_assets.dart';
import '../utils/app_styles.dart';
import '../utils/favourite_manager.dart';
import '../widgets/animal_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'ZooMate 🐾',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildBanner(context),
            const SizedBox(height: 20),
            _buildStats(),
            const SizedBox(height: 24),
            _buildSectionHeader(context, 'Meet the Animals'),
            const SizedBox(height: 12),
            _buildCarousel(context),
            const SizedBox(height: 24),
            _buildAnimalOfTheDay(context),
          ],
        ),
      ),
    );
  }

  // Hero banner with gradient overlay and call-to-action
  Widget _buildBanner(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: SizedBox(
          height: 220,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(AppAssets.lion, fit: BoxFit.cover),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black87],
                  ),
                ),
              ),
              Positioned(
                left: 20,
                right: 20,
                bottom: 20,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome to ZooMate!',
                      style: AppStyles.headline.copyWith(
                        color: Colors.white,
                        fontSize: 24,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Discover amazing animals every day.',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      onPressed: () =>
                          Navigator.pushNamed(context, AppRoutes.explore),
                      icon: const Icon(Icons.pets),
                      label: const Text('Explore Animals'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Two live stat tiles
  Widget _buildStats() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: _StatTile(
              icon: Icons.pets,
              label: 'Animals',
              value: zooAnimals.length.toString(),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ValueListenableBuilder<Set<String>>(
              valueListenable: FavouriteManager.favourites,
              builder: (context, favourites, _) => _StatTile(
                icon: Icons.favorite,
                label: 'Favourites',
                value: favourites.length.toString(),
                color: Colors.red,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: AppStyles.sectionTitle),
          TextButton(
            onPressed: () => Navigator.pushNamed(context, AppRoutes.explore),
            child: const Text('See all'),
          ),
        ],
      ),
    );
  }

  // Horizontal carousel reusing AnimalCard
  Widget _buildCarousel(BuildContext context) {
    return SizedBox(
      height: 200,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: zooAnimals.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final animal = zooAnimals[index];
          return SizedBox(
            width: 150,
            child: AnimalCard(
              name: animal['name']!,
              imagePath: animal['image']!,
              onTap: () => Navigator.pushNamed(
                context,
                AppRoutes.animalDetail,
                arguments: animal,
              ),
            ),
          );
        },
      ),
    );
  }

  // Animal of the Day: tap to open detail
  Widget _buildAnimalOfTheDay(BuildContext context) {
    final animal = zooAnimals.first; // Capybara

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Animal of the Day', style: AppStyles.sectionTitle),
          const SizedBox(height: 12),
          Card(
            clipBehavior: Clip.antiAlias,
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: InkWell(
              onTap: () => Navigator.pushNamed(
                context,
                AppRoutes.animalDetail,
                arguments: animal,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    AppAssets.capybara,
                    width: double.infinity,
                    height: 180,
                    fit: BoxFit.cover,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Meet the Capybara!',
                          style: AppStyles.headline.copyWith(fontSize: 22),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Capybaras are the largest rodents in the world. '
                              'They are friendly animals that love swimming!',
                          style: TextStyle(fontSize: 15, height: 1.4),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Small reusable stat tile
class _StatTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatTile({
    required this.icon,
    required this.label,
    required this.value,
    this.color = Colors.green,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color.withValues(alpha: 0.12),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: AppStyles.headline.copyWith(fontSize: 22),
              ),
              Text(label, style: const TextStyle(color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }
}