import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Lista dos estados
    final List<String> estados = [
      "Mato Grosso (MT)",
      "Mato Grosso do Sul (MS)",
      "Goiás (GO)",
      "Distrito Federal (DF)",
      "Minas Gerais (MG)",
      "São Paulo (SP) – interior",
      "Rio de Janeiro (RJ) – interior",
      "Espírito Santo (ES) – interior",
      "Bahia (BA) – exceto o sertão",
      "Tocantins (TO) – centro e sul",
      "Sergipe (SE) – interior",
      "Alagoas (AL) – interior",
      "Rio Grande do Norte (RN) – oeste",
      "Paraíba (PB) – oeste",
      "Pernambuco (PE) – oeste",
      "Ceará (CE) – sul",
      "Pará (PA) – sul",
      "Piauí (PI) – sul",
      "Maranhão (MA) – sul",
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFD2B48C), // cor bege do fundo
      appBar: AppBar(
        backgroundColor: const Color(0xFF8B5E3C), // marrom
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "TROPICAL",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: const Color(0xFF8B5E3C), // marrom
            padding: const EdgeInsets.all(16),
            child: const Text(
              "ESCOLHA O ESTADO:",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Colors.white,
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(12),
              child: Wrap(
                spacing: 12,
                runSpacing: 12,
                children: estados.map((estado) {
                  return SizedBox(
                    width: MediaQuery.of(context).size.width * 0.42,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF8B5E3C),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: 14,
                          horizontal: 10,
                        ),
                      ),
                      onPressed: () {
                        // aqui você coloca a navegação para outra tela
                        // ou salvar no Firebase
                      },
                      child: Text(
                        estado,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 14),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF8B5E3C),
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(
                "VOLTAR",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
