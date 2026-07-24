import 'package:flutter/material.dart';
import '../servicios/session_service.dart';

// PantallaLogin
//
// StatefulWidget porque necesitamos guardar en memoria lo que el usuario
// escribe y un par de banderas (_cargando, _sesionRecordada) que
// cambian la pantalla mientras se usa.

class PantallaLogin extends StatefulWidget {
  const PantallaLogin({super.key});

  @override
  State<PantallaLogin> createState() => _PantallaLoginState();
}

class _PantallaLoginState extends State<PantallaLogin> {
  final SessionService _sessionService = SessionService();

  //ifs, como en el resto de
  // las actividades.
  final TextEditingController _usuarioController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _cargando = false;
  bool _recordarSesion = false;

  // Credenciales de prueba: todavía no hay una bd de
  // usuarios ni backend conectado a EcoScan, así que por ahora se
  // valida contra un usuario fijo. Cuando se conecte sqflite (ya
  // está en la tabla de tecnologías del proyecto) esto se
  // va areemplaza por una consulta real.
  static const String _usuarioValido = "admin";
  static const String _passwordValida = "ecoscan123";

  @override
  void initState() {
    super.initState();
    //al entrar a la pantalla, revisamos shared_preferences para ver
    // si ya había una sesión guardada.
    _revisarSesionGuardada();
  }

  Future<void> _revisarSesionGuardada() async {
    final bool activa = await _sessionService.haySesionActiva();
    if (activa && mounted) {
      // Si ya había sesión, saltamos directo a Inicio sin pedir
      // login otra vez. pushReplacement para que no se pueda
      // regresar al Login con el botón de "atrás".
      Navigator.pushReplacementNamed(context, "/inicio");
    }
  }

  @override
  void dispose() {
    _usuarioController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Mismo patrón de try/catch/finally que en CaptureActivityScreen
  // (proyecto de cámara + GPS): mientras se hace algo async,
  // _cargando queda en true; si algo sale mal, se muestra un
  // SnackBar con el error, y al final (pase lo que pase) se
  // regresa _cargando a false.
  Future<void> _iniciarSesion() async {
    final String usuario = _usuarioController.text.trim();
    final String password = _passwordController.text;

    setState(() => _cargando = true);

    try {
      if (usuario.isEmpty || password.isEmpty) {
        throw 'Escribe tu usuario y tu contraseña.';
      }

      // Simulamos un pequeño retraso, como si estuviéramos
      // consultando una base de datos o un servidor.
      await Future.delayed(const Duration(milliseconds: 600));

      final bool esValido =
          usuario == _usuarioValido && password == _passwordValida;

      if (!esValido) {
        throw 'Usuario o contraseña incorrectos.';
      }

      // Solo si activó "Recordarme" guardamos la sesión en
      // shared_preferences (si no, la sesión dura solo mientras la
      // app está abierta).
      if (_recordarSesion) {
        await _sessionService.guardarSesion(usuario);
      }

      if (!mounted) return;
      Navigator.pushReplacementNamed(context, "/inicio");
    } catch (e) {
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
          backgroundColor: Colors.redAccent,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _cargando = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Un solo Scaffold en la raíz
    return Scaffold(
      appBar: AppBar(
        title: const Text("EcoScan - Iniciar sesión"),
        backgroundColor: Colors.green,
      ),
      //mientras se está
      // "cargando", mostramos un CircularProgressIndicator en vez
      // del formulario.
      body: Center(
        child: _cargando
            ? const CircularProgressIndicator()
            : SingleChildScrollView(
                padding: const EdgeInsets.all(25.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.eco, size: 80, color: Colors.green),
                    const SizedBox(height: 20),
                    const Text(
                      "Bienvenido a EcoScan",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 30),

                    // TextField simple con controller
                    TextField(
                      controller: _usuarioController,
                      decoration: const InputDecoration(
                        labelText: 'Usuario',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.person),
                      ),
                    ),
                    const SizedBox(height: 20),

                    TextField(
                      controller: _passwordController,
                      obscureText: true,
                      decoration: const InputDecoration(
                        labelText: 'Contraseña',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.lock),
                      ),
                    ),
                    const SizedBox(height: 10),

                    // widget SwitchListTile que se usó para
                    // "Activar Modo Oscuro", aquí para
                    // "Recordarme".
                    SwitchListTile(
                      title: const Text('Recordarme'),
                      value: _recordarSesion,
                      onChanged: (bool valor) {
                        setState(() => _recordarSesion = valor);
                      },
                    ),
                    const SizedBox(height: 20),

                    ElevatedButton.icon(
                      onPressed: _iniciarSesion,
                      icon: const Icon(Icons.login),
                      label: const Text('Iniciar sesión'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(220, 50),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      "Usuario de prueba: admin / ecoscan123",
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
