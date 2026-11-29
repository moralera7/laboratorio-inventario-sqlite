class Producto {
  final int? id;
  final String nombre;
  final String descripcion;
  final double precio;
  final int cantidad;

  const Producto({
    this.id,
    required this.nombre,
    this.descripcion = '',
    required this.precio,
    required this.cantidad,
  });

  /// Convierte la instancia de Producto a un Map compatible con SQLite.
  /// Si [incluirId] es false (por defecto en INSERT), se omite el campo 'id'
  /// para que SQLite genere el AUTOINCREMENT automáticamente.
  Map<String, dynamic> toMap({bool incluirId = false}) {
    final map = <String, dynamic>{
      'nombre': nombre.trim(),
      'descripcion': descripcion.trim(),
      'precio': precio,
      'cantidad': cantidad,
    };
    if (incluirId && id != null) {
      map['id'] = id;
    }
    return map;
  }

  /// Crea una instancia de Producto a partir de un registro (Map) de SQLite.
  factory Producto.fromMap(Map<String, dynamic> map) {
    return Producto(
      id: map['id'] as int?,
      nombre: (map['nombre'] as String?) ?? '',
      descripcion: (map['descripcion'] as String?) ?? '',
      precio: (map['precio'] as num?)?.toDouble() ?? 0.0,
      cantidad: (map['cantidad'] as num?)?.toInt() ?? 0,
    );
  }

  /// Crea una copia del Producto modificando únicamente los campos indicados.
  Producto copyWith({
    int? id,
    String? nombre,
    String? descripcion,
    double? precio,
    int? cantidad,
  }) {
    return Producto(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      descripcion: descripcion ?? this.descripcion,
      precio: precio ?? this.precio,
      cantidad: cantidad ?? this.cantidad,
    );
  }
}
