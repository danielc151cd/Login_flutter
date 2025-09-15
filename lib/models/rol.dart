class Rol {
  final int id;
  final String nombre;

  Rol({required this.id, required this.nombre});

  factory Rol.fromJson(Map<String, dynamic> json) {
    return Rol(id: int.parse(json["id"].toString()), nombre: json["nombre"]);
  }
}
