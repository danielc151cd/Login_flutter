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

    // Crear keys para cada tarjeta
    for (int i = 0; i < 5; i++) {
      cardKeys.add(GlobalKey());
    }

    // Controlador principal para la entrada
    _mainController = AnimationController(
      duration: Duration(milliseconds: 1200),
      vsync: this,
    );

    // Controlador para las tarjetas
    _cardController = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );

    // Controlador para animación flotante continua
    _floatingController = AnimationController(
      duration: Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);

    // Animaciones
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

    // Iniciar animaciones
    _startAnimations();
  }

  void _startAnimations() async {
    _mainController.forward();

    // Esperar un poco y mostrar las tarjetas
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
          scale: 0.8 + (cardAnimation * 0.2),
          child: Transform.translate(
            offset: Offset((1 - cardAnimation) * 100, 0),
            child: Opacity(
              opacity: cardAnimation,
              child: Container(
                margin: EdgeInsets.only(bottom: 15),
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [color.withOpacity(0.8), color.withOpacity(0.6)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: color.withOpacity(0.3),
                      blurRadius: 15,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: AnimatedBuilder(
                        animation: _floatingAnimation,
                        builder: (context, child) {
                          return Transform.translate(
                            offset: Offset(0, _floatingAnimation.value * 0.3),
                            child: Icon(icon, color: Colors.white, size: 30),
                          );
                        },
                      ),
                    ),
                    SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            subtitle,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                    AnimatedBuilder(
                      animation: _rotateAnimation,
                      builder: (context, child) {
                        return Transform.rotate(
                          angle: _rotateAnimation.value * 0.1,
                          child: Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.white.withOpacity(0.7),
                            size: 16,
                          ),
                        );
                      },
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
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF667eea), Color(0xFF764ba2), Color(0xFFf093fb)],
            stops: [0.0, 0.5, 1.0],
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
                          // Header animado
                          ScaleTransition(
                            scale: _scaleAnimation,
                            child: Container(
                              margin: EdgeInsets.only(bottom: 40),
                              child: Column(
                                children: [
                                  // Avatar animado con efecto flotante
                                  AnimatedBuilder(
                                    animation: _floatingAnimation,
                                    builder: (context, child) {
                                      return Transform.translate(
                                        offset: Offset(
                                          0,
                                          _floatingAnimation.value,
                                        ),
                                        child: Container(
                                          width: 120,
                                          height: 120,
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: [
                                                Colors.white.withOpacity(0.3),
                                                Colors.white.withOpacity(0.1),
                                              ],
                                            ),
                                            shape: BoxShape.circle,
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black.withOpacity(
                                                  0.2,
                                                ),
                                                blurRadius: 30,
                                                offset: Offset(0, 15),
                                              ),
                                            ],
                                          ),
                                          child: AnimatedBuilder(
                                            animation: _rotateAnimation,
                                            builder: (context, child) {
                                              return Transform.rotate(
                                                angle:
                                                    _rotateAnimation.value *
                                                    0.05,
                                                child: Icon(
                                                  Icons.account_circle,
                                                  size: 80,
                                                  color: Colors.white,
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                      );
                                    },
                                  ),

                                  SizedBox(height: 20),

                                  // Título de bienvenida
                                  TweenAnimationBuilder<double>(
                                    tween: Tween(begin: 0, end: 1),
                                    duration: Duration(milliseconds: 1000),
                                    builder: (context, value, child) {
                                      return Opacity(
                                        opacity: value,
                                        child: Transform.scale(
                                          scale: 0.8 + (value * 0.2),
                                          child: Text(
                                            "¡Bienvenido!",
                                            style: TextStyle(
                                              fontSize: 32,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white,
                                              shadows: [
                                                Shadow(
                                                  color: Colors.black
                                                      .withOpacity(0.3),
                                                  offset: Offset(0, 2),
                                                  blurRadius: 4,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),

                                  SizedBox(height: 10),

                                  // Nombre del usuario
                                  TweenAnimationBuilder<double>(
                                    tween: Tween(begin: 0, end: 1),
                                    duration: Duration(milliseconds: 1200),
                                    builder: (context, value, child) {
                                      return Transform.translate(
                                        offset: Offset(0, (1 - value) * 20),
                                        child: Opacity(
                                          opacity: value,
                                          child: Text(
                                            "${widget.usuario.nombresUsuario}",
                                            style: TextStyle(
                                              fontSize: 20,
                                              color: Colors.white.withOpacity(
                                                0.9,
                                              ),
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),

                          // Tarjetas de información con animaciones escalonadas
                          if (showCards) ...[
                            _buildAnimatedCard(
                              icon: Icons.fingerprint,
                              title: "ID de Usuario",
                              subtitle: "${widget.usuario.idUsuario}",
                              color: Color(0xFF4CAF50),
                              index: 0,
                            ),

                            _buildAnimatedCard(
                              icon: Icons.email,
                              title: "Correo Electrónico",
                              subtitle: "${widget.usuario.correoUsuario}",
                              color: Color(0xFF2196F3),
                              index: 1,
                            ),

                            _buildAnimatedCard(
                              icon: Icons.person,
                              title: "Nombre Completo",
                              subtitle:
                                  "${widget.usuario.nombresUsuario} ${widget.usuario.apellidosUsuarios}",
                              color: Color(0xFF9C27B0),
                              index: 2,
                            ),

                            _buildAnimatedCard(
                              icon: Icons.account_box,
                              title: "Usuario de Login",
                              subtitle: "${widget.usuario.nomloginUsuario}",
                              color: Color(0xFFFF9800),
                              index: 3,
                            ),

                            _buildAnimatedCard(
                              icon: Icons.security,
                              title: "Rol del Sistema",
                              subtitle: "Nivel ${widget.usuario.idRol}",
                              color: Color(0xFFF44336),
                              index: 4,
                            ),
                          ],

                          SizedBox(height: 30),

                          // Botones de acción animados
                          AnimatedBuilder(
                            animation: _cardController,
                            builder: (context, child) {
                              return Opacity(
                                opacity: _cardController.value,
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: TweenAnimationBuilder<double>(
                                        tween: Tween(begin: 0, end: 1),
                                        duration: Duration(milliseconds: 1500),
                                        builder: (context, value, child) {
                                          return Transform.scale(
                                            scale: value,
                                            child: Container(
                                              height: 50,
                                              decoration: BoxDecoration(
                                                gradient: LinearGradient(
                                                  colors: [
                                                    Colors.white.withOpacity(
                                                      0.2,
                                                    ),
                                                    Colors.white.withOpacity(
                                                      0.1,
                                                    ),
                                                  ],
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                border: Border.all(
                                                  color: Colors.white
                                                      .withOpacity(0.3),
                                                  width: 1,
                                                ),
                                              ),
                                              child: ElevatedButton(
                                                onPressed: () {
                                                  Navigator.pop(context);
                                                },
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor:
                                                      Colors.transparent,
                                                  shadowColor:
                                                      Colors.transparent,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          15,
                                                        ),
                                                  ),
                                                ),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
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
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),

                          SizedBox(height: 20),

                          // Partículas decorativas animadas
                          Container(
                            height: 80,
                            child: AnimatedBuilder(
                              animation: _floatingController,
                              builder: (context, child) {
                                return Stack(
                                  children: List.generate(5, (index) {
                                    double offset =
                                        (_floatingAnimation.value *
                                            (index + 1) *
                                            0.3) %
                                        100;
                                    return Positioned(
                                      left: (index * 60.0) % 300,
                                      top: offset,
                                      child: Container(
                                        width: 20,
                                        height: 20,
                                        decoration: BoxDecoration(
                                          color: Colors.white.withOpacity(0.1),
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                    );
                                  }),
                                );
                              },
                            ),
                          ),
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
