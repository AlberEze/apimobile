import 'dart:convert';

/// Un producto tal como lo devuelve la API de softecard.net.
class Producto {
  final int id;
  final String nombre;
  final String descripcion;
  final String imagen;
  final String imagenRespaldo;
  final String marca;
  final String modelo;
  final String categoria;
  final String tipo;
  final double precio;
  final int existencia;
  final bool disponible;
  final String moneda;

  Producto({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.imagen,
    required this.imagenRespaldo,
    required this.marca,
    required this.modelo,
    required this.categoria,
    required this.tipo,
    required this.precio,
    required this.existencia,
    required this.disponible,
    required this.moneda,
  });

  factory Producto.fromJson(Map<String, dynamic> json) {
    return Producto(
      id: (json['id'] as num?)?.toInt() ?? 0,
      nombre: reparar(json['nombre']),
      descripcion: reparar(json['descripcion']),
      imagen: json['imagen']?.toString() ?? '',
      imagenRespaldo: json['imagen_respaldo']?.toString() ?? '',
      marca: reparar(json['marca']),
      modelo: reparar(json['modelo']),
      categoria: reparar(json['categoria']),
      tipo: reparar(json['tipo']),
      precio: (json['precio'] as num?)?.toDouble() ?? 0,
      existencia: (json['existencia'] as num?)?.toInt() ?? 0,
      disponible: json['disponible'] == true,
      moneda: json['moneda']?.toString() ?? '',
    );
  }

  /// La API envía los acentos con doble codificación ("TelÃ©fono" en vez de
  /// "Teléfono"). Si se detecta ese caso, se vuelve a decodificar el texto.
  static String reparar(dynamic valor) {
    final texto = valor?.toString() ?? '';
    if (!texto.contains('Ã') && !texto.contains('Â')) return texto;
    try {
      return utf8.decode(latin1.encode(texto));
    } catch (_) {
      return texto;
    }
  }
}

/// Respuesta completa de la API.
class RespuestaProductos {
  final String consulta;
  final int totalCatalogo;
  final int totalResultados;
  final List<Producto> productos;

  RespuestaProductos({
    required this.consulta,
    required this.totalCatalogo,
    required this.totalResultados,
    required this.productos,
  });

  factory RespuestaProductos.fromJson(Map<String, dynamic> json) {
    final lista = (json['productos'] as List?) ?? [];
    return RespuestaProductos(
      consulta: json['consulta']?.toString() ?? '',
      totalCatalogo: (json['total_catalogo'] as num?)?.toInt() ?? 0,
      totalResultados: (json['total_resultados'] as num?)?.toInt() ?? 0,
      productos: lista
          .map((p) => Producto.fromJson(p as Map<String, dynamic>))
          .toList(),
    );
  }
}
