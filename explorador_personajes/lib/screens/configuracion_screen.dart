import 'package:material_ui/material_ui.dart';

class ConfiguracionScreen extends StatelessWidget {
  const ConfiguracionScreen({required this.alCambiarTema, super.key});

  final ValueChanged<bool> alCambiarTema;

  @override
  Widget build(BuildContext context) {
    final modoOscuro = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(title: const Text('Configuración')),
      body: SwitchListTile(
        title: const Text('Modo oscuro'),
        value: modoOscuro,
        onChanged: alCambiarTema,
      ),
    );
  }
}
