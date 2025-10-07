import 'package:choixcours/home.dart';
import 'package:flutter/material.dart';

class SecondPage extends StatefulWidget {
  const SecondPage({super.key});

  @override
  State<SecondPage> createState() => _SecondPageState();
}

class _SecondPageState extends State<SecondPage> {

  String? _selectedLangue;
 // Variable pour stocker le choix

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          children: [
            Text(
              "Choisissez une langue :",
              style: TextStyle(fontSize: 22),
            ),
            SizedBox(height: 20),

            // Boutons radio
            RadioListTile<String>(
              title: Text("Arabe"),
              value: "Arabe",
              groupValue: _selectedLangue,
              onChanged: (value) {
                setState(() {
                  _selectedLangue = value;
                });
              },
            ),
            RadioListTile<String>(
              title: Text("Français"),
              value: "Français",
              groupValue: _selectedLangue,
              onChanged: (value) {
                setState(() {
                  _selectedLangue = value;
                });
              },
            ),
            RadioListTile<String>(
              title: Text("Anglais"),
              value: "Anglais",
              groupValue: _selectedLangue,
              onChanged: (value) {
                setState(() {
                  _selectedLangue = value;
                });
              },
            ),
          
          SizedBox(height: 40),


          Text(
              "Choisissez le niveau  :",
              style: TextStyle(fontSize: 22),
            ),
            SizedBox(height: 20),

            RadioListTile<String>(
              title: Text("Débutant "),
              value: "débutant ",
              groupValue: _selectedLangue,
              onChanged: (value) {
                setState(() {
                  _selectedLangue = value;
                });
              },
            ),
            RadioListTile<String>(
              title: Text("Intermédiaire "),
              value: "Intermédiaire ",
              groupValue: _selectedLangue,
              onChanged: (value) {
                setState(() {
                  _selectedLangue = value;
                });
              },
            ),
            RadioListTile<String>(
              title: Text("Avancé "),
              value: "Avancé ",
              groupValue: _selectedLangue,
              onChanged: (value) {
                setState(() {
                  _selectedLangue = value;
                });
              },
            ),

            

            SizedBox(height: 100),
            ElevatedButton(
              onPressed: () {
                if (_selectedLangue != null) {
                  print("Langue sélectionnée : $_selectedLangue");
                  // Tu peux aussi naviguer ou faire autre chose ici
                  
                }
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Home()),
                );
              },
              child: Text("Valider"),
            ),
          ],
        ),
      ),
    );
  }
}

