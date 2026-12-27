
import 'package:material_ui/material_ui.dart';

class RecipeCard extends StatelessWidget {
  final String name;
  final String? imageUrl;
  final VoidCallback? onTap;

  const RecipeCard({
    super.key,
    required this.name,
    this.imageUrl,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          children: [
            // Recipe image
            Expanded(
              child: SizedBox(
                width: double.infinity,
                child: imageUrl != null && imageUrl!.isNotEmpty
                    ? Image.network(
                        imageUrl!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Center(
                            child: Icon(
                              Icons.restaurant,
                              size: 44,
                              color: Color(0xFF52685D),
                            ),
                          );
                        },
                      )
                    : const Center(
                        child: Icon(
                          Icons.restaurant,
                          size: 44,
                          color: Color(0xFF52685D),
                        ),
                      ),
              ),
            ),

            // Recipe name
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                vertical: 12,
                horizontal: 8,
              ),
              color: const Color(0xFFF0EAE3),
              child: Text(
                name,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF263B32),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
