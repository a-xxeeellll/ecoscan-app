import 'dart:convert';
import 'package:http/http.dart' as http;

// ApiService: encapsula la petición a la API de calidad del aire.
// Mismo patrón que SessionService: la pantalla no sabe CÓMO se obtienen
// los datos, solo le pide al servicio que se los dé.
class ApiService {
  static const String _baseUrl =
      'https://air-quality-api.open-meteo.com/v1/air-quality';

  // Coordenadas de Querétaro (donde se ubica el proyecto EcoScan).
  // Más adelante se puede reemplazar por la ubicación real del usuario
  // usando geolocator, como ya se hizo en el proyecto de cámara+GPS.
  Future<Map<String, dynamic>> obtenerCalidadAire({
    double latitud = 20.5888,
    double longitud = -100.3899,
  }) async {
    final Uri url = Uri.parse(
      '$_baseUrl?latitude=$latitud&longitude=$longitud&current=pm10,pm2_5,ozone,us_aqi',
    );

    // http.get() manda la petición y espera la respuesta del servidor.
    final http.Response respuesta = await http.get(url);

    if (respuesta.statusCode != 200) {
      // statusCode 200 = "todo salió bien". Cualquier otro valor
      // significa que la API falló o no encontró lo pedido.
      throw 'No se pudo obtener la información de calidad del aire.';
    }

    // El cuerpo de la respuesta (respuesta.body) llega como texto plano
    // en formato JSON; jsonDecode lo convierte en un Map utilizable.
    final Map<String, dynamic> datos = jsonDecode(respuesta.body);
    return datos['current'] as Map<String, dynamic>;
  }
}
