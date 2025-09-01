import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Definindo as cores para fácil reutilização
    const Color backgroundColor = Color(0xFFF0EBE0);
    const Color appBarColor = Color(0xFF6D4C41);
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
          // Remove o espaço extra para centralizar corretamente
          mainAxisSize: MainAxisSize.min,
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
            _buildNavigationBar(textColor),

            const SizedBox(height: 20),

            // Container principal com a imagem da fauna (MODIFICADO)
            _buildImageGallery(imageContainerColor),

            const SizedBox(height: 30),

            // Seção Diversidade
            _buildSectionTitle('DIVERSIDADE', textColor),
            const SizedBox(height: 15),
            _buildLoremIpsumText(),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40.0, vertical: 20.0),
              child: Divider(color: Colors.grey),
            ),

            // Seção Principais
            _buildSectionTitle('PRINCIPAIS', textColor),
            
            const SizedBox(height: 30), // Espaço no final
          ],
        ),
      ),
    );
  }

  // Widget para a barra de navegação superior
  Widget _buildNavigationBar(Color textColor) {
    return Container(
      color: const Color(0xFFC8A495),
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text('Clima', style: TextStyle(color: textColor, fontSize: 16)),
          // Item "Fauna" selecionado
          Column(
            children: [
              Text(
                'Fauna',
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
          Text('Flora', style: TextStyle(color: textColor, fontSize: 16)),
          Text('Imagens', style: TextStyle(color: textColor, fontSize: 16)),
        ],
      ),
    );
  }

  // Widget MODIFICADO para a galeria de imagens da fauna com uma única imagem
  Widget _buildImageGallery(Color containerColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Container(
        padding: const EdgeInsets.all(12.0),
        decoration: BoxDecoration(
          color: containerColor,
          borderRadius: BorderRadius.circular(20.0),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(15.0),
          // Substitua pela imagem de destaque que desejar
          child: Image.asset(
            'assets/img/AplicativoMapas4.png', // Imagem única
            fit: BoxFit.cover,
            height: 200, // Altura ajustada para dar destaque
            width: double.infinity, // Ocupa toda a largura do container
          ),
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

  // Widget para o texto de exemplo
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