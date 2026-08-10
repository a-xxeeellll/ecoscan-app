import 'package:flutter/material.dart';
import '../servicios/session_service.dart';

// PantallaInicio. StatelessWidget por ahora: el total de reportes
// todavía es un valor fijo, porque sqflite aún no está conectado.
// El único estado real de esta pantalla (la sesión) vive en
// SessionService / shared_preferences, no en el widget.
//
class PantallaInicio extends StatelessWidget {
  const PantallaInicio({super.key});

  // Mismo patrón de _cerrarSesion() en clases pasadas para borrar
  // shared_preferences y regresar a la pantalla de Login.
  Future<void> _cerrarSesion(BuildContext context) async {
    await SessionService().cerrarSesion();
    // ignore: use_build_context_synchronously
    Navigator.pushReplacementNamed(context, "/");
  }

  @override
  Widget build(BuildContext context) {
    const int totalReportes = 18; // dato de ejemplo
    const int reportesPendientes = 5; // dato de ejemplo
    const int reportesAtendidos = 13; // dato de ejemplo

    return Scaffold(
      backgroundColor: const Color(0xFFF3F6F3),
      body: CustomScrollView(
        slivers: [
          // Header curvo con degradado, en vez de un AppBar plano.
          SliverToBoxAdapter(
            child: ClipPath(
              clipper: _RecorteCurvo(),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(24, 60, 24, 60),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF1B5E20), Color(0xFF43A047)],
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              "Hola 👋",
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white70,
                              ),
                            ),
                            Text(
                              "EcoScan",
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        IconButton(
                          icon: const Icon(Icons.logout, color: Colors.white),
                          tooltip: "Cerrar sesión",
                          onPressed: () => _cerrarSesion(context),
                        ),
                      ],
                    ),
                    const SizedBox(height: 28),

                    // Tarjeta flotante con las 3 estadísticas, encima
                    // del degradado.
                    Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 20,
                        horizontal: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.15),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _EstadisticaItem(
                            valor: totalReportes,
                            etiqueta: "Total",
                            color: const Color(0xFF2E7D32),
                          ),
                          _DivisorVertical(),
                          _EstadisticaItem(
                            valor: reportesPendientes,
                            etiqueta: "Pendientes",
                            color: Colors.orange,
                          ),
                          _DivisorVertical(),
                          _EstadisticaItem(
                            valor: reportesAtendidos,
                            etiqueta: "Atendidos",
                            color: Colors.blue,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Contenido debajo del header curvo.
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const Text(
                  "Acciones rápidas",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 14),

                // Grid de accesos rápidos por categoría.
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  childAspectRatio: 1.3,
                  children: [
                    _TarjetaAccion(
                      icono: Icons.list_alt,
                      titulo: "Ver Reportes",
                      color: const Color(0xFF2E7D32),
                      onTap: () {
                        Navigator.pushNamed(context, "/lista-reportes");
                      },
                    ),
                    _TarjetaAccion(
                      icono: Icons.map,
                      titulo: "Ver Mapa",
                      color: Colors.blue,
                      onTap: () {
                        Navigator.pushNamed(context, "/mapa");
                      },
                    ),
                    _TarjetaAccion(
                      icono: Icons.delete_outline,
                      titulo: "Basura",
                      color: Colors.brown,
                      onTap: () {},
                    ),
                    _TarjetaAccion(
                      icono: Icons.warning_amber_rounded,
                      titulo: "Baches",
                      color: Colors.orange,
                      onTap: () {},
                    ),
                    _TarjetaAccion(
                      icono: Icons.air,
                      titulo: "Calidad del Aire",
                      color: Colors.teal,
                      onTap: () {
                        Navigator.pushNamed(context, "/calidad-aire");
                      },
                    ),
                  ],
                ),
              ]),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.pushNamed(context, "/nuevo-reporte");
        },
        backgroundColor: const Color(0xFF2E7D32),
        icon: const Icon(Icons.add_a_photo),
        label: const Text("Nuevo Reporte"),
      ),
    );
  }
}

// Clipper para el borde curvo del header.
class _RecorteCurvo extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 40);
    path.quadraticBezierTo(
      size.width / 2,
      size.height,
      size.width,
      size.height - 40,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

// Un número + etiqueta, reutilizado 3 veces en la fila de
// estadísticas (Total / Pendientes / Atendidos).
class _EstadisticaItem extends StatelessWidget {
  final int valor;
  final String etiqueta;
  final Color color;

  const _EstadisticaItem({
    required this.valor,
    required this.etiqueta,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "$valor",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          etiqueta,
          style: const TextStyle(fontSize: 12, color: Colors.black54),
        ),
      ],
    );
  }
}

class _DivisorVertical extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 36, color: Colors.black12);
  }
}

// Tarjeta de acceso rápido usada en el GridView.
class _TarjetaAccion extends StatelessWidget {
  final IconData icono;
  final String titulo;
  final Color color;
  final VoidCallback onTap;

  const _TarjetaAccion({
    required this.icono,
    required this.titulo,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      elevation: 2,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(icono, color: color, size: 26),
              ),
              const SizedBox(height: 10),
              Text(
                titulo,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
