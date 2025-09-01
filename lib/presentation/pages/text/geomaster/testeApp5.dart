import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD2A679), // fundo marrom claro
      body: SafeArea(
        child: Column(
          children: [
            // Botão de voltar (canto superior esquerdo)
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
                "ESCOLHA A REGIÃO:",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),

            // Imagem do mapa
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFEEDBC7),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Center(
                    child: Image.asset(
                      "assets/img/Aplicativo Mapas3.png", // <<<<< sua imagem
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
            ),

            // Botões
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Wrap(
                alignment: WrapAlignment.center,
                spacing: 12,
                runSpacing: 12,
                children: [
                  _buildButton("TROPICAL"),
                  _buildButton("SEMIÁRIDO"),
                  _buildButton("EQUATORIAL"),
                  _buildButton("TROPICAL DE ALTITUDE"),
                  _buildButton("SUBTROPICAL"),
                  _buildButton("TROPICAL ATLÂNTICO"),
                ],
              ),
            ),

            // Botão Voltar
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
            )
          ],
        ),
      ),
    );
  }

  // Função auxiliar para criar botões arredondados
  Widget _buildButton(String label) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFD2A679),
        foregroundColor: Colors.black,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
      onPressed: () {
        // Aqui você pode conectar com Firebase ou navegar para outra tela
        print("Região escolhida: $label");
      },
      child: Text(
        label,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }
}
