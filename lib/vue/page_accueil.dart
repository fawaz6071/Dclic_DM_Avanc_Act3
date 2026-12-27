
import 'package:material_ui/material_ui.dart';

import '../widgets/section_titre.dart';
import '../widgets/section_texte.dart';
import '../widgets/section_icone.dart';
import '../widgets/section_service.dart';
import 'ajout_redacteur_page.dart';
import 'redacteur_info_page.dart';

class PageAccueil extends StatelessWidget {
  const PageAccueil({
    super.key,
    required this.title,
  });

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // BARRE SUPERIEURE
      appBar: AppBar(
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      // MENU LATERAL
      drawer: Drawer(
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(
                color: Colors.blueGrey,
              ),
              accountName: const Text(
                'Magazine Infos',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              accountEmail: const Text(
                'Bienvenue sur notre magazine',
              ),
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(
                  Icons.newspaper,
                  color: Colors.blueGrey,
                  size: 35,
                ),
              ),
            ),

            // AJOUTER UN REDACTEUR
            ListTile(
              leading: const Icon(
                Icons.person_add,
                color: Colors.blueGrey,
              ),
              title: const Text('Ajouter un Rédacteur'),
              onTap: () {
                Navigator.pop(context);

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                    const AjoutRedacteurPage(),
                  ),
                );
              },
            ),

            // INFORMATIONS DES REDACTEURS
            ListTile(
              leading: const Icon(
                Icons.people,
                color: Colors.blueGrey,
              ),
              title: const Text(
                'Informations des Rédacteurs',
              ),
              onTap: () {
                Navigator.pop(context);

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                    const RedacteurInfoPage(),
                  ),
                );
              },
            ),
          ],
        ),
      ),

      // CONTENU PRINCIPAL
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // IMAGE PRINCIPALE
            Image.asset(
              'assets/images/im1.jpeg',
              width: double.infinity,
              height: 220,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 220,
                  width: double.infinity,
                  color: Colors.blue,
                  child: const Icon(
                    Icons.image,
                    size: 80,
                    color: Colors.blueGrey,
                  ),
                );
              },
            ),

            // PRESENTATION DU MAGAZINE
            Padding(
              padding: const EdgeInsets.all(16),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // TITRE ET SOUS-TITRE
                  const SectionTitre(
                    titre: 'Bienvenue au Magazine Infos',
                    sousTitre:
                    'Votre magazine numérique, votre source '
                        'd’inspiration quotidienne.',
                  ),

                  const SizedBox(height: 12),

                  // TEXTE DE PRESENTATION
                  const SectionTexte(
                    texte:
                    'Magazine Infos est votre espace dédié '
                        'à l’actualité, à la culture et aux '
                        'informations. Découvrez des contenus '
                        'intéressants, restez informés et profitez '
                        'de nos publications. Notre objectif est '
                        'de vous proposer une expérience '
                        'd’information agréable et accessible.',
                  ),

                  const SizedBox(height: 20),

                  // ICONES DE CONTACT
                  const Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceEvenly,
                    children: [
                      SectionIcone(
                        icone: Icons.phone,
                        titre: 'TÉLÉPHONE',
                      ),
                      SectionIcone(
                        icone: Icons.email,
                        titre: 'EMAIL',
                      ),
                      SectionIcone(
                        icone: Icons.share,
                        titre: 'PARTAGE',
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  // GALERIE D'IMAGES
                  Row(
                    children: [

                      // PREMIERE IMAGE
                      Expanded(
                        child: ClipRRect(
                          borderRadius:
                          BorderRadius.circular(10),
                          child: Image.asset(
                            'assets/images/im2.jpeg',
                            height: 120,
                            fit: BoxFit.cover,
                            errorBuilder:
                                (context, error, stackTrace) {
                              return Container(
                                height: 120,
                                color: Colors.pink.shade100,
                                child: const Icon(
                                  Icons.image,
                                  color: Colors.blue,
                                ),
                              );
                            },
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      // DEUXIEME IMAGE
                      Expanded(
                        child: ClipRRect(
                          borderRadius:
                          BorderRadius.circular(10),
                          child: Image.asset(
                            'assets/images/im3.jpeg',
                            height: 120,
                            fit: BoxFit.cover,
                            errorBuilder:
                                (context, error, stackTrace) {
                              return Container(
                                height: 120,
                                color: Colors.blueGrey,
                                child: const Icon(
                                  Icons.image,
                                  color: Colors.blueGrey,
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

// TITRE DES SERVICES
                  const SectionTitre(
                    titre: 'Nos rubriques',
                    sousTitre: 'Découvrez nos différents contenus.',
                  ),

                  const SizedBox(height: 15),

// PREMIER SERVICE
                  const SectionService(
                    titre: 'Actualités',
                    description:
                    'Retrouvez les dernières informations et actualités.',
                    image: 'assets/images/im4.jpeg',
                  ),

                  const SizedBox(height: 15),

// DEUXIEME SERVICE
                  const SectionService(
                    titre: 'Culture',
                    description:
                    'Découvrez les événements et les richesses culturelles.',
                    image: 'assets/images/im2.jpeg',
                  ),

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
