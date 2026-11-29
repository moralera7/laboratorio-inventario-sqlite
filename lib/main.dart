import 'package:flutter/material.dart';
import 'database/database_helper.dart';
import 'screens/lista_productos_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializa la base de datos inventario.db y la tabla productos en el primer arranque (RF1)
  try {
    await DatabaseHelper.instance.database;
  } catch (e) {
    debugPrint('Error inicializando SQLite en arranque: $e');
  }

  runApp(const InventarioApp());
}

class InventarioApp extends StatelessWidget {
  const InventarioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Inventario SQLite',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const ListaProductosScreen(),
    );
  }
}
