import 'package:shared_preferences/shared_preferences.dart';

// SessionService
//
// Esto es una extensión directa del PreferencesService que se
// hizo en la actividad de "Arquitectura Limpia", donde
// ya se guardaban usuario, contraseña y modo oscuro con
// shared_preferences, y ya existía un método para cerrar sesión
// (prefs.clear()).

// Aquí solo agregamos lo necesario para el Login: guardar si hay
// una sesión activa y qué usuario la inició, para poder mantener
// al usuario logueado aunque cierre y abra la app (la misma idea
// de "recordarme").
class SessionService {
  static const String _keySesionActiva = 'sesion_activa';
  static const String _keyUsuarioActual = 'usuario_actual';

  // Guarda que el login fue exitoso y con qué usuario.
  Future<void> guardarSesion(String usuario) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keySesionActiva, true);
    await prefs.setString(_keyUsuarioActual, usuario);
  }

  // Revisa si ya había una sesión guardada (para no pedir login
  // otra vez si el usuario activó "Recordarme").
  Future<bool> haySesionActiva() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keySesionActiva) ?? false;
  }

  Future<String> obtenerUsuarioActual() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUsuarioActual) ?? "Invitado";
  }

  // Mismo patrón que _cerrarSesion() de la actividades pasadas
  // borramos todo lo guardado en shared_preferences.
  Future<void> cerrarSesion() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
