
import 'package:material_ui/material_ui.dart';
import '../controllers/redacteur_controller.dart';

class ModifierRedacteurPage extends StatefulWidget {
  final String id;
  final String nom;
  final String specialite;

  const ModifierRedacteurPage({
    super.key,
    required this.id,
    required this.nom,
    required this.specialite,
  });

  @override
  State<ModifierRedacteurPage> createState() =>
      _ModifierRedacteurPageState();
}

class _ModifierRedacteurPageState
    extends State<ModifierRedacteurPage> {

  // Gestion du formulaire
  final _formKey = GlobalKey<FormState>();

  // Contrôleurs des champs
  final TextEditingController _nomController =
      TextEditingController();

  final TextEditingController _specialiteController =
      TextEditingController();

  // Instance du contrôleur
  final RedacteurController _controller = RedacteurController();

  // État du chargement
  bool _chargement = false;

  // Préremplissage des champs
  @override
  void initState() {
    super.initState();

    _nomController.text = widget.nom;
    _specialiteController.text = widget.specialite;
  }

  // Libération des ressources
  @override
  void dispose() {
    _nomController.dispose();
    _specialiteController.dispose();
    super.dispose();
  }

  // Fonction de modification
  Future<void> _modifierRedacteur() async {

    // Vérification du formulaire
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _chargement = true;
    });

    try {
      // Appel du contrôleur pour modifier le rédacteur
      await _controller.modifierRedacteur(
        widget.id,
        _nomController.text.trim(),
        _specialiteController.text.trim(),
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Rédacteur modifié avec succès !'),
          backgroundColor: Colors.green,
        ),
      );

      // Retour à la page précédente
      Navigator.pop(context);

    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors de la modification : $e'),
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
        title: const Text('Modifier un rédacteur'),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: Column(
            children: [

              // Champ du nom
              TextFormField(
                controller: _nomController,
                decoration: const InputDecoration(
                  labelText: 'Nom du rédacteur',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Veuillez saisir le nom du rédacteur';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              // Champ de spécialité
              TextFormField(
                controller: _specialiteController,
                decoration: const InputDecoration(
                  labelText: 'Spécialité',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.work),
                ),

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Veuillez saisir la spécialité';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 30),

              // Bouton de modification
              SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  onPressed: _chargement
                      ? null
                      : _modifierRedacteur,

                  child: _chargement
                      ? const CircularProgressIndicator()
                      : const Text('Enregistrer les modifications'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
