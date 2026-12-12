import 'package:material_ui/material_ui.dart';

import 'screens/personajes_screen.dart';
import 'services/personaje_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Explorador de personajes',
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: PersonajesScreen(servicio: PersonajeService()),
    );
  }
}
