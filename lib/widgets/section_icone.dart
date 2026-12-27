
import 'package:material_ui/material_ui.dart';

class SectionIcone extends StatelessWidget {
  const SectionIcone({
    super.key,
    required this.icone,
    required this.titre,
    this.couleur = Colors.blueGrey,
  });

  final IconData icone;
  final String titre;
  final Color couleur;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icone,
          size: 30,
          color: couleur,
        ),
        const SizedBox(height: 6),
        Text(
          titre,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
