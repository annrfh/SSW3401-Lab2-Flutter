import 'package:flutter/material.dart';
import '../models/animal_data.dart';
import '../widgets/animal_card.dart';
import '../routes.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  String searchText = '';

  @override
  Widget build(BuildContext context) {
    final filteredAnimals = zooAnimals.where((animal) {
      return animal['name']!
          .toLowerCase()
          .contains(searchText.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Explore Animals'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: (value) => setState(() => searchText = value),
              decoration: InputDecoration(
                hintText: 'Search animals...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: filteredAnimals.isEmpty
                ? const Center(child: Text('No animals found!'))
                : LayoutBuilder(
              builder: (context, constraints) {
                final columns = constraints.maxWidth > 600 ? 4 : 2;

                return GridView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: filteredAnimals.length,
                  gridDelegate:
                  SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.75,
                  ),
                  itemBuilder: (context, index) {
                    final animal = filteredAnimals[index];

                    return AnimalCard(
                      name: animal['name']!,
                      imagePath: animal['image']!,
                      onTap: () => Navigator.pushNamed(
                        context,
                        AppRoutes.animalDetail,
                        arguments: animal,
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}