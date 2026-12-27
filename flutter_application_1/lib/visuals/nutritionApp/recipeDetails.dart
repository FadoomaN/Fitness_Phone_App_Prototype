import 'package:material_ui/material_ui.dart';

import '../../logic/API/nutrition/recipe.dart';

class RecipeDetails extends StatelessWidget {
  final Recipe recipe;

  const RecipeDetails({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F5F2),
      appBar: AppBar(
        title: Text(recipe.name),
        backgroundColor: const Color(0xFFF7F5F2),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            if (recipe.imageUrl?.isNotEmpty ?? false)
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  recipe.imageUrl!,
                  height: 240,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const SizedBox(
                        height: 120,
                        child: Center(child: Icon(Icons.restaurant, size: 48)),
                      ),
                ),
              ),
            const SizedBox(height: 18),
            Text(
              recipe.name,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 24,
                color: Color(0xFF263B32),
              ),
            ),
            if (recipe.category?.isNotEmpty ?? false)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text('Category: ${recipe.category}'),
              ),
            if (recipe.area?.isNotEmpty ?? false)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text('Cuisine: ${recipe.area}'),
              ),
            const SizedBox(height: 22),
            const Text(
              'Ingredients',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            const SizedBox(height: 8),
            if (recipe.ingredients.isEmpty)
              const Text('No ingredients available.')
            else
              ...recipe.ingredients.map(
                (ingredient) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 3),
                  child: Text('• $ingredient'),
                ),
              ),
            const SizedBox(height: 22),
            const Text(
              'Instructions',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            const SizedBox(height: 8),
            Text(
              recipe.instructions?.trim().isNotEmpty ?? false
                  ? recipe.instructions!
                  : 'No instructions available.',
            ),
          ],
        ),
      ),
    );
  }
}
