import 'package:flutter_test/flutter_test.dart';

import 'package:entrega_api/models/producto.dart';

void main() {
  test('Repara textos con doble codificación', () {
    expect(Producto.reparar('TelÃ©fono ClÃ¡sico'), 'Teléfono Clásico');
    expect(Producto.reparar('Samsung'), 'Samsung');
  });

  test('Lee la respuesta de la API', () {
    final r = RespuestaProductos.fromJson({
      'estado': 'ok',
      'consulta': 'samsung',
      'total_catalogo': 400,
      'total_resultados': 1,
      'productos': [
        {
          'id': 1,
          'nombre': 'TelÃ©fono inteligente Samsung',
          'descripcion': 'Desc',
          'imagen': 'https://example.com/a.png',
          'imagen_respaldo': '',
          'marca': 'Samsung',
          'modelo': 'SAM-0101',
          'categoria': 'Tecnologia',
          'tipo': 'TelÃ©fono inteligente',
          'costo': 6297.6,
          'precio': 9840,
          'existencia': 29,
          'disponible': true,
          'moneda': 'DOP',
        }
      ],
    });
    expect(r.totalResultados, 1);
    expect(r.productos.first.nombre, 'Teléfono inteligente Samsung');
    expect(r.productos.first.precio, 9840.0);
  });
}
