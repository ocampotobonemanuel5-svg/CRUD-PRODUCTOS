# CRUD-PRODUCTOS

Taller 1: Lógica Dart + GitHub. Sistema de gestión de catálogo de productos por consola.

## Estructura del Proyecto

El proyecto sigue la siguiente estructura:
- `bin/main.dart`: Interfaz por consola y menú interactivo.
- `lib/producto.dart`: Clase que define el modelo de un `Producto`.
- `lib/catalogo.dart`: Clase que gestiona el CRUD en memoria del catálogo.

## Requisitos

- Flutter / Dart SDK instalado.

## Ejecución

Para iniciar la aplicación por consola, ejecuta el siguiente comando:

```bash
dart bin/main.dart
```

O si el SDK no está en tus variables de entorno globales, puedes usar la ruta completa:
```powershell
C:\flutter\bin\dart.bat bin/main.dart
```

## Características
- **Crear**: Permite agregar un producto con nombre, precio, cantidad, categoría y descripción. Los IDs se generan de manera automática.
- **Leer**: Muestra la lista de todos los productos o busca coincidencias por nombre, ID o categoría.
- **Actualizar**: Modifica campos de productos existentes especificando su ID.
- **Eliminar**: Remueve un producto del catálogo por su ID.
- **Persistencia**: Los datos se almacenan temporalmente en memoria durante la ejecución de la consola.
