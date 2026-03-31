import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

class JeuPage extends StatefulWidget {
  const JeuPage({super.key});

  @override
  State<JeuPage> createState() => _JeuPageState();
}

class _JeuPageState extends State<JeuPage> {
  int positionCibleActive = 0; 
  int score = 0;
  int fautes = 0; 
  Timer? _timer;

  final int indexImageCibleOriginal = 5; 

  final List<String> imagesGrilleFixe = [
    "assets/dav.jpg",   
    "assets/DIDI.jpg",  
    "assets/Drake.jpg", 
    "assets/favé.jpg",  
    "assets/koba.jpg",  
    "assets/mano.jpg",  
    "assets/starr.jpg", 
    "assets/Tems.jpg",  
    "assets/tyla.jpg",  
  ];

  @override
  void initState() {
    super.initState();
    lancerTimer();
    nouveauJeu();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }


  void lancerTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 2), (timer) {
      nouveauJeu();
    });
  }

  void nouveauJeu() {
    int nouvellePosition;
    do {
      nouvellePosition = Random().nextInt(9);
    } while (nouvellePosition == positionCibleActive);

    setState(() {
      positionCibleActive = nouvellePosition;
    });
  }

  void recommencerPartie() {
    setState(() {
      score = 0;
      fautes = 0;
    });
    nouveauJeu();
    lancerTimer();
  }

  void verifierFrappe(int indexClique) {
    setState(() {
      if (indexClique == positionCibleActive) {
        score += 5;
        
        nouveauJeu(); 
      } else {
        score -= 2;
        fautes++;
        if (score < 0) score = 0;

        if (fautes >= 5) {
          _timer?.cancel();
          _afficherGameOver();
        }
      }
    });
  }

  void _afficherGameOver() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text("Partie terminée !"),
        content: Text("Tu as fait 5 erreurs.\nScore final : $score points"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); 
              Navigator.pop(context); 
            },
            child: const Text("QUITTER", style: TextStyle(color: Colors.red)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              recommencerPartie();
            },
            child: const Text("REJOUER"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    String imageDeRemplacement = imagesGrilleFixe[positionCibleActive];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Jeu de Réflexe'),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      backgroundColor: Colors.lightBlueAccent,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Score: $score", style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            Text("Erreurs: $fautes / 5", style: const TextStyle(color: Colors.red, fontSize: 18)),
            Text("L'artiste La Mano est la cible."),
            const SizedBox(height: 30),

            // GRILLE 3x3
            for (int i = 0; i < 3; i++)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (int j = 0; j < 3; j++)
                    Builder(builder: (context) {
                      int indexCase = i * 3 + j;

                      return GestureDetector(
                        onTap: () => verifierFrappe(indexCase),
                        child: Container(
                          width: 100, height: 100,
                          margin: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey[300]!),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: _buildImage(indexCase, imageDeRemplacement),
                          ),
                        ),
                      );
                    }),
                ],
              ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.exit_to_app),
              label: const Text("Quitter le jeu"),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red[50], foregroundColor: Colors.red),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImage(int indexCase, String imageDeRemplacement) {
    if (indexCase == positionCibleActive) {
      return Image.asset(imagesGrilleFixe[indexImageCibleOriginal], fit: BoxFit.cover);
    } else if (indexCase == indexImageCibleOriginal) {
      return Image.asset(imageDeRemplacement, fit: BoxFit.cover);
    } else {
      return Image.asset(imagesGrilleFixe[indexCase], fit: BoxFit.cover);
    }
  }
}