import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Definindo as cores para fácil reutilização, baseadas na imagem
    const Color backgroundColor = Color(0xFFF0EBE0);
    const Color appBarColor = Color(0xFF6D4C41);
    const Color navBarColor = Color(0xFFC8A495);
    const Color imageContainerColor = Color(0xFFB58D7E);
    const Color textColor = Color(0xFF5D4037);

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: appBarColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            // Ação para o botão de voltar
          },
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min, // Para centralizar corretamente
          children: [
            // Adicione a imagem da bandeira em assets/bandeira_mg.png
            Image.asset(
              'assets/img/image.png',
              height: 30,
              width: 45,
              fit: BoxFit.cover,
            ),
            const SizedBox(width: 10),
            const Text(
              'Minas Gerais',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Barra de Navegação (Clima, Fauna, Flora, Imagens)
            _buildNavigationBar(navBarColor, textColor),

            const SizedBox(height: 20),

            // Container principal com as imagens da flora
            _buildImageGallery(imageContainerColor),

            const SizedBox(height: 30),

            // Seção "DIVERSIDADE"
            _buildSectionTitle('DIVERSIDADE', textColor),
            const SizedBox(height: 15),
            _buildLoremIpsumText(),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40.0, vertical: 20.0),
              child: Divider(color: Colors.grey),
            ),

            // Seção "PRINCIPAIS"
            _buildSectionTitle('PRINCIPAIS', textColor),

            const SizedBox(height: 30), // Espaço no final da página
          ],
        ),
      ),
    );
  }

  // Widget para a barra de navegação superior
  Widget _buildNavigationBar(Color backgroundColor, Color textColor) {
    return Container(
      color: backgroundColor,
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text('Clima', style: TextStyle(color: textColor, fontSize: 16)),
          Text('Fauna', style: TextStyle(color: textColor, fontSize: 16)),
          // Item "Flora" está selecionado
          Column(
            children: [
              Text(
                'Flora',
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 2),
              SizedBox(
                width: 40,
                child: Divider(
                  color: textColor,
                  thickness: 2.0,
                ),
              )
            ],
          ),
          Text('Imagens', style: TextStyle(color: textColor, fontSize: 16)),
        ],
      ),
    );
  }

  // Widget para a galeria de imagens da flora
  Widget _buildImageGallery(Color containerColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Container(
        padding: const EdgeInsets.all(12.0),
        decoration: BoxDecoration(
          color: containerColor,
          borderRadius: BorderRadius.circular(20.0),
        ),
        child: Column(
          children: [
            // Row(
            //   children: [
            //     Expanded(
            //       child: ClipRRect(
            //         borderRadius: BorderRadius.circular(15.0),
            //         child: Image.asset('assets/planta_orvalho.jpg',
            //             fit: BoxFit.cover, height: 120),
            //       ),
            //     ),
            //     const SizedBox(width: 10),
            //     Expanded(
            //       child: ClipRRect(
            //         borderRadius: BorderRadius.circular(15.0),
            //        child: Image.asset('assets/flores_rosas.jpg',
            //             fit: BoxFit.cover, height: 120),
            //       ),
            //     ),
            //   ],
            // ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(15.0),
              child: Image.asset('assets/img/AplicativoMapas6.png',
                  fit: BoxFit.cover, height: 130),
            ),
          ],
        ),
      ),
    );
  }

  // Widget para os títulos das seções
  Widget _buildSectionTitle(String title, Color textColor) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: textColor,
        letterSpacing: 1.2,
      ),
    );
  }

  // Widget para o texto de exemplo "Lorem Ipsum"
  Widget _buildLoremIpsumText() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 40.0),
      child: Text(
        'Lorem ipsum Lorem ipsumLorem ipsumLorem\n'
        'ipsumLorem ipsumLorem ipsumLorem\n'
        'ipsumLorem ipsumLorem ipsumLorem\n'
        'ipsumLorem ipsumLorem ipsumLorem ipsum',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 14,
          color: Colors.black54,
          height: 1.5,
        ),
      ),
    );
  }
}