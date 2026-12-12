import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/personaje.dart';

class PersonajeService {
  Future<List<Personaje>> obtenerPersonajes() async {
    final url = Uri.parse('https://rickandmortyapi.com/api/character');
    final respuesta = await http.get(url).timeout(const Duration(seconds: 10));

    if (respuesta.statusCode != 200) {
      throw Exception('No se pudieron cargar los personajes.');
    }

    final datos =
        jsonDecode(utf8.decode(respuesta.bodyBytes)) as Map<String, dynamic>;
    final resultados = datos['results'] as List<dynamic>;

    final personajes = <Personaje>[];
    for (final resultado in resultados) {
      personajes.add(Personaje.fromJson(resultado as Map<String, dynamic>));
    }

    return personajes;
  }
}
