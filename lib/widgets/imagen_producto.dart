import 'package:flutter/material.dart';

import '../models/producto.dart';

/// Muestra la imagen del producto; si falla, usa la imagen de respaldo
/// y, si también falla, un ícono.
class ImagenProducto extends StatelessWidget {
  final Producto producto;
  final double? width;
  final double? height;

  const ImagenProducto({
    super.key,
    required this.producto,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    Widget icono() => Container(
          width: width,
          height: height,
          color: Colors.grey.shade200,
          alignment: Alignment.center,
          child: const Icon(Icons.image_not_supported, color: Colors.grey),
        );

    Widget red(String url, Widget Function() siFalla) {
      if (url.isEmpty) return siFalla();
      return Image.network(
        url,
        width: width,
        height: height,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, progreso) => progreso == null
            ? child
            : SizedBox(
                width: width,
                height: height,
                child: const Center(
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
        errorBuilder: (context, error, stack) => siFalla(),
      );
    }

    return red(producto.imagen, () => red(producto.imagenRespaldo, icono));
  }
}
