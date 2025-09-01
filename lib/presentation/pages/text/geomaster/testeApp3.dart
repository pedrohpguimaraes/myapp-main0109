import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3, // quantidade de abas
      child: Scaffold(
        backgroundColor: const Color(0xFFD2B48C), // bege do fundo
        appBar: AppBar(
          backgroundColor: const Color(0xFF8B5E3C), // marrom
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text(
            "Cerrado",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          centerTitle: true,
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.black54,
            indicatorColor: Colors.white,
            tabs: [
              Tab(text: "Clima"),
              Tab(text: "Características"),
              Tab(text: "Imagens"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            // Aba 1 - Clima
            Center(
              child: Text("Conteúdo do Clima"),
            ),
            // Aba 2 - Características
            CaracteristicasTab(),
            // Aba 3 - Imagens
            Center(
              child: Text("Galeria de imagens"),
            ),
          ],
        ),
      ),
    );
  }
}

class CaracteristicasTab extends StatelessWidget {
  const CaracteristicasTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF8B5E3C),
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "RELEVO:",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 8),
            const BulletList([
              "dfdsfdfdsfdsfdsfs",
              "dsfdsggrgrgrgr",
              "nbvuohsbce",
              "rgerhybgeryubtrbtvhbc",
              "frfrrf",
            ]),
            const Divider(color: Colors.black, height: 30),
            const Text(
              "HIDROGRAFIA:",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 8),
            const BulletList([
              "dfsfsdfgrthth",
              "vbnynyuk",
              "jgnripinbtosdv",
              "runueybffvyrefr",
              "iamaowielp",
              "amcencriuvt",
            ]),
          ],
        ),
      ),
    );
  }
}

// Widget para criar listas com bullet points
class BulletList extends StatelessWidget {
  final List<String> items;
  const BulletList(this.items, {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: items
          .map(
            (e) => Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("• ",
                    style: TextStyle(fontSize: 16, color: Colors.black)),
                Expanded(
                  child: Text(
                    e,
                    style: const TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ],
            ),
          )
          .toList(),
    );
  }
}
