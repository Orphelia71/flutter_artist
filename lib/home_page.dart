import 'package:flutter/material.dart';
import 'jeu_page.dart';
class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color.fromARGB(255, 45, 85, 145), Color.fromARGB(255, 170, 36, 110)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              children: [
                SizedBox(height: 20),
                Text("Accueil", style: TextStyle(color: Colors.white, fontSize: 18)),
                SizedBox(height: 40),
                Text("Bienvenue", style: TextStyle(color: Colors.white70)),
                Text(
                  "Votre espace multimédia",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Text(
                  "Testez vos réflexes ou parcourez l'application.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70),
                ),
                SizedBox(height: 30),
                
                // Carte Blanche "Jeu de réflexe"
                _buildMainCard(context),
              
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget pour la grande carte blanche
  Widget _buildMainCard(context) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(color: Color(0xFFF3E5F5), borderRadius: BorderRadius.circular(20)),
          ),
          ElevatedButton(onPressed: (){
            Navigator.push(context,  MaterialPageRoute(builder: (context)=>const JeuPage()),);
          }, child: const Text("Jouer")),
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Jeu de réflexe", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              ],
            ),
          ),
        ],
      ),
    );
  }

}