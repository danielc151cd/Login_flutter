class Usuario {
  final String idUsuario;
  final String cedulaUsuario;
  final String nombresUsuario;
  final String apellidosUsuarios;
  final String correoUsuario;
  final String nomloginUsuario;
  final String contraseniaUsario;
  final String idRol;

  Usuario({
    required this.idUsuario,
    required this.cedulaUsuario,
    required this.nombresUsuario,
    required this.apellidosUsuarios,
    required this.correoUsuario,
    required this.nomloginUsuario,
    required this.contraseniaUsario,
    required this.idRol,
  });

  factory Usuario.fromJson(Map<String, dynamic> json) {
    return Usuario(
      idUsuario: json["idUsuario"],
      cedulaUsuario: json["cedulaUsuario"],
      nombresUsuario: json["nombresUsuario"],
      apellidosUsuarios: json["apellidosUsuarios"],
      correoUsuario: json["correoUsuario"],
      nomloginUsuario: json["nomloginUsuario"],
      contraseniaUsario: json["contraseniaUsario"],
      idRol: json["idRol"],
    );
  }
}
