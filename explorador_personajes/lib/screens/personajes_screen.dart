import 'package:material_ui/material_ui.dart';

import '../models/personaje.dart';
import '../services/personaje_service.dart';

class PersonajesScreen extends StatefulWidget {
  const PersonajesScreen({required this.servicio, super.key});

  final PersonajeService servicio;

  @override
  State<PersonajesScreen> createState() => _PersonajesScreenState();
}

class _PersonajesScreenState extends State<PersonajesScreen> {
  late Future<List<Personaje>> _consulta;

  @override
  void initState() {
    super.initState();
    _consulta = widget.servicio.obtenerPersonajes();
  }

  void _reintentar() {
    setState(() {
      _consulta = widget.servicio.obtenerPersonajes();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Personajes')),
      body: FutureBuilder<List<Personaje>>(
        future: _consulta,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('No se pudieron cargar los personajes.'),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: _reintentar,
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          }

          final personajes = snapshot.data ?? [];
          if (personajes.isEmpty) {
            return const Center(child: Text('No hay personajes para mostrar.'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: personajes.length,
            itemBuilder: (context, index) {
              final personaje = personajes[index];
              const icono = Icon(Icons.person_outline);

              return Card(
                child: ListTile(
                  leading: personaje.imagenUrl.isEmpty
                      ? icono
                      : Image.network(
                          personaje.imagenUrl,
                          width: 48,
                          height: 48,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => icono,
                        ),
                  title: Text(personaje.nombre),
                  subtitle: Text(personaje.especie),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
