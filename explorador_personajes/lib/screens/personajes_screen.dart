import 'package:material_ui/material_ui.dart';

import '../models/personaje.dart';
import '../services/personaje_service.dart';
import '../widgets/personaje_imagen.dart';
import 'personaje_detalle_screen.dart';
import 'configuracion_screen.dart';

class PersonajesScreen extends StatefulWidget {
  const PersonajesScreen({
    required this.servicio,
    required this.alCambiarTema,
    super.key,
  });

  final PersonajeService servicio;
  final ValueChanged<bool> alCambiarTema;

  @override
  State<PersonajesScreen> createState() => _PersonajesScreenState();
}

class _PersonajesScreenState extends State<PersonajesScreen> {
  late Future<List<Personaje>> _consulta;

  final _formKey = GlobalKey<FormState>();
  final _busquedaController = TextEditingController();
  String _textoBusqueda = '';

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

  void _buscar() {
    if (_formKey.currentState?.validate() != true) return;

    FocusScope.of(context).unfocus();

    setState(() {
      _textoBusqueda = _busquedaController.text.trim().toLowerCase();
    });
  }

  void _limpiarBusqueda() {
    _formKey.currentState?.reset();
    _busquedaController.clear();

    setState(() {
      _textoBusqueda = '';
    });
  }

  @override
  void dispose() {
    _busquedaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Personajes'),
        actions: [
          IconButton(
            tooltip: 'Configuración',
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push<void>(
                context,
                MaterialPageRoute<void>(
                  builder: (context) =>
                      ConfiguracionScreen(alCambiarTema: widget.alCambiarTema),
                ),
              );
            },
          ),
        ],
      ),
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

          final visibles = personajes.where((personaje) {
            return personaje.nombre.toLowerCase().contains(_textoBusqueda);
          }).toList();

          final lista = ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: visibles.length,
            itemBuilder: (context, index) {
              final personaje = visibles[index];

              return Card(
                child: ListTile(
                  leading: PersonajeImagen(url: personaje.imagenUrl, lado: 48),
                  title: Text(personaje.nombre),
                  subtitle: Text(personaje.especie),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.push<void>(
                      context,
                      MaterialPageRoute<void>(
                        builder: (context) =>
                            PersonajeDetalleScreen(personaje: personaje),
                      ),
                    );
                  },
                ),
              );
            },
          );

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _busquedaController,
                        decoration: const InputDecoration(
                          labelText: 'Buscar entre los personajes cargados',
                        ),
                        textInputAction: TextInputAction.search,
                        onFieldSubmitted: (_) => _buscar(),
                        validator: (valor) {
                          final texto = valor?.trim() ?? '';

                          if (texto.isEmpty) {
                            return 'Escribe un nombre.';
                          }

                          if (texto.length < 2) {
                            return 'Escribe al menos 2 caracteres.';
                          }

                          return null;
                        },
                      ),
                      Wrap(
                        spacing: 8,
                        children: [
                          FilledButton(
                            onPressed: _buscar,
                            child: const Text('Buscar'),
                          ),
                          TextButton(
                            onPressed: _limpiarBusqueda,
                            child: const Text('Limpiar'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: visibles.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text('No se encontraron personajes.'),
                            OutlinedButton.icon(
                              onPressed: _reintentar,
                              icon: const Icon(Icons.refresh),
                              label: const Text('Actualizar'),
                            ),
                            TextButton(
                              onPressed: _limpiarBusqueda,
                              child: const Text('Ver todos los personajes'),
                            ),
                          ],
                        ),
                      )
                    : lista,
              ),
            ],
          );
        },
      ),
    );
  }
}
