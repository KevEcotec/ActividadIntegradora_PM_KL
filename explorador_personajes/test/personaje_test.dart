import 'package:explorador_personajes/models/personaje.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Convierte los datos de la API en un Personaje', () {
    final personaje = Personaje.fromJson({
      'id': 1,
      'name': 'Rick Sanchez',
      'status': 'Alive',
      'species': 'Human',
      'image': 'https://rickandmortyapi.com/api/character/avatar/1.jpeg',
    });

    expect(personaje.id, 1);
    expect(personaje.nombre, 'Rick Sanchez');
    expect(personaje.estado, 'Alive');
    expect(personaje.especie, 'Human');
    expect(personaje.imagenUrl, endsWith('/1.jpeg'));
  });

  test('Usa valores predeterminados cuando faltan datos opcionales', () {
    final personaje = Personaje.fromJson({'id': 2});

    expect(personaje.nombre, 'Sin nombre');
    expect(personaje.estado, 'Desconocido');
    expect(personaje.especie, 'Desconocida');
    expect(personaje.imagenUrl, isEmpty);
  });
}