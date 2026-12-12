import 'package:material_ui/material_ui.dart';

class PersonajeImagen extends StatelessWidget {
  const PersonajeImagen({required this.url, required this.lado, super.key});

  final String url;
  final double lado;

  @override
  Widget build(BuildContext context) {
    final icono = Icon(Icons.person_outline, size: lado / 2);

    return SizedBox.square(
      dimension: lado,
      child: url.isEmpty
          ? icono
          : Image.network(
              url,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => icono,
            ),
    );
  }
}
