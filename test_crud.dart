import 'lib/catalogo.dart';
import 'lib/producto.dart';

void main() {
  print('=== INICIANDO PRUEBAS UNITARIAS CRUD ===');
  final catalogo = Catalogo();

  // 1. Prueba de Agregar Producto (CREATE)
  print('\n1. Probando Agregar Producto...');
  final p1 = catalogo.agregarProducto(
    nombre: 'Camiseta Deportiva',
    precio: 29.99,
    cantidad: 15,
    categoria: 'Ropa',
    descripcion: 'Camiseta de poliéster para hacer deporte',
  );
  
  final p2 = catalogo.agregarProducto(
    nombre: 'Zapatos de Correr',
    precio: 89.50,
    cantidad: 8,
    categoria: 'Calzado',
    descripcion: 'Zapatos con amortiguación premium',
  );

  print('Producto 1 creado: $p1');
  print('Producto 2 creado: $p2');

  assert(p1.id == 'PROD-001', 'ID del primer producto debe ser PROD-001');
  assert(p2.id == 'PROD-002', 'ID del segundo producto debe ser PROD-002');
  assert(catalogo.obtenerProductos().length == 2, 'El catálogo debería tener 2 productos');
  print('[OK] Agregar Producto exitoso.');

  // 2. Prueba de Buscar Producto (READ)
  print('\n2. Probando Búsqueda de Productos...');
  final resultadosNombre = catalogo.buscarProductos('Camiseta');
  final resultadosCategoria = catalogo.buscarProductos('Calzado');
  final resultadosId = catalogo.buscarProductos('PROD-001');
  final resultadosVacios = catalogo.buscarProductos('Inexistente');

  assert(resultadosNombre.length == 1 && resultadosNombre.first.nombre == 'Camiseta Deportiva', 'Fallo al buscar por nombre');
  assert(resultadosCategoria.length == 1 && resultadosCategoria.first.categoria == 'Calzado', 'Fallo al buscar por categoría');
  assert(resultadosId.length == 1 && resultadosId.first.id == 'PROD-001', 'Fallo al buscar por ID');
  assert(resultadosVacios.isEmpty, 'Fallo: Búsqueda inexistente debería retornar lista vacía');
  print('[OK] Buscar Producto exitoso.');

  // 3. Prueba de Actualizar Producto (UPDATE)
  print('\n3. Probando Actualización de Producto...');
  final bool actualizado = catalogo.actualizarProducto(
    'PROD-002',
    precio: 95.00,
    cantidad: 12,
    descripcion: 'Zapatos deportivos con amortiguación mejorada',
  );

  assert(actualizado == true, 'La actualización debería ser exitosa');
  final p2Actualizado = catalogo.obtenerPorId('PROD-002');
  assert(p2Actualizado != null, 'El producto PROD-002 debería existir');
  assert(p2Actualizado!.precio == 95.00, 'El precio debería haberse actualizado a 95.00');
  assert(p2Actualizado!.cantidad == 12, 'La cantidad debería haberse actualizado a 12');
  assert(p2Actualizado!.descripcion == 'Zapatos deportivos con amortiguación mejorada', 'La descripción debería haberse actualizado');
  // Verificar que el nombre no cambió
  assert(p2Actualizado!.nombre == 'Zapatos de Correr', 'El nombre no debería haber cambiado');
  print('Producto actualizado: $p2Actualizado');
  print('[OK] Actualizar Producto exitoso.');

  // 4. Prueba de Eliminar Producto (DELETE)
  print('\n4. Probando Eliminación de Producto...');
  final bool eliminado = catalogo.eliminarProducto('PROD-001');
  assert(eliminado == true, 'La eliminación de PROD-001 debería ser exitosa');
  assert(catalogo.obtenerPorId('PROD-001') == null, 'PROD-001 no debería existir en el catálogo');
  assert(catalogo.obtenerProductos().length == 1, 'El catálogo debería tener 1 producto ahora');
  
  final bool eliminadoInexistente = catalogo.eliminarProducto('PROD-999');
  assert(eliminadoInexistente == false, 'Eliminar un producto inexistente debería retornar false');
  print('[OK] Eliminar Producto exitoso.');

  print('\n=== ¡TODAS LAS PRUEBAS PASARON EXITOSAMENTE! ===');
}
