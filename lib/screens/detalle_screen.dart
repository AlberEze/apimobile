import 'package:flutter/material.dart';

import '../models/producto.dart';
import '../widgets/imagen_producto.dart';

class DetalleScreen extends StatelessWidget {
  final Producto producto;

  const DetalleScreen({super.key, required this.producto});

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(producto.marca)),
      body: ListView(
        children: [
          ImagenProducto(producto: producto, height: 260),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(producto.nombre, style: tema.textTheme.titleLarge),
                const SizedBox(height: 8),
                Text(
                  '${producto.moneda} ${producto.precio.toStringAsFixed(2)}',
                  style: tema.textTheme.headlineSmall?.copyWith(
                    color: tema.colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                Text(producto.descripcion),
                const Divider(height: 32),
                _fila('Marca', producto.marca),
                _fila('Modelo', producto.modelo),
                _fila('Categoría', producto.categoria),
                _fila('Tipo', producto.tipo),
                _fila('Existencia', '${producto.existencia} unidades'),
                _fila('Disponible', producto.disponible ? 'Sí' : 'No'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _fila(String etiqueta, String valor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              etiqueta,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(child: Text(valor)),
        ],
      ),
    );
  }
}
