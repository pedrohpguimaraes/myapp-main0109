import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF6B4D3C), // A sample brown color
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // Geo Master Logo/Text
            Container(
              padding: EdgeInsets.all(16.0),
              child: Image.asset(
                'assets/img/img1.PNG',
                width: 200,
              ),
            ),
            
            // Interactive Map of Brazil
            Container(
              margin: EdgeInsets.symmetric(vertical: 32.0),
              decoration: BoxDecoration(
                color: Color(0xFF5A4538), // A darker brown for the map background
                borderRadius: BorderRadius.circular(15.0),
              ),
              padding: EdgeInsets.all(20.0),
              child: Column(
                children: [
                  Image.asset(
                    'assets/img/img2.PNG', // Replace with your map image asset
                    fit: BoxFit.contain,
                  ),
                  SizedBox(height: 10.0),
                  Text(
                    'MAPA INTERATIVO DO BRASIL',
                    style: TextStyle(color: Colors.white, fontSize: 16.0),
                  ),
                ],
              ),
            ),

            // "Iniciar Exploração" Button
            ElevatedButton(
              onPressed: () {
                // TODO: Implement navigation to the next screen
                print('Starting Exploration!');
              },
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.black, backgroundColor: Colors.white, // Text color
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30.0),
                ),
              ),
              child: Text(
                'INICIAR EXPLORAÇÃO',
                style: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}