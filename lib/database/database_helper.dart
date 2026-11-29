import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/producto.dart';

class DatabaseHelper {
  // Patrón Singleton
  static final DatabaseHelper instance = DatabaseHelper._internal();
  static Database? _database;

  DatabaseHelper._internal();

  factory DatabaseHelper() => instance;

  static const String _nombreBaseDatos = 'inventario.db';
  static const int _versionBaseDatos = 1;
  static const String tablaProductos = 'productos';

  /// Getter para obtener la conexión activa o inicializarla si aún no existe.
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  /// Obtiene la ruta con getDatabasesPath(), construye el path con join() y abre SQLite.
  Future<Database> _initDatabase() async {
    try {
      final dbPath = await getDatabasesPath();
      final path = join(dbPath, _nombreBaseDatos);

      return await openDatabase(
        path,
        version: _versionBaseDatos,
        onCreate: _onCreate,
      );
    } catch (e) {
      throw Exception('Error al inicializar la base de datos SQLite: $e');
    }
  }

  /// Crea automáticamente la tabla productos durante el primer arranque (RF1).
  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $tablaProductos (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT NOT NULL,
        descripcion TEXT,
        precio REAL NOT NULL CHECK (precio >= 0),
        cantidad INTEGER NOT NULL CHECK (cantidad >= 0)
      )
    ''');
  }

  /// CREATE: Inserta un nuevo Producto omitiendo su id y retorna el id generado.
  Future<int> insertarProducto(Producto producto) async {
    try {
      final db = await database;
      return await db.insert(
        tablaProductos,
        producto.toMap(incluirId: false),
        conflictAlgorithm: ConflictAlgorithm.abort,
      );
    } catch (e) {
      throw Exception('No se pudo registrar el producto: $e');
    }
  }

  /// READ: Consulta todos los registros ordenados alfabéticamente por nombre.
  Future<List<Producto>> obtenerProductos() async {
    try {
      final db = await database;
      final List<Map<String, dynamic>> mapas = await db.query(
        tablaProductos,
        orderBy: 'nombre COLLATE NOCASE ASC',
      );
      return mapas.map((mapa) => Producto.fromMap(mapa)).toList();
    } catch (e) {
      throw Exception('No se pudieron consultar los productos: $e');
    }
  }

  /// UPDATE: Actualiza un registro existente identificado por su ID usando whereArgs.
  Future<int> actualizarProducto(Producto producto) async {
    if (producto.id == null) {
      throw Exception('El producto a actualizar debe tener un ID válido.');
    }
    try {
      final db = await database;
      return await db.update(
        tablaProductos,
        producto.toMap(incluirId: false),
        where: 'id = ?',
        whereArgs: [producto.id],
      );
    } catch (e) {
      throw Exception('No se pudo actualizar el producto: $e');
    }
  }

  /// DELETE: Elimina únicamente el registro correspondiente a su ID usando whereArgs.
  Future<int> eliminarProducto(int id) async {
    try {
      final db = await database;
      return await db.delete(
        tablaProductos,
        where: 'id = ?',
        whereArgs: [id],
      );
    } catch (e) {
      throw Exception('No se pudo eliminar el producto: $e');
    }
  }

  /// Cierra la conexión de forma controlada si es necesario.
  Future<void> cerrar() async {
    final db = _database;
    if (db != null) {
      await db.close();
      _database = null;
    }
  }
}
