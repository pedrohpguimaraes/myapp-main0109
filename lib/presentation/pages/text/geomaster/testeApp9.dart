import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD2B49C), // Fundo bege do app
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Topo com seta, bandeira e título
            Container(
              color: const Color(0xFF5B3A29), // marrom do topo
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  const Icon(Icons.arrow_back, color: Colors.white),
                  const SizedBox(width: 12),
                  Container(
                    height: 40,
                    width: 60,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white),
                      borderRadius: BorderRadius.circular(6),
                      image: const DecorationImage(
                        image: AssetImage("assets/img/image.png"),
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    "Minas Gerais",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  )
                ],
              ),
            ),

            // Abas de navegação
            Container(
              color: const Color(0xFF836953),
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text("Clima",
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: Colors.white)),
                  Text("Fauna",
                      style: TextStyle(color: Color.fromARGB(180, 255, 255, 255))),
                  Text("Flora",
                      style: TextStyle(color: Color.fromARGB(180, 255, 255, 255))),
                  Text("Imagens",
                      style: TextStyle(color: Color.fromARGB(180, 255, 255, 255))),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Card com mapa
            Center(
              child: Container(
                padding: const EdgeInsets.all(10),
                width: 300,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const Text(
                      "Tipos climáticos de Minas Gerais",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Image.asset("assets/img/AplicativoMapas5.png"),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Texto inferior
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                            text: "Clima predominante: ",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        TextSpan(text: "lorem ipsum"),
                      ],
                    ),
                  ),
                  SizedBox(height: 12),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                            text: "Área mais seca: ",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        TextSpan(text: "lorem ipsum"),
                      ],
                    ),
                  ),
                  SizedBox(height: 12),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                            text: "Área mais úmida: ",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        TextSpan(text: "lorem ipsum"),
                      ],
                    ),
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