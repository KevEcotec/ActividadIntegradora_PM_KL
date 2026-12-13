import 'package:material_ui/material_ui.dart';

import '../models/personaje.dart';
import '../widgets/personaje_imagen.dart';

class PersonajeDetalleScreen extends StatelessWidget {
  const PersonajeDetalleScreen({required this.personaje, super.key});

  final Personaje personaje;

  @override
  Widget build(BuildContext context) {
    const estados = {
      'Alive': 'Vivo',
      'Dead': 'Muerto',
      'unknown': 'Desconocido',
    };

    final estado = estados[personaje.estado] ?? 'Desconocido';
    return Scaffold(
      appBar: AppBar(title: const Text('Detalle del personaje')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              PersonajeImagen(url: personaje.imagenUrl, lado: 240),
              const SizedBox(height: 16),
              Text(
                personaje.nombre,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 12),
              Text('Especie: ${personaje.especie}'),
              Text('Estado: $estado'),
            ],
          ),
        ),
      ),
    );
  }
}
