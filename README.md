# entrega_api

Aplicación Flutter sencilla que consulta la API de productos:

```
https://softecard.net/productos.php?consulta=PARAMETRO
```

- Al abrir, consulta con parámetro vacío (`""`) y muestra todo el catálogo.
- El buscador permite consultar cualquier texto, por ejemplo `samsung`.
- Accesos rápidos: **Todos** (`""`) y **samsung**.
- Al tocar un producto se abre su detalle (precio, marca, modelo, categoría, existencia).

## Estructura

```
lib/
  main.dart                     # Punto de entrada
  models/producto.dart          # Modelo Producto y respuesta de la API
  services/api_service.dart     # Llamada HTTP a la API
  screens/home_screen.dart      # Buscador y lista de resultados
  screens/detalle_screen.dart   # Detalle de un producto
  widgets/imagen_producto.dart  # Imagen con respaldo si falla
```

## Ejecutar

```bash
flutter pub get
flutter run
```
