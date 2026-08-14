import 'dart:io';
import '../lib/catalogo.dart';
import '../lib/producto.dart';

void main() {
  final Catalogo catalogo = Catalogo();
  bool ejecutando = true;

  // Cargar algunos datos iniciales para demostración si se desea, o comenzar vacío.
  // Vamos a iniciar vacío para que el usuario experimente con el CRUD limpio.

  while (ejecutando) {
    mostrarMenu();
    stdout.write('\nSelecciona una opción: ');
    String? opcion = stdin.readLineSync()?.trim();

    switch (opcion) {
      case '1':
        crearProductoMenu(catalogo);
        break;
      case '2':
        listarProductosMenu(catalogo);
        break;
      case '3':
        buscarProductoMenu(catalogo);
        break;
      case '4':
        actualizarProductoMenu(catalogo);
        break;
      case '5':
        eliminarProductoMenu(catalogo);
        break;
      case '6':
        print('\n¡Gracias por usar el Catálogo de Productos! Saliendo...');
        ejecutando = false;
        break;
      default:
        print('\n[ERROR] Opción no válida. Inténtalo de nuevo.');
    }

    if (ejecutando) {
      stdout.write('\nPresiona ENTER para continuar...');
      stdin.readLineSync();
    }
  }
}

void mostrarMenu() {
  print('\n======================================');
  print('    MENÚ - CATÁLOGO DE PRODUCTOS      ');
  print('======================================');
  print('1. Agregar Producto');
  print('2. Listar Todos los Productos');
  print('3. Buscar Producto');
  print('4. Actualizar Producto');
  print('5. Eliminar Producto');
  print('6. Salir');
  print('======================================');
}

// === FUNCIONES AUXILIARES DE ENTRADA Y VALIDACIÓN ===

String leerCadena(String prompt, {bool obligatoria = true, String? valorActual}) {
  while (true) {
    if (valorActual != null) {
      stdout.write('$prompt (Actual: "$valorActual", ENTER para mantener): ');
    } else {
      stdout.write(prompt);
    }

    String? entrada = stdin.readLineSync()?.trim();
    if (entrada == null || entrada.isEmpty) {
      if (valorActual != null) {
        return valorActual;
      }
      if (!obligatoria) {
        return '';
      }
      print('[ERROR] El campo es obligatorio. Por favor ingresa un valor.');
      continue;
    }
    return entrada;
  }
}

double leerDouble(String prompt, {bool obligatorio = true, double? valorActual}) {
  while (true) {
    if (valorActual != null) {
      stdout.write('$prompt (Actual: \$${valorActual.toStringAsFixed(2)}, ENTER para mantener): ');
    } else {
      stdout.write(prompt);
    }

    String? entrada = stdin.readLineSync()?.trim();
    if (entrada == null || entrada.isEmpty) {
      if (valorActual != null) {
        return valorActual;
      }
      if (!obligatorio) {
        return 0.0;
      }
      print('[ERROR] El campo es obligatorio.');
      continue;
    }

    double? valor = double.tryParse(entrada);
    if (valor == null || valor < 0) {
      print('[ERROR] Por favor ingresa un número decimal positivo válido (ej: 19.99).');
      continue;
    }
    return valor;
  }
}

int leerEntero(String prompt, {bool obligatorio = true, int? valorActual}) {
  while (true) {
    if (valorActual != null) {
      stdout.write('$prompt (Actual: $valorActual, ENTER para mantener): ');
    } else {
      stdout.write(prompt);
    }

    String? entrada = stdin.readLineSync()?.trim();
    if (entrada == null || entrada.isEmpty) {
      if (valorActual != null) {
        return valorActual;
      }
      if (!obligatorio) {
        return 0;
      }
      print('[ERROR] El campo es obligatorio.');
      continue;
    }

    int? valor = int.tryParse(entrada);
    if (valor == null || valor < 0) {
      print('[ERROR] Por favor ingresa un número entero no negativo válido (ej: 5).');
      continue;
    }
    return valor;
  }
}

// === ACCIONES DEL MENÚ ===

void crearProductoMenu(Catalogo catalogo) {
  print('\n--- AGREGAR NUEVO PRODUCTO ---');
  String nombre = leerCadena('Nombre del producto: ');
  double precio = leerDouble('Precio: ');
  int cantidad = leerEntero('Cantidad en Stock: ');
  String categoria = leerCadena('Categoría: ');
  String descripcion = leerCadena('Descripción (opcional): ', obligatoria: false);

  Producto nuevo = catalogo.agregarProducto(
    nombre: nombre,
    precio: precio,
    cantidad: cantidad,
    categoria: categoria,
    descripcion: descripcion,
  );

  print('\n[ÉXITO] Producto agregado exitosamente:');
  print('  ID        : ${nuevo.id}');
  print('  Nombre    : ${nuevo.nombre}');
  print('  Categoría : ${nuevo.categoria}');
  print('  Precio    : \$${nuevo.precio.toStringAsFixed(2)}');
  print('  Stock     : ${nuevo.cantidad}');
  print('  Desc      : ${nuevo.descripcion.isNotEmpty ? nuevo.descripcion : "Sin descripción"}');
}

