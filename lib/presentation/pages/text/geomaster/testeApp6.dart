import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final estados = [
      "Bahia (BA) – sertão nordestino",
      "Piauí (PI) – centro-norte",
      "Ceará (CE) – centro-norte",
      "Pernambuco (PE) – sertão",
      "Paraíba (PB) – sertão",
      "Rio Grande do Norte (RN) – sertão",
      "Alagoas (AL) – sertão",
      "Sergipe (SE) – sertão",
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFD2A679), // fundo bege/marrom claro
      body: SafeArea(
        child: Column(
          children: [
            // Botão de voltar no topo
            Align(
              alignment: Alignment.topLeft,
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),

            // Título
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                "SEMIÁRIDO\nESCOLHA O ESTADO:",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),

            // Lista de botões
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: estados.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6.0),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF9C6B44), // marrom mais escuro
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      onPressed: () {
                        // Aqui você pode salvar no Firebase ou navegar para próxima tela
                        print("Estado escolhido: ${estados[index]}");
                      },
                      child: Text(
                        estados[index],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                },
              ),
            ),

            // Botão voltar grande
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text(
                  "VOLTAR",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}