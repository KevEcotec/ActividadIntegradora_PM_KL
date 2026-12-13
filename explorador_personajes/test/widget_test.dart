import 'dart:async';

import 'package:explorador_personajes/models/personaje.dart';
import 'package:explorador_personajes/screens/personajes_screen.dart';
import 'package:explorador_personajes/services/personaje_service.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

class ServicioDePrueba extends PersonajeService {
  final primeraConsulta = Completer<List<Personaje>>();
  int consultas = 0;

  @override
  Future<List<Personaje>> obtenerPersonajes() {
    consultas++;

    if (consultas == 1) {
      return primeraConsulta.future;
    }

    return Future.value(const [
      Personaje(
        id: 1,
        nombre: 'Rick Sanchez',
        estado: 'Alive',
        especie: 'Human',
        imagenUrl: '',
      ),
    ]);
  }
}

void main() {
  testWidgets('Muestra carga, error y personajes al reintentar', (
    tester,
  ) async {
    final servicio = ServicioDePrueba();

    await tester.pumpWidget(
      MaterialApp(
        home: PersonajesScreen(servicio: servicio, alCambiarTema: (_) {}),
      ),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    servicio.primeraConsulta.completeError(Exception('Sin conexión'));

    await tester.pumpAndSettle();

    expect(find.text('No se pudieron cargar los personajes.'), findsOneWidget);

    await tester.tap(find.text('Reintentar'));
    await tester.pumpAndSettle();

    expect(servicio.consultas, 2);
    expect(find.text('Rick Sanchez'), findsOneWidget);

    await tester.tap(find.text('Rick Sanchez'));
    await tester.pumpAndSettle();

    expect(find.text('Detalle del personaje'), findsOneWidget);

    expect(find.text('Estado: Alive'), findsOneWidget);
    expect(servicio.consultas, 2);
  });
}
