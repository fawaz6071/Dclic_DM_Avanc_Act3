
import 'package:material_ui/material_ui.dart';

class SectionService extends StatelessWidget {
  const SectionService({
    super.key,
    required this.titre,
    required this.description,
    required this.image,
  });

  final String titre;
  final String description;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // IMAGE DU SERVICE
          Image.asset(
            image,
            width: double.infinity,
            height: 140,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: 140,
                width: double.infinity,
                color: Colors.pink.shade100,
                child: const Icon(
                  Icons.image,
                  size: 50,
                  color: Colors.pink,
                ),
              );
            },
          ),

          // INFORMATIONS DU SERVICE
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titre,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black87,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
