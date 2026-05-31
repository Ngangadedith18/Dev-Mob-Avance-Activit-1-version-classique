import 'dart:math';
import 'package:flutter/material.dart';
import 'package:responsive_grid/responsive_grid.dart';

// ─────────────────────────────────────────────
//  Point d'entrée de l'application
// ─────────────────────────────────────────────
void main() {
  runApp(const MonApplication());
}

// ─────────────────────────────────────────────
//  MonApplication – racine de l'application
// ─────────────────────────────────────────────

/// Classe racine de l'application.
/// Hérite de [StatelessWidget] car elle n'a pas d'état propre.
class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Émissions en Streaming',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.amber),
        useMaterial3: true,
      ),
      // Page d'accueil de l'application
      home: const MapremierePage(),
    );
  }
}

// ─────────────────────────────────────────────
//  MapremierePage – Page principale (Stateful)
// ─────────────────────────────────────────────

/// Page d'accueil affichant la grille d'émissions.
/// Hérite de [StatefulWidget] pour gérer l'index de navigation.
class MapremierePage extends StatefulWidget {
  const MapremierePage({super.key});

  @override
  State<MapremierePage> createState() => _MaPremierePageState();
}

class _MaPremierePageState extends State<MapremierePage> {
  // Index de l'onglet actif dans la BottomNavigationBar
  int _indexOngletActif = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ── AppBar ──────────────────────────────
      appBar: AppBar(
        backgroundColor: Colors.amber,
        leading: const Icon(Icons.search),
        title: const Text(
          'Vos émissions en streaming',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
        ),
        titleSpacing: 4,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12.0),
            child: Icon(Icons.menu),
          ),
        ],
      ),

      // ── Body : grille d'émissions ───────────
      body: const Padding(
        padding: EdgeInsets.only(top: 16),
        child: Center(
          child: partieGrilleImage(),
        ),
      ),

      // ── BottomNavigationBar ─────────────────
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        currentIndex: _indexOngletActif,
        onTap: (index) {
          setState(() {
            _indexOngletActif = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Accueil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Recherche',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  IdentificationStreaming – Carte d'une émission
// ─────────────────────────────────────────────

/// Widget réutilisable représentant une carte d'émission.
/// Affiche l'image, le nom de l'émission et la chaîne radio.
/// Gère aussi la navigation vers [AlbumStreaming] via [GestureDetector].
class IdentificationStreaming extends StatelessWidget {
  /// Étiquette unique pour l'animation Hero.
  final String tagStream;

  /// Chemin vers l'image de l'émission (asset local).
  final String imageStream;

  /// Nom de l'émission.
  final String nomStream;

  /// Nom de la chaîne radio.
  final String chaineRadio;

  const IdentificationStreaming({
    super.key,
    required this.tagStream,
    required this.imageStream,
    required this.nomStream,
    required this.chaineRadio,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // Décoration : ombre et coins arrondis
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: GestureDetector(
          // Navigation vers la page de détails au tap
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => AlbumStreaming(
                  tagStream: tagStream,
                  imageStream: imageStream,
                  nomStream: nomStream,
                  chaineRadio: chaineRadio,
                ),
              ),
            );
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Image avec animation Hero ───
              Hero(
                tag: tagStream,
                child: Image.asset(
                  imageStream,
                  height: 120,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  // Image de remplacement si asset introuvable
                  errorBuilder: (_, __, ___) => Container(
                    height: 120,
                    color: Colors.grey[300],
                    child: const Icon(Icons.broken_image, size: 40),
                  ),
                ),
              ),

              // ── Informations textuelles ─────
              Container(
                color: Colors.white,
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      nomStream,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      chaineRadio,
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  partieGrilleImage – Grille responsive d'émissions
// ─────────────────────────────────────────────

/// Widget affichant une grille réactive de toutes les émissions
/// en utilisant le package [responsive_grid].
class partieGrilleImage extends StatelessWidget {
  const partieGrilleImage({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveGridList(
      // Largeur souhaitée pour chaque élément de la grille
      desiredItemWidth: 160,
      // Espacement minimum entre les éléments
      minSpacing: 8,
      children: const [
        IdentificationStreaming(
          tagStream: 'Documentaires',
          imageStream: 'assets/images/documentaires.jpg',
          nomStream: 'Documentaires',
          chaineRadio: 'Radio 4',
        ),
        IdentificationStreaming(
          tagStream: 'Tendances Mode',
          imageStream: 'assets/images/mode.jpg',
          nomStream: 'Tendances Mode',
          chaineRadio: 'Radio 3',
        ),
        IdentificationStreaming(
          tagStream: 'Enquêtes Criminelles',
          imageStream: 'assets/images/crime.jpg',
          nomStream: 'Enquêtes Criminelles',
          chaineRadio: 'Radio 2',
        ),
        IdentificationStreaming(
          tagStream: 'Match de Foot',
          imageStream: 'assets/images/foot.jpg',
          nomStream: 'Match de Foot',
          chaineRadio: 'Radio 5',
        ),
        IdentificationStreaming(
          tagStream: 'Streaming Météo',
          imageStream: 'assets/images/meteo.jpg',
          nomStream: 'Streaming Météo',
          chaineRadio: 'Radio 1',
        ),
        IdentificationStreaming(
          tagStream: 'Que des news',
          imageStream: 'assets/images/news.jpg',
          nomStream: 'Que des news',
          chaineRadio: 'Radio 4',
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
//  AlbumStreaming – Page de détail d'une émission
// ─────────────────────────────────────────────

/// Page de détail affichant :
/// - L'image en animation Hero
/// - Le nom de l'émission et la chaîne
/// - Une liste aléatoire de diffusions avec dates
class AlbumStreaming extends StatelessWidget {
  final String tagStream;
  final String imageStream;
  final String nomStream;
  final String chaineRadio;

  const AlbumStreaming({
    super.key,
    required this.tagStream,
    required this.imageStream,
    required this.nomStream,
    required this.chaineRadio,
  });

  /// Génère une liste de 5 diffusions avec des dates aléatoires en 2023.
  List<Map<String, String>> _genererDiffusions() {
    final random = Random();
    // On crée 5 diffusions avec des numéros aléatoires
    final numeros = List.generate(5, (i) => i + 1)..shuffle(random);
    return List.generate(5, (i) {
      final mois = random.nextInt(12) + 1;
      final jour = random.nextInt(28) + 1;
      return {
        'nom': 'Diffusion ${numeros[i]}',
        'date':
        '2023-${mois.toString().padLeft(2, '0')}-${jour.toString().padLeft(2, '0')}',
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    final diffusions = _genererDiffusions();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // ── En-tête avec image Hero ─────────
          SliverAppBar(
            expandedHeight: 260,
            pinned: true,
            // Fond semi-transparent pour garder les icônes lisibles
            backgroundColor: Colors.black54,
            foregroundColor: Colors.white,
            iconTheme: const IconThemeData(color: Colors.white),
            actionsIconTheme: const IconThemeData(color: Colors.white),
            actions: const [
              Padding(
                padding: EdgeInsets.only(right: 12.0),
                child: Icon(Icons.favorite, color: Colors.white),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: tagStream,
                child: Image.asset(
                  imageStream,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: Colors.grey[400],
                    child: const Icon(Icons.broken_image,
                        size: 60, color: Colors.white),
                  ),
                ),
              ),
            ),
          ),

          // ── Bloc titre (nom + chaîne) ───────
          SliverToBoxAdapter(
            child: Container(
              color: Colors.purple[700],
              padding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nomStream,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    chaineRadio,
                    style: TextStyle(
                      color: Colors.purple[200],
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Liste des diffusions ────────────
          SliverList(
            delegate: SliverChildBuilderDelegate(
                  (context, index) {
                final diffusion = diffusions[index];
                return ListTile(
                  leading: const Icon(Icons.volume_up),
                  title: Text(
                    '${diffusion['nom']}  -  Date: ${diffusion['date']}',
                    style: const TextStyle(fontSize: 14),
                  ),
                );
              },
              childCount: diffusions.length,
            ),
          ),
        ],
      ),
    );
  }
}