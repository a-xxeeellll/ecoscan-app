// guardan los reportes EN MEMORIA (una lista
// estática), ya que no me dio tiempo de conectar sqflite. Todas las
// pantallas comparten la misma lista porque _reportes es 'static'.
class ReportesService {
  static final List<Map<String, dynamic>> _reportes = [];

  List<Map<String, dynamic>> obtenerReportes() => _reportes;

  void agregarReporte(Map<String, dynamic> reporte) {
    _reportes.add(reporte);
  }

  int get total => _reportes.length;
}