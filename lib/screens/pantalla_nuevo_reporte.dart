import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:geolocator/geolocator.dart';
import '../servicios/reportes_service.dart';

class PantallaNuevoReporte extends StatefulWidget {
  const PantallaNuevoReporte({super.key});

  @override
  State<PantallaNuevoReporte> createState() => _PantallaNuevoReporteState();
}

class _PantallaNuevoReporteState extends State<PantallaNuevoReporte> {
  final ReportesService _reportesService = ReportesService();
  final TextEditingController _descripcionController = TextEditingController();

  File? _foto;
  Position? _ubicacion;
  String _categoria = "Basura";
  bool _cargando = false;
  String? _errorMensaje;

  final List<String> _categorias = [
    "Basura", "Bache", "Luminaria dañada", "Fuga de agua",
    "Graffiti", "Árbol caído", "Otro",
  ];

  @override
  void dispose() {
    _descripcionController.dispose();
    super.dispose();
  }

  // Mismo patrón que CaptureActivityScreen (proyecto de clase):
  // primero se obtiene la ubicación, luego se abre la cámara.
  Future<void> _tomarFotoYUbicacion() async {
    setState(() {
      _cargando = true;
      _errorMensaje = null;
    });

    try {
      bool servicioActivo = await Geolocator.isLocationServiceEnabled();
      if (!servicioActivo) {
        throw 'Activa el GPS del dispositivo.';
      }

      LocationPermission permiso = await Geolocator.checkPermission();
      if (permiso == LocationPermission.denied) {
        permiso = await Geolocator.requestPermission();
        if (permiso == LocationPermission.denied) {
          throw 'Permiso de ubicación denegado.';
        }
      }

      Position posicion = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      final ImagePicker picker = ImagePicker();
      final XFile? imagen = await picker.pickImage(source: ImageSource.camera);

      if (imagen == null) {
        // El usuario canceló la cámara, no es un error.
        setState(() => _cargando = false);
        return;
      }

      setState(() {
        _ubicacion = posicion;
        _foto = File(imagen.path);
      });
    } catch (e) {
      setState(() => _errorMensaje = e.toString());
    } finally {
      setState(() => _cargando = false);
    }
  }

  void _guardarReporte() {
    if (_foto == null || _ubicacion == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Primero toma la fotografía (incluye la ubicación).')),
      );
      return;
    }
    if (_descripcionController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Escribe una descripción.')),
      );
      return;
    }

    final DateTime ahora = DateTime.now();

    _reportesService.agregarReporte({
      "foto": _foto!.path,
      "categoria": _categoria,
      "descripcion": _descripcionController.text.trim(),
      "latitud": _ubicacion!.latitude,
      "longitud": _ubicacion!.longitude,
      "fecha": "${ahora.day}/${ahora.month}/${ahora.year}",
      "hora": "${ahora.hour}:${ahora.minute.toString().padLeft(2, '0')}",
    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Nuevo Reporte"),
        backgroundColor: const Color(0xFF2E7D32),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GestureDetector(
              onTap: _cargando ? null : _tomarFotoYUbicacion,
              child: Container(
                height: 200,
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F6F3),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: _cargando
                    ? const Center(child: CircularProgressIndicator())
                    : _foto == null
                        ? const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.camera_alt, size: 40, color: Color(0xFF2E7D32)),
                                SizedBox(height: 8),
                                Text("Tomar Fotografía"),
                              ],
                            ),
                          )
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: Image.file(_foto!, fit: BoxFit.cover, width: double.infinity),
                          ),
              ),
            ),
            if (_errorMensaje != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(_errorMensaje!, style: const TextStyle(color: Colors.red)),
              ),
            if (_ubicacion != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  "📍 ${_ubicacion!.latitude.toStringAsFixed(5)}, ${_ubicacion!.longitude.toStringAsFixed(5)}",
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ),
            const SizedBox(height: 20),

            const Text("Categoría", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _categoria,
              decoration: const InputDecoration(border: OutlineInputBorder()),
              items: _categorias
                  .map((cat) => DropdownMenuItem(value: cat, child: Text(cat)))
                  .toList(),
              onChanged: (valor) => setState(() => _categoria = valor!),
            ),
            const SizedBox(height: 20),

            const Text("Descripción", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            TextField(
              controller: _descripcionController,
              maxLines: 3,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Describe el problema...",
              ),
            ),
            const SizedBox(height: 30),

            ElevatedButton.icon(
              onPressed: _guardarReporte,
              icon: const Icon(Icons.save),
              label: const Text("Guardar"),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2E7D32),
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 52),
              ),
            ),
          ],
        ),
      ),
    );
  }
}