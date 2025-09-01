import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final estados = [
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
                "TROPICAL\nESCOLHA O ESTADO:",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),

            // Grade de botões em duas colunas
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: GridView.builder(
                  itemCount: estados.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, // duas colunas
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 3, // deixa os botões mais largos
                  ),
                  itemBuilder: (context, index) {
                    return ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF9C6B44), // marrom mais escuro
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(horizontal: 10),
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
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    );
                  },
                ),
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