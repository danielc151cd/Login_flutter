import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:login_php/models/usuario.dart';

class ApiService {
  //solo funciona en emulador ya que esta configurado-no dispongo dispositivo fisico android
  static const String baseUrl = "http://10.0.2.2/APIAPPJAPON";

  // 🔹 LOGIN
  static Future<Usuario?> login(String correo, String pass) async {
    final url = Uri.parse("$baseUrl/login.php");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/x-www-form-urlencoded"},
      body: {"correoUsuario": correo, "contraseniaUsario": pass},
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data["success"] == true) {
        return Usuario.fromJson(data["usuario"]);
      } else {
        return null;
      }
    } else {
      throw Exception("Error en conexión: ${response.statusCode}");
    }
  }

  // 🔹 REGISTRO
  static Future<bool> register(
    String nombre,
    String apellido,
    String correo,
    String pass,
    String rol,
  ) async {
    final url = Uri.parse("$baseUrl/usuario.php?action=create");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/x-www-form-urlencoded"},
      body: {
        "nombresUsuario": nombre,
        "apellidosUsuarios": apellido,
        "correoUsuario": correo,
        "contraseniaUsario": pass,
        "idRol": rol, // 👈 importante para que se guarde con rol
      },
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data["success"] == true;
    } else {
      return false;
    }
  }
}
