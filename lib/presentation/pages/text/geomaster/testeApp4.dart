import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Clima Subtropical',
      theme: ThemeData(
        primarySwatch: Colors.brown,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD8BFA9), // bege do fundo
      appBar: AppBar(
        backgroundColor: const Color(0xFFA3785D),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {},
        ),
        title: const Text(
          'SUBTROPICAL\nESCOLHA O ESTADO:',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Mapa central
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.brown.shade200,
            ),
            child: Image.asset(
              "assets/img/AplicativoMapas.png", // coloque sua imagem do mapa na pasta assets
              height: 250,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 20),

          // Botões
          CustomButton(
            label: "Paraná (PR)",
            onPressed: () {
              // ação ao clicar no Paraná
            },
          ),
          CustomButton(
            label: "Santa Catarina (SC)",
            onPressed: () {
              // ação ao clicar em SC
            },
          ),
          CustomButton(
            label: "Rio Grande do Sul (RS)",
            onPressed: () {
              // ação ao clicar no RS
            },
          ),

          const SizedBox(height: 20),

          // Botão Voltar
          CustomButton(
            label: "VOLTAR",
            isBold: true,
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}

class CustomButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final bool isBold;

  const CustomButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 40),
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFA3785D),
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
        onPressed: onPressed,
        child: Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}