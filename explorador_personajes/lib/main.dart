import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'screens/personajes_screen.dart';
import 'services/personaje_service.dart';

const claveTema = 'modo_oscuro';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final preferencias = SharedPreferencesAsync();
  final modoOscuro = await preferencias.getBool(claveTema) ?? false;

  runApp(MyApp(modoOscuroInicial: modoOscuro));
}

class MyApp extends StatefulWidget {
  const MyApp({required this.modoOscuroInicial, super.key});

  final bool modoOscuroInicial;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _preferencias = SharedPreferencesAsync();
  final _servicio = PersonajeService();
  late bool _modoOscuro;

  @override
  void initState() {
    super.initState();
    _modoOscuro = widget.modoOscuroInicial;
  }

  Future<void> _cambiarTema(bool activo) async {
    setState(() {
      _modoOscuro = activo;
    });

    await _preferencias.setBool(claveTema, activo);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Explorador de personajes',
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      darkTheme: ThemeData(
        colorSchemeSeed: Colors.teal,
        brightness: Brightness.dark,
      ),
      themeMode: _modoOscuro ? ThemeMode.dark : ThemeMode.light,
      home: PersonajesScreen(servicio: _servicio, alCambiarTema: _cambiarTema),
    );
  }
}
