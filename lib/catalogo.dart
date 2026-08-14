import 'producto.dart';

class Catalogo {
  final List<Producto> _productos = [];
  int _contadorId = 1;

  // Agregar Producto (CREATE)
  Producto agregarProducto({
    required String nombre,
    required double precio,
    required int cantidad,
    required String categoria,
    required String descripcion,
  }) {
    // Autogenerar ID en formato PROD-001, PROD-002, etc.
    String id = 'PROD-${_contadorId.toString().padLeft(3, '0')}';
    _contadorId++;

    Producto nuevo = Producto(
      id: id,
      nombre: nombre,
      precio: precio,
      cantidad: cantidad,
      categoria: categoria,
      descripcion: descripcion,
    );

    _productos.add(nuevo);
    return nuevo;
  }

  // Obtener Todos los Productos (READ ALL)
  List<Producto> obtenerProductos() {
    return List.unmodifiable(_productos);
  }

  // Buscar Producto por ID, Nombre o Categoría (READ SEARCH)
  List<Producto> buscarProductos(String query) {
    if (query.isEmpty) return [];
    
    final queryLower = query.toLowerCase();
    return _productos.where((p) {
      return p.id.toLowerCase() == queryLower ||
             p.nombre.toLowerCase().contains(queryLower) ||
             p.categoria.toLowerCase().contains(queryLower);
    }).toList();
  }

  // Obtener un Producto por su ID exacto
  Producto? obtenerPorId(String id) {
    final idLower = id.toLowerCase();
    try {
      return _productos.firstWhere((p) => p.id.toLowerCase() == idLower);
    } catch (_) {
      return null;
    }
  }

  // Actualizar Producto (UPDATE)
  bool actualizarProducto(
    String id, {
    String? nombre,
    double? precio,
    int? cantidad,
    String? categoria,
    String? descripcion,
  }) {
    final producto = obtenerPorId(id);
    if (producto == null) return false;

    if (nombre != null && nombre.trim().isNotEmpty) {
      producto.nombre = nombre.trim();
    }
    if (precio != null && precio >= 0) {
      producto.precio = precio;
    }
    if (cantidad != null && cantidad >= 0) {
      producto.cantidad = cantidad;
    }
    if (categoria != null && categoria.trim().isNotEmpty) {
      producto.categoria = categoria.trim();
    }
    if (descripcion != null && descripcion.trim().isNotEmpty) {
      producto.descripcion = descripcion.trim();
    }

    return true;
  }

  // Eliminar Producto (DELETE)
  bool eliminarProducto(String id) {
    final inicialLength = _productos.length;
    final idLower = id.toLowerCase();
    _productos.removeWhere((p) => p.id.toLowerCase() == idLower);
    return _productos.length < inicialLength;
  }
}