void listarProductosMenu(Catalogo catalogo) {
  print('\n--- CATÁLOGO DE PRODUCTOS ---');
  List<Producto> productos = catalogo.obtenerProductos();

  if (productos.isEmpty) {
    print('El catálogo está vacío. ¡Agrega algunos productos primero!');
    return;
  }

  // Encabezado formateado
  print(
      '${"ID".padRight(10)} | ${"Nombre".padRight(20)} | ${"Categoría".padRight(15)} | ${"Precio".padRight(10)} | ${"Stock".padRight(8)}');
  print('-' * 72);
  
  double valorTotalInventario = 0.0;
  
  for (var p in productos) {
    String precioStr = '\$${p.precio.toStringAsFixed(2)}';
    print(
        '${p.id.padRight(10)} | ${p.nombre.padRight(20)} | ${p.categoria.padRight(15)} | ${precioStr.padRight(10)} | ${p.cantidad.toString().padRight(8)}');
    valorTotalInventario += p.precio * p.cantidad;
  }
  
  print('-' * 72);
  print('Total de Productos: ${productos.length}');
  print('Valor Total del Inventario: \$${valorTotalInventario.toStringAsFixed(2)}');
}

void buscarProductoMenu(Catalogo catalogo) {
  print('\n--- BUSCAR PRODUCTOS ---');
  stdout.write('Ingresa el término de búsqueda (ID, Nombre o Categoría): ');
  String query = stdin.readLineSync()?.trim() ?? '';

  if (query.isEmpty) {
    print('[ERROR] El término de búsqueda no puede estar vacío.');
    return;
  }

  List<Producto> resultados = catalogo.buscarProductos(query);

  if (resultados.isEmpty) {
    print('\nNo se encontraron productos que coincidan con: "$query"');
  } else {
    print('\nResultados encontrados (${resultados.length}):');
    print('-' * 72);
    for (var p in resultados) {
      print(p);
      if (p.descripcion.isNotEmpty) {
        print('  Descripción: ${p.descripcion}');
      }
      print('-' * 72);
    }
  }
}

void actualizarProductoMenu(Catalogo catalogo) {
  print('\n--- ACTUALIZAR PRODUCTO ---');
  stdout.write('Ingresa el ID del producto a actualizar (ej: PROD-001): ');
  String id = stdin.readLineSync()?.trim() ?? '';

  Producto? producto = catalogo.obtenerPorId(id);
  if (producto == null) {
    print('\n[ERROR] No se encontró ningún producto con el ID: "$id"');
    return;
  }

  print('\nDatos actuales del producto. Presiona ENTER para mantener el valor actual o ingresa el nuevo valor.');
  
  String nuevoNombre = leerCadena('Nombre', obligatoria: false, valorActual: producto.nombre);
  double nuevoPrecio = leerDouble('Precio', obligatorio: false, valorActual: producto.precio);
  int nuevoCantidad = leerEntero('Cantidad en Stock', obligatorio: false, valorActual: producto.cantidad);
  String nuevoCategoria = leerCadena('Categoría', obligatoria: false, valorActual: producto.categoria);
  String nuevaDescripcion = leerCadena('Descripción', obligatoria: false, valorActual: producto.descripcion);

  bool actualizado = catalogo.actualizarProducto(
    id,
    nombre: nuevoNombre,
    precio: nuevoPrecio,
    cantidad: nuevoCantidad,
    categoria: nuevoCategoria,
    descripcion: nuevaDescripcion,
  );

  if (actualizado) {
    print('\n[ÉXITO] Producto con ID $id actualizado correctamente.');
    print(catalogo.obtenerPorId(id));
  } else {
    print('\n[ERROR] Ocurrió un error al actualizar el producto.');
  }
}

void eliminarProductoMenu(Catalogo catalogo) {
  print('\n--- ELIMINAR PRODUCTO ---');
  stdout.write('Ingresa el ID del producto a eliminar (ej: PROD-001): ');
  String id = stdin.readLineSync()?.trim() ?? '';

  Producto? producto = catalogo.obtenerPorId(id);
  if (producto == null) {
    print('\n[ERROR] No se encontró ningún producto con el ID: "$id"');
    return;
  }

  print('\n¿Estás seguro de que deseas eliminar el siguiente producto?');
  print('  $producto');
  stdout.write('Escribe "SI" para confirmar la eliminación: ');
  String confirmacion = stdin.readLineSync()?.trim().toUpperCase() ?? '';

  if (confirmacion == 'SI') {
    bool eliminado = catalogo.eliminarProducto(id);
    if (eliminado) {
      print('\n[ÉXITO] El producto con ID $id ha sido eliminado del catálogo.');
    } else {
      print('\n[ERROR] Ocurrió un error al intentar eliminar el producto.');
    }
  } else {
    print('\nEliminación cancelada.');
  }
}
