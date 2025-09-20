import 'package:flutter/material.dart';
import 'package:login_php/models/usuario.dart';

class HomeScreen extends StatefulWidget {
  final Usuario usuario;

  HomeScreen({required this.usuario});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _mainController;
  late AnimationController _cardController;
  late AnimationController _floatingController;

  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotateAnimation;
  late Animation<double> _floatingAnimation;

  List<GlobalKey> cardKeys = [];
  bool showCards = false;

  @override
  void initState() {
    super.initState();

    for (int i = 0; i < 5; i++) {
      cardKeys.add(GlobalKey());
    }

    _mainController = AnimationController(
      duration: Duration(milliseconds: 1200),
      vsync: this,
    );

    _cardController = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );

    _floatingController = AnimationController(
      duration: Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );

    _slideAnimation = Tween<Offset>(
      begin: Offset(0, 0.5),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: Interval(0.2, 0.8, curve: Curves.elasticOut),
      ),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: Interval(0.4, 1.0, curve: Curves.bounceOut),
      ),
    );

    _rotateAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _mainController, curve: Curves.elasticOut),
    );

    _floatingAnimation = Tween<double>(begin: -10.0, end: 10.0).animate(
      CurvedAnimation(parent: _floatingController, curve: Curves.easeInOut),
    );

    _startAnimations();
  }

  void _startAnimations() async {
    _mainController.forward();
    await Future.delayed(Duration(milliseconds: 600));
    setState(() {
      showCards = true;
    });
    _cardController.forward();
  }

  @override
  void dispose() {
    _mainController.dispose();
    _cardController.dispose();
    _floatingController.dispose();
    super.dispose();
  }

  Widget _buildAnimatedCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required int index,
  }) {
    return AnimatedBuilder(
      animation: _cardController,
      builder: (context, child) {
        double animationValue = _cardController.value;
        double delay = index * 0.1;
        double cardAnimation = (animationValue - delay).clamp(0.0, 1.0);

        return Transform.scale(
          scale: 0.9 + (cardAnimation * 0.1),
          child: Transform.translate(
            offset: Offset((1 - cardAnimation) * 80, 0),
            child: Opacity(
              opacity: cardAnimation,
              child: Container(
                margin: EdgeInsets.only(bottom: 15),
                padding: EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [color.withOpacity(0.9), color.withOpacity(0.6)],
                  ),
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: color.withOpacity(0.25),
                      blurRadius: 12,
                      offset: Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 55,
                      height: 55,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.25),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Icon(icon, color: Colors.white, size: 28),
                    ),
                    SizedBox(width: 18),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            subtitle,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.white.withOpacity(0.7),
                      size: 14,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFAD0C4), Color(0xFFFBC2EB), Color(0xFFB5FFFC)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: AnimatedBuilder(
              animation: _fadeAnimation,
              builder: (context, child) {
                return Opacity(
                  opacity: _fadeAnimation.value,
                  child: SlideTransition(
                    position: _slideAnimation,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          // Header
                          ScaleTransition(
                            scale: _scaleAnimation,
                            child: Column(
                              children: [
                                CircleAvatar(
                                  radius: 55,
                                  backgroundColor: Colors.white.withOpacity(
                                    0.3,
                                  ),
                                  child: Icon(
                                    Icons.person,
                                    size: 70,
                                    color: Colors.pinkAccent,
                                  ),
                                ),
                                SizedBox(height: 15),
                                Text(
                                  "¡Hola, ${widget.usuario.nombresUsuario}! 💕",
                                  style: TextStyle(
                                    fontSize: 26,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  "Bienvenida a tu perfil",
                                  style: TextStyle(
                                    fontSize: 15,
                                    color: Colors.white.withOpacity(0.9),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: 35),

                          // Tarjetas
                          if (showCards) ...[
                            _buildAnimatedCard(
                              icon: Icons.fingerprint,
                              title: "ID de Usuario",
                              subtitle: "${widget.usuario.idUsuario}",
                              color: Colors.pinkAccent,
                              index: 0,
                            ),
                            _buildAnimatedCard(
                              icon: Icons.email,
                              title: "Correo",
                              subtitle: "${widget.usuario.correoUsuario}",
                              color: Colors.purpleAccent,
                              index: 1,
                            ),
                            _buildAnimatedCard(
                              icon: Icons.person,
                              title: "Nombre Completo",
                              subtitle:
                                  "${widget.usuario.nombresUsuario} ${widget.usuario.apellidosUsuarios}",
                              color: Colors.teal,
                              index: 2,
                            ),
                            _buildAnimatedCard(
                              icon: Icons.account_box,
                              title: "Usuario",
                              subtitle: "${widget.usuario.nomloginUsuario}",
                              color: Colors.orangeAccent,
                              index: 3,
                            ),
                            _buildAnimatedCard(
                              icon: Icons.security,
                              title: "Rol del Sistema",
                              subtitle: "Nivel ${widget.usuario.idRol}",
                              color: Colors.redAccent,
                              index: 4,
                            ),
                          ],

                          SizedBox(height: 30),

                          // Botón cerrar sesión
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: ElevatedButton(
                              onPressed: () => Navigator.pop(context),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.pinkAccent,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                elevation: 4,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.logout,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    "Cerrar Sesión",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
