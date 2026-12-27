
import 'package:material_ui/material_ui.dart';

class SectionTitre extends StatelessWidget {
  const SectionTitre({
    super.key,
    required this.titre,
    this.sousTitre,
  });

  final String titre;
  final String? sousTitre;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          titre,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),

        if (sousTitre != null) ...[
          const SizedBox(height: 8),

          Text(
            sousTitre!,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.blue,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ],
    );
  }
}
