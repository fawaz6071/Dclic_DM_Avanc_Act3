
import 'package:material_ui/material_ui.dart';
import '../controllers/redacteur_controller.dart';

class SupprimerRedacteurPage extends StatefulWidget {
  final String id;
  final String nom;

  const SupprimerRedacteurPage({
    super.key,
    required this.id,
    required this.nom,
  });

  @override
  State<SupprimerRedacteurPage> createState() =>
      _SupprimerRedacteurPageState();
}

class _SupprimerRedacteurPageState
    extends State<SupprimerRedacteurPage> {

  // Instance du contrôleur
  final RedacteurController _controller = RedacteurController();

  // Indique si la suppression est en cours
  bool _chargement = false;

  // Fonction de confirmation et de suppression
  Future<void> _confirmerSuppression() async {

    // Afficher une boîte de dialogue
    final confirmation = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Confirmer la suppression'),

          content: Text(
            'Voulez-vous vraiment supprimer le rédacteur ${widget.nom} ?',
          ),

          actions: [

            // Bouton Annuler
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text('Annuler'),
            ),

            // Bouton Confirmer
            TextButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text(
                'Confirmer',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );

    // Si l'utilisateur annule ou ferme la boîte de dialogue
    if (confirmation != true) {
      return;
    }

    setState(() {
      _chargement = true;
    });

    try {

      // Appel du contrôleur pour supprimer le rédacteur
      await _controller.supprimerRedacteur(widget.id);

      if (!mounted) return;

      // Message de confirmation
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Rédacteur supprimé avec succès !'),
          backgroundColor: Colors.green,
        ),
      );

      // Retour à la liste des rédacteurs
      Navigator.pop(context);

    } catch (e) {

      if (!mounted) return;

      // Message en cas d'erreur
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors de la suppression : $e'),
          backgroundColor: Colors.red,
        ),
      );

    } finally {

      if (mounted) {
        setState(() {
          _chargement = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Supprimer un rédacteur'),
        centerTitle: true,
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              const Icon(
                Icons.warning_amber_rounded,
                color: Colors.red,
                size: 65,
              ),

              const SizedBox(height: 20),

              Text(
                'Rédacteur : ${widget.nom}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 15),

              const Text(
                'Cette action supprimera définitivement '
                'ce rédacteur de la base de données.',
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _chargement
                      ? null
                      : _confirmerSuppression,

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),

                  child: _chargement
                      ? const CircularProgressIndicator()
                      : const Text('Supprimer le rédacteur'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
