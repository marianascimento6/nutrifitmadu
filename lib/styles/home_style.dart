import 'package:flutter/material.dart';

class HomeStyle {
  // CORES
  static const Color verde = Color(0xFF2E7D32);
  static const Color verdeEscuro = Color(0xFF1B5E20);
  static const Color verdeClaro = Color(0xFFE8F5E9);

  static const Color branco = Colors.white;
  static const Color fundo = Color(0xFFF7FAF7);

  static const Color texto = Color(0xFF173A1E);
  static const Color cinza = Color(0xFF68736A);

  // TÍTULOS
  static const TextStyle titulo = TextStyle(
    fontSize: 36,
    fontWeight: FontWeight.bold,
    color: texto,
  );

  static const TextStyle tituloVerde = TextStyle(
    fontSize: 36,
    fontWeight: FontWeight.bold,
    color: verde,
  );

  static const TextStyle subtitulo = TextStyle(
    fontSize: 16,
    height: 1.5,
    color: cinza,
  );

  static const TextStyle tituloSecao = TextStyle(
    fontSize: 27,
    fontWeight: FontWeight.bold,
    color: texto,
  );
}