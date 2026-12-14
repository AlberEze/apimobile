import 'package:flutter/material.dart';

import '../models/producto.dart';
import '../services/api_service.dart';
import '../widgets/imagen_producto.dart';
import 'detalle_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService _api = ApiService();
  final TextEditingController _buscador = TextEditingController();

  late Future<RespuestaProductos> _futuro;

  @override
  void initState() {
    super.initState();
    // Al iniciar se consulta con parámetro vacío: todo el catálogo.
    _futuro = _api.buscarProductos('');
  }

  @override
  void dispose() {
    _buscador.dispose();
    super.dispose();
  }

  void _buscar([String? texto]) {
    if (texto != null) _buscador.text = texto;
    FocusScope.of(context).unfocus();
    setState(() {
      _futuro = _api.buscarProductos(_buscador.text);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Productos'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: Column(
        children: [
          _barraBusqueda(),
          _accesosRapidos(),
          Expanded(child: _resultados()),
        ],
      ),
    );
  }

  Widget _barraBusqueda() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
      child: TextField(
        controller: _buscador,
        textInputAction: TextInputAction.search,
        onSubmitted: (_) => _buscar(),
        decoration: InputDecoration(
          hintText: 'Buscar (ej. samsung)',
          prefixIcon: const Icon(Icons.search),
          suffixIcon: IconButton(
            icon: const Icon(Icons.clear),
            tooltip: 'Limpiar',
            onPressed: () => _buscar(''),
          ),
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  Widget _accesosRapidos() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          ActionChip(
            label: const Text('Todos'),
            onPressed: () => _buscar(''),
          ),
          const SizedBox(width: 8),
          ActionChip(
            label: const Text('samsung'),
            onPressed: () => _buscar('samsung'),
          ),
        ],
      ),
    );
  }

  Widget _resultados() {
    return FutureBuilder<RespuestaProductos>(
      future: _futuro,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.wifi_off, size: 48, color: Colors.red),
                  const SizedBox(height: 12),
                  Text(
                    'No se pudo consultar la API.\n${snapshot.error}',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: () => _buscar(),
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            ),
          );
        }

        final datos = snapshot.data!;
        if (datos.productos.isEmpty) {
          return const Center(child: Text('No se encontraron productos.'));
        }

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                '${datos.totalResultados} resultado(s) de '
                '${datos.totalCatalogo} en el catálogo',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async {
                  _buscar();
                  await _futuro;
                },
                child: ListView.builder(
                  itemCount: datos.productos.length,
                  itemBuilder: (context, i) =>
                      _tarjeta(datos.productos[i]),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _tarjeta(Producto p) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => DetalleScreen(producto: p)),
        ),
        child: Row(
          children: [
            ImagenProducto(producto: p, width: 100, height: 100),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p.nombre,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text('${p.marca} · ${p.categoria}'),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Text(
                          '${p.moneda} ${p.precio.toStringAsFixed(2)}',
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          p.disponible ? 'Disponible' : 'Agotado',
                          style: TextStyle(
                            color: p.disponible ? Colors.green : Colors.red,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
