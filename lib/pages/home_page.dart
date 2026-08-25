import 'package:flutter/material.dart';
import 'package:nutrifitmadu/styles/home_style.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HomeStyle.branco,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              // LOGO
              _logo(),

              // FOTO + FRASE
              _apresentacao(),

              // QUEM SOMOS
              _quemSomos(),

              // SERVIÇOS
              _servicos(),

              // RODAPÉ
              _rodape(),
            ],
          ),
        ),
      ),
    );
  }

  // =========================================================
  // LOGO
  // =========================================================

  Widget _logo() {
    return Padding(
      padding: const EdgeInsets.only(
        top: 35,
        left: 25,
        right: 25,
        bottom: 25,
      ),

      child: Column(
        children: [

          // SÍMBOLO
          Container(
            width: 75,
            height: 75,

            decoration: BoxDecoration(
              color: HomeStyle.verde,
              borderRadius: BorderRadius.circular(24),
            ),

            child: const Icon(
              Icons.eco,
              color: Colors.white,
              size: 43,
            ),
          ),

          const SizedBox(height: 15),

          // NOME
          const Text(
            'Saudavel & Sabor',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: HomeStyle.verdeEscuro,
            ),
          ),

          const SizedBox(height: 5),

          const Text(
            'Naturalidade que faz bem',
            style: TextStyle(
              fontSize: 14,
              color: HomeStyle.cinza,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // APRESENTAÇÃO
  // =========================================================

  Widget _apresentacao() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),

      child: Column(
        children: [

          // FOTO
          ClipRRect(
            borderRadius: BorderRadius.circular(28),

            child: Image.network(
              'https://images.unsplash.com/photo-1540420773420-3366772f4999'
                  '?auto=format&fit=crop&w=1000&q=85',

              height: 280,
              width: double.infinity,

              fit: BoxFit.cover,

              errorBuilder: (
                  context,
                  error,
                  stackTrace,
                  ) {
                return Container(
                  height: 280,
                  color: HomeStyle.verdeClaro,

                  child: const Center(
                    child: Icon(
                      Icons.restaurant,
                      color: HomeStyle.verde,
                      size: 70,
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 20),

          // FRASE
          Container(
            width: double.infinity,

            padding: const EdgeInsets.all(22),

            decoration: BoxDecoration(
              color: HomeStyle.verde,
              borderRadius: BorderRadius.circular(22),
            ),

            child: const Column(
              children: [

                Text(
                  'Sabor natural para uma vida mais saudável.',
                  textAlign: TextAlign.center,

                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    height: 1.3,
                  ),
                ),

                SizedBox(height: 8),

                Text(
                  'Alimentação feita com cuidado para você.',
                  textAlign: TextAlign.center,

                  style: TextStyle(
                    color: Color(0xFFE8F5E9),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // QUEM SOMOS
  // =========================================================

  Widget _quemSomos() {
    return Padding(
      padding: const EdgeInsets.all(25),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          const Text(
            'QUEM SOMOS',
            style: TextStyle(
              color: HomeStyle.verde,
              fontSize: 13,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Natureza em cada detalhe.',
            style: HomeStyle.tituloSecao,
          ),

          const SizedBox(height: 12),

          const Text(
            'Acreditamos que uma boa alimentação pode ser '
                'saudável, natural e saborosa ao mesmo tempo. '
                'Por isso, cuidamos de cada detalhe para oferecer '
                'uma experiência que faz bem para o corpo e para '
                'a rotina.',

            style: HomeStyle.subtitulo,
          ),

          const SizedBox(height: 20),

          _item(
            Icons.eco,
            'Ingredientes naturais',
          ),

          _item(
            Icons.favorite,
            'Cuidado com a saúde',
          ),

          _item(
            Icons.restaurant,
            'Qualidade em cada prato',
          ),
        ],
      ),
    );
  }

  Widget _item(
      IconData icone,
      String texto,
      ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),

      child: Row(
        children: [

          Container(
            width: 38,
            height: 38,

            decoration: BoxDecoration(
              color: HomeStyle.verdeClaro,
              borderRadius: BorderRadius.circular(12),
            ),

            child: Icon(
              icone,
              color: HomeStyle.verde,
              size: 21,
            ),
          ),

          const SizedBox(width: 12),

          Text(
            texto,
            style: const TextStyle(
              color: HomeStyle.texto,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // SERVIÇOS
  // =========================================================

  Widget _servicos() {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(25),

      color: HomeStyle.fundo,

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          const Text(
            'NOSSOS SERVIÇOS',
            style: TextStyle(
              color: HomeStyle.verde,
              fontSize: 13,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'O que você pode esperar de nós',
            style: HomeStyle.tituloSecao,
          ),

          const SizedBox(height: 25),

          _cardServico(
            Icons.restaurant_menu,
            'Alimentação saudável',
            'Refeições equilibradas e saborosas.',
          ),

          _cardServico(
            Icons.eco,
            'Ingredientes naturais',
            'Selecionamos ingredientes de qualidade.',
          ),

          _cardServico(
            Icons.delivery_dining,
            'Entrega',
            'Receba suas refeições com praticidade.',
          ),

          _cardServico(
            Icons.favorite,
            'Bem-estar',
            'Mais cuidado em cada experiência.',
          ),
        ],
      ),
    );
  }

  Widget _cardServico(
      IconData icone,
      String titulo,
      String descricao,
      ) {
    return Container(
      width: double.infinity,

      margin: const EdgeInsets.only(bottom: 14),

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(20),

        border: Border.all(
          color: const Color(0xFFE1EAE2),
        ),
      ),

      child: Row(
        children: [

          Container(
            width: 55,
            height: 55,

            decoration: BoxDecoration(
              color: HomeStyle.verdeClaro,
              borderRadius: BorderRadius.circular(16),
            ),

            child: Icon(
              icone,
              color: HomeStyle.verde,
              size: 27,
            ),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Text(
                  titulo,
                  style: const TextStyle(
                    color: HomeStyle.texto,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  descricao,
                  style: const TextStyle(
                    color: HomeStyle.cinza,
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // RODAPÉ
  // =========================================================

  Widget _rodape() {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.symmetric(
        vertical: 30,
        horizontal: 25,
      ),

      color: HomeStyle.verdeEscuro,

      child: const Column(
        children: [

          Icon(
            Icons.eco,
            color: Colors.white,
            size: 30,
          ),

          SizedBox(height: 10),

          Text(
            'Verde & Sabor',
            style: TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 7),

          Text(
            'Naturalidade que faz bem.',
            style: TextStyle(
              color: Color(0xFFC8DCC9),
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}