import 'package:flutter/material.dart';
import 'SecondPage.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final  cours_controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center( 
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Choix du cours :',
              style: TextStyle(fontSize: 24),
            ),
            SizedBox(height: 20),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: TextField(
                controller: cours_controller,
                decoration: InputDecoration(
                  labelText: 'Nom du cours',
                  border: OutlineInputBorder(),
                ),
              ),
            ),

            SizedBox(height: 40),

            ElevatedButton(
              onPressed: () {
                if (cours_controller.text.trim().isEmpty) return;

                // Sinon on navigue vers une autre page
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SecondPage()),
                );
              },
              child: Text("Suivant"),
            ),
          ],
        ),
      ),
    );
  }
}
