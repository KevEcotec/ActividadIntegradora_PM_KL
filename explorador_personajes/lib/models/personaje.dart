class Personaje {
  final int id;
  final String nombre;
  final String estado;
  final String especie;
  final String imagenUrl;

  const Personaje({
    required this.id,
    required this.nombre,
    required this.estado,
    required this.especie,
    required this.imagenUrl,
  });

  factory Personaje.fromJson(Map<String, dynamic> json) {
    return Personaje(
      id: json['id'] as int,
      nombre: (json['name'] as String?) ?? 'Sin nombre',
      estado: (json['status'] as String?) ?? 'Desconocido',
      especie: (json['species'] as String?) ?? 'Desconocida',
      imagenUrl: (json['image'] as String?) ?? '',
    );
  }
}
