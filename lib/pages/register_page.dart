import 'package:flutter/material.dart';
import 'package:login_php/services/api_service.dart';

class RegisterScreen extends StatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final nombreController = TextEditingController();
  final apellidoController = TextEditingController();
  final correoController = TextEditingController();
  final passController = TextEditingController();
  String mensaje = "";
  bool isLoading = false;

  void register() async {
    setState(() {
      mensaje = "Registrando...";
      isLoading = true;
    });

    bool ok = await ApiService.register(
      nombreController.text,
      apellidoController.text,
      correoController.text,
      passController.text,
      "2", // ⚠️ ejemplo: 1=admin, 2=usuario normal
    );

    setState(() {
      mensaje = ok ? "Registro exitoso 🎉" : "Error en el registro ❌";
      isLoading = false;
    });

    if (ok) {
      await Future.delayed(Duration(seconds: 1));
      Navigator.pop(context); // volver al login
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFAD0C4), // rosado pastel
              Color(0xFFFBC2EB), // lila claro
              Color(0xFFB5FFFC), // celeste suave
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 30),
            child: Column(
              children: [
                // Botón de regreso
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(
                        Icons.arrow_back_ios,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 15),

                // Título
                Column(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.white.withOpacity(0.4),
                      child: Icon(
                        Icons.person_add,
                        size: 35,
                        color: Colors.pinkAccent,
                      ),
                    ),
                    SizedBox(height: 15),
                    Text(
                      "Crear Cuenta 💕",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      "Completa todos los campos",
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 25),

                // Tarjeta de registro
                Container(
                  padding: EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.pink.withOpacity(0.15),
                        blurRadius: 12,
                        offset: Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Campo nombres
                      _buildInput(
                        controller: nombreController,
                        label: "Nombres",
                        icon: Icons.person_outline,
                      ),
                      SizedBox(height: 15),

                      // Campo apellidos
                      _buildInput(
                        controller: apellidoController,
                        label: "Apellidos",
                        icon: Icons.badge_outlined,
                      ),
                      SizedBox(height: 15),

                      // Campo correo
                      _buildInput(
                        controller: correoController,
                        label: "Correo electrónico",
                        icon: Icons.email_outlined,
                        type: TextInputType.emailAddress,
                      ),
                      SizedBox(height: 15),

                      // Campo contraseña
                      _buildInput(
                        controller: passController,
                        label: "Contraseña",
                        icon: Icons.lock_outline,
                        obscure: true,
                      ),
                      SizedBox(height: 20),

                      // Botón registro
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: isLoading ? null : register,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.pinkAccent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            elevation: 4,
                          ),
                          child:
                              isLoading
                                  ? SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        Colors.white,
                                      ),
                                    ),
                                  )
                                  : Text(
                                    "Registrarse",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.white,
                                    ),
                                  ),
                        ),
                      ),

                      SizedBox(height: 15),

                      // Mensaje de estado
                      if (mensaje.isNotEmpty)
                        Text(
                          mensaje,
                          style: TextStyle(
                            color:
                                mensaje.contains("exitoso")
                                    ? Colors.green[600]
                                    : mensaje.contains("Error")
                                    ? Colors.red[600]
                                    : Colors.blue[600],
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                    ],
                  ),
                ),

                SizedBox(height: 20),

                // Info adicional
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.security,
                      color: Colors.white.withOpacity(0.8),
                      size: 16,
                    ),
                    SizedBox(width: 8),
                    Text(
                      "Tu información está protegida",
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Método helper para inputs
  Widget _buildInput({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool obscure = false,
    TextInputType type = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      keyboardType: type,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.pinkAccent),
        filled: true,
        fillColor: Colors.pink[50],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
      textCapitalization: TextCapitalization.words,
    );
  }
}
