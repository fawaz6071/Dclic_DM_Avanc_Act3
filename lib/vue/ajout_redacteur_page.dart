
import 'package:material_ui/material_ui.dart';
import '../controllers/redacteur_controller.dart';
import 'redacteur_info_page.dart';

class AjoutRedacteurPage extends StatefulWidget {
  const AjoutRedacteurPage({super.key});

  @override
  State<AjoutRedacteurPage> createState() =>
      _AjoutRedacteurPageState();
}

class _AjoutRedacteurPageState extends State<AjoutRedacteurPage> {

  // Instance du contrôleur
  final RedacteurController controller = RedacteurController();

  // Gestion du formulaire
  final _formKey = GlobalKey<FormState>();

  // Récupération des valeurs saisies
  final TextEditingController _nomController =
  TextEditingController();

  final TextEditingController _specialiteController =
  TextEditingController();

  // Indique si l'enregistrement est en cours
  bool _chargement = false;

  @override
  void dispose() {
    _nomController.dispose();
    _specialiteController.dispose();
    super.dispose();
  }

  // Fonction d'ajout d'un rédacteur
  Future<void> _ajouterRedacteur() async {

    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _chargement = true;
    });

    try {
      await controller.ajouterRedacteur(
        _nomController.text.trim(),
        _specialiteController.text.trim(),
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Rédacteur ajouté avec succès !'),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const RedacteurInfoPage(),
        ),
      );

    } catch (e) {

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors de l\'ajout : $e'),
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
        title: const Text('Ajouter un rédacteur'),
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

              // Bouton d'ajout personnalisé
              SizedBox(
                width: double.infinity,

                child: ElevatedButton(

                  // Personnalisation du bouton
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueGrey,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 3,
                  ),

                  onPressed: _chargement
                      ? null
                      : _ajouterRedacteur,

                  child: _chargement
                      ? const CircularProgressIndicator(
                    color: Colors.white,
                  )
                      : const Text(
                    'Ajouter le rédacteur',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
