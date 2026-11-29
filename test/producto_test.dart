import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:inventario_sqlite/models/producto.dart';
import 'package:inventario_sqlite/widgets/producto_card.dart';

void main() {
  group('Pruebas del modelo Producto', () {
    test('toMap sin id omite el campo id para permitir AUTOINCREMENT', () {
      const producto = Producto(
        id: 1,
        nombre: 'Cuaderno',
        descripcion: 'Rayado',
        precio: 3.50,
        cantidad: 25,
      );

      final map = producto.toMap(incluirId: false);
      expect(map.containsKey('id'), isFalse);
      expect(map['nombre'], 'Cuaderno');
      expect(map['descripcion'], 'Rayado');
      expect(map['precio'], 3.50);
      expect(map['cantidad'], 25);
    });

    test('fromMap reconstruye correctamente el objeto Producto', () {
      final map = {
        'id': 7,
        'nombre': 'Lápiz',
        'descripcion': 'HB #2',
        'precio': 0.50,
        'cantidad': 100,
      };

      final producto = Producto.fromMap(map);
      expect(producto.id, 7);
      expect(producto.nombre, 'Lápiz');
      expect(producto.descripcion, 'HB #2');
      expect(producto.precio, 0.50);
      expect(producto.cantidad, 100);
    });

    test('copyWith actualiza únicamente los atributos especificados', () {
      const original = Producto(
        id: 2,
        nombre: 'Cuaderno',
        descripcion: 'Rayado',
        precio: 3.50,
        cantidad: 25,
      );

      final modificado = original.copyWith(precio: 4.00, cantidad: 20);
      expect(modificado.id, 2);
      expect(modificado.nombre, 'Cuaderno');
      expect(modificado.precio, 4.00);
      expect(modificado.cantidad, 20);
    });
  });

  group('Pruebas de Widget ProductoCard', () {
    testWidgets('Muestra "Sin descripción" cuando la descripción está vacía',
        (WidgetTester tester) async {
      const producto = Producto(
        id: 3,
        nombre: 'Borrador',
        descripcion: '',
        precio: 0.75,
        cantidad: 40,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ProductoCard(
              producto: producto,
              onEditar: () {},
              onEliminar: () {},
            ),
          ),
        ),
      );

      expect(find.text('Borrador'), findsOneWidget);
      expect(find.text('Sin descripción'), findsOneWidget);
      expect(find.text('Precio: \$0.75'), findsOneWidget);
      expect(find.text('Cantidad: 40'), findsOneWidget);
    });
  });
}
