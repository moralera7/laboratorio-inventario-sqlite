# Laboratorio: Desarrollo de una Aplicación Móvil con Base de Datos Local SQLite (`Inventario`)

## 1. Nombre del laboratorio
Desarrollo de una aplicación móvil con base de datos local SQLite (**Inventario**).

## 2. Nombre completo del estudiante
Raul Alejandro Morales Landaverde

## 3. Asignatura
Técnicas de Calidad de Software

## 4. Objetivo del proyecto
Desarrollar una aplicación móvil denominada **Inventario**, utilizando **Flutter** y **SQLite** como sistema de almacenamiento local persistente, aplicando arquitectura limpia por capas, separación de responsabilidades, validación estricta de datos de entrada, consultas SQL parametrizadas, manejo controlado de errores mediante `try/catch`, pruebas funcionales y documentación técnica completa.

## 5. Descripción de la aplicación
**Inventario** es una aplicación móvil multiplataforma (Android / iOS) que permite administrar el catálogo de productos de un inventario mediante operaciones CRUD completas (**Create, Read, Update, Delete**). Toda la información se almacena de forma local en una base de datos SQLite (`inventario.db`), garantizando que los productos registrados, editados o eliminados mantengan su estado incluso después de cerrar completamente la aplicación desde la bandeja de aplicaciones recientes.

## 6. Tecnologías utilizadas
* **Framework:** Flutter (SDK estable >= 3.0.0, ref. 3.44.8)
* **Lenguaje:** Dart (ref. 3.12.2)
* **Motor de base de datos local:** SQLite (`sqflite: ^2.4.6`)
* **Gestión de rutas del sistema de archivos:** `path: ^1.9.1`
* **Plataformas destino:** Android e iOS
* **Control de versiones:** Git y GitHub

## 7. Requisitos para ejecutar el proyecto
* Tener instalado **Flutter SDK** (canal estable) y **Dart SDK**.
* Contar con **Android Studio** (con Android SDK y un emulador AVD configurado) o **Visual Studio Code** con las extensiones de Flutter y Dart.
* Dispositivo físico Android/iOS con depuración USB habilitada o emulador activo (`flutter devices`).

## 8. Instrucciones de instalación
1. Clonar este repositorio en su equipo local:
   ```bash
   git clone https://github.com/moralera7/laboratorio-inventario-sqlite.git
   ```
2. Ingresar al directorio del proyecto:
   ```bash
   cd laboratorio-inventario-sqlite
   ```
3. Descargar e instalar las dependencias declaradas en `pubspec.yaml`:
   ```bash
   flutter pub get
   ```

## 9. Instrucciones para ejecutar la aplicación
1. Verificar que exista un emulador o dispositivo móvil conectado:
   ```bash
   flutter devices
   ```
2. Ejecutar el análisis estático para confirmar ausencia de errores:
   ```bash
   flutter analyze
   ```
3. Ejecutar las pruebas unitarias y de widgets incluidas:
   ```bash
   flutter test
   ```
4. Iniciar la aplicación en el emulador o dispositivo móvil:
   ```bash
   flutter run
   ```

## 10. Estructura de carpetas
```text
laboratorio-inventario-sqlite/
│
├── android/                        # Configuración nativa Android
├── ios/                            # Configuración nativa iOS
│
├── lib/
│   ├── main.dart                   # Punto de entrada e inicialización de SQLite
│   ├── models/
│   │   └── producto.dart           # Entidad Producto (toMap, fromMap, copyWith)
│   ├── database/
│   │   └── database_helper.dart    # Singleton SQLite (inventario.db) y operaciones CRUD
│   ├── screens/
│   │   ├── lista_productos_screen.dart       # Pantalla principal de listado y eliminación
│   │   └── formulario_producto_screen.dart   # Pantalla unificada de registro y edición
│   └── widgets/
│       └── producto_card.dart      # Tarjeta reutilizable para visualizar cada producto
│
├── docs/
│   ├── matriz_pruebas.md           # Matriz con las 16 pruebas funcionales documentadas
│   └── evidencias/                 # Capturas E1–E8 de ejecución real en dispositivo/emulador
│
├── test/
│   └── producto_test.dart          # Pruebas unitarias del modelo y widget ProductoCard
│
├── .gitignore
├── pubspec.yaml
├── pubspec.lock
└── README.md
```

## 11. Descripción de las operaciones CRUD implementadas
Todas las operaciones de base de datos se encapsulan en `lib/database/database_helper.dart` utilizando el patrón **Singleton**, bloques `try/catch` y consultas parametrizadas:
* **Inicialización (`_initDatabase` / `_onCreate`):** Crea automáticamente la base de datos `inventario.db` y la tabla `productos` con restricciones `PRIMARY KEY AUTOINCREMENT`, `NOT NULL` y `CHECK (precio >= 0)`, `CHECK (cantidad >= 0)`.
* **Create (`insertarProducto`):** Convierte la entidad `Producto` mediante `toMap(incluirId: false)` para permitir el autoincremento del identificador e inserta el registro en SQLite devolviendo el `id` generado.
* **Read (`obtenerProductos`):** Consulta todos los registros de la tabla `productos` ordenados alfabéticamente por nombre (`ORDER BY nombre COLLATE NOCASE ASC`) y los mapea a objetos `Producto` con `Producto.fromMap()`.
* **Update (`actualizarProducto`):** Actualiza los atributos de un producto existente identificándolo de forma segura mediante su clave primaria con `where: 'id = ?'` y `whereArgs: [producto.id]`.
* **Delete (`eliminarProducto`):** Previa confirmación del usuario mediante un `AlertDialog`, elimina el registro seleccionado usando `where: 'id = ?'` y `whereArgs: [id]`.

## 12. Enlace o referencia a la matriz de pruebas
* Documento completo con los 16 casos de prueba funcionales (`P01` – `P16`): [`docs/matriz_pruebas.md`](docs/matriz_pruebas.md)

## 13. Enlace o referencia a las evidencias
* Carpeta con las capturas reales de ejecución (`E1` – `E8`): [`docs/evidencias/`](docs/evidencias/)

## 14. Conclusiones del estudiante
La implementación de una base de datos local SQLite en Flutter mediante `sqflite` permitió comprobar la importancia de desacoplar la capa de persistencia (`DatabaseHelper` y el modelo `Producto`) de la interfaz gráfica. El uso de consultas parametrizadas con `whereArgs`, restricciones `CHECK` en la definición de la tabla, validaciones de formulario en tiempo real y bloques `try/catch` garantiza la integridad de los datos almacenados y previene fallos en tiempo de ejecución, asegurando una persistencia confiable tras el cierre completo de la aplicación.
