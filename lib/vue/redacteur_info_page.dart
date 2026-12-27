
import 'package:material_ui/material_ui.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../controllers/redacteur_controller.dart';
import '../vue/modifier_redacteur_page.dart';
import '../vue/supprimer_redacteur_page.dart';

class RedacteurInfoPage extends StatefulWidget {
  const RedacteurInfoPage({super.key});

  @override
  State<RedacteurInfoPage> createState() =>
      _RedacteurInfoPageState();
}

class _RedacteurInfoPageState extends State<RedacteurInfoPage> {

  // Création d'une instance du contrôleur
  final RedacteurController _controller = RedacteurController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste des rédacteurs'),
        centerTitle: true,
      ),

      body: StreamBuilder<QuerySnapshot>(
        // Écoute les modifications de la collection Firestore
        stream: _controller.redacteursStream,

        builder: (context, snapshot) {

          // Vérifier si les données sont en cours de chargement
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // Vérifier si une erreur est survenue
          if (snapshot.hasError) {
            return const Center(
              child: Text('Une erreur est survenue lors du chargement.'),
            );
          }

          // Récupérer les documents
          final redacteurs = snapshot.data?.docs ?? [];

          // Vérifier si la liste est vide
          if (redacteurs.isEmpty) {
            return const Center(
              child: Text('Aucun rédacteur enregistré.'),
            );
          }

          // Construire la liste des rédacteurs
          return ListView.builder(
            padding: const EdgeInsets.all(12),

            itemCount: redacteurs.length,

            itemBuilder: (context, index) {

              // Récupérer le rédacteur actuel
              final redacteur = redacteurs[index];

              final data = redacteur.data()
                  as Map<String, dynamic>;

              final String id = redacteur.id;
              final String nom = data['nom'] ?? '';
              final String specialite = data['specialite'] ?? '';

              return Card(
                elevation: 3,
                margin: const EdgeInsets.symmetric(vertical: 8),

                child: Padding(
                  padding: const EdgeInsets.all(12),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      // Nom du rédacteur
                      Text(
                        nom,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      // Spécialité du rédacteur
                      Text(
                        'Spécialité : $specialite',
                        style: const TextStyle(
                          fontSize: 15,
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Boutons modifier et supprimer
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,

                        children: [

                          // Bouton modifier
                          TextButton.icon(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      ModifierRedacteurPage(
                                    id: id,
                                    nom: nom,
                                    specialite: specialite,
                                  ),
                                ),
                              );
                            },
                            icon: const Icon(Icons.edit),
                            label: const Text('Modifier'),
                          ),

                          // Bouton supprimer
                          TextButton.icon(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      SupprimerRedacteurPage(
                                    id: id,
                                    nom: nom,
                                  ),
                                ),
                              );
                            },
                            icon: const Icon(
                              Icons.delete,
                              color: Colors.red,
                            ),
                            label: const Text(
                              'Supprimer',
                              style: TextStyle(
                                color: Colors.red,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
