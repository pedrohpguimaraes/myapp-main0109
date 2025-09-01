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
      title: 'Controle de Visibilidade',
      theme: ThemeData(
        useMaterial3: false,           // garante estilo azul do ElevatedButton
        primarySwatch: Colors.blue,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _textoVisivel = true;
  int _contadorCliques = 0;

  void _alternarTexto() {
    setState(() {
      _textoVisivel = !_textoVisivel;
      _contadorCliques++;
    });
  }

  void _contarCliques() {
    setState(() {
      _contadorCliques++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        centerTitle: true,
        title: const Text('Controle de Visibilidade',
            style: TextStyle(color: Colors.white)),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_textoVisivel)
              const Text(
                'Texto Visível!',
                style: TextStyle(fontSize: 20),
              ),
            const SizedBox(height: 10),
            Text(
              'Total de cliques: $_contadorCliques',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _alternarTexto,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,   // AZUL
                foregroundColor: Colors.white,  // texto branco
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
              child: Text(_textoVisivel ? 'Esconder Texto' : 'Exibir Texto'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _contarCliques,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,   // AZUL
                foregroundColor: Colors.white,  // texto branco
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
              child: const Text('Contar Cliques'),
            ),
          ],
        ),
      ),
    );
  }
}
