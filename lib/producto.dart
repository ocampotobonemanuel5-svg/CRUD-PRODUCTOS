// Definición de la clase Producto (Modelo)
class Producto {
  String id;
  String nombre;
  double precio;
  int cantidad;
  String categoria;
  String descripcion;

  Producto({
    required this.id,
    required this.nombre,
    required this.precio,
    required this.cantidad,
    required this.categoria,
    required this.descripcion,
  });

  @override
  String toString() {
    return 'ID: $id | Nombre: $nombre | Categoría: $categoria | Precio: \$${precio.toStringAsFixed(2)} | Stock: $cantidad';
  }
}
