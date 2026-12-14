import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/producto.dart';

/// Consulta la API: https://softecard.net/productos.php?consulta=PARAMETRO
/// Con consulta vacía ("") devuelve todo el catálogo.
class ApiService {
  static const String _base = 'https://softecard.net/productos.php';

  Future<RespuestaProductos> buscarProductos(String consulta) async {
    final url = Uri.parse(_base).replace(
      queryParameters: {'consulta': consulta.trim()},
    );

    final respuesta =
        await http.get(url).timeout(const Duration(seconds: 20));

    if (respuesta.statusCode != 200) {
      throw Exception('Error del servidor (${respuesta.statusCode})');
    }

    final datos =
        jsonDecode(utf8.decode(respuesta.bodyBytes)) as Map<String, dynamic>;

    if (datos['estado'] != 'ok') {
      throw Exception('La API respondió: ${datos['estado']}');
    }

    return RespuestaProductos.fromJson(datos);
  }
}
