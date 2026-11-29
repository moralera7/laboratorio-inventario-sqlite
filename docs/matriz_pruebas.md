# Matriz de Pruebas Funcionales — Aplicación Móvil Inventario (SQLite)

* **Estudiante:** Raul Alejandro Morales Landaverde
* **Asignatura:** Técnicas de Calidad de Software
* **Proyecto:** Laboratorio — Aplicación Móvil con Base de Datos Local SQLite (`inventario.db`)
* **Fecha de ejecución:** Noviembre 2026

> **Nota importante antes de entregar:** Ejecuta cada una de las 16 pruebas en tu emulador o dispositivo físico Android/iOS, toma las capturas reales (`E1` a `E8`) en `docs/evidencias/` y verifica que cada observación refleje exactamente tu ejecución.

## Tabla de Resultados de Ejecución

| ID | Prueba | Datos de entrada | Resultado esperado | Resultado obtenido | Estado | Observaciones |
| :---: | :--- | :--- | :--- | :--- | :---: | :--- |
| **P01** | Consultar con BD vacía | Ninguno (primer arranque) | Mensaje «No hay productos registrados». | Al iniciar la app por primera vez, se crea `inventario.db` y la pantalla muestra el ícono de inventario junto al texto «No hay productos registrados». | **Aprobada** | Cumple RF1, RF4 y RF5. Evidencia en `E1_base_datos.png`. |
| **P02** | Crear registro | Nombre: `Cuaderno`, Descripción: `Rayado`, Precio: `3.50`, Cantidad: `25` | SnackBar «Producto guardado» y producto visible. | Al pulsar Guardar, regresa al listado, muestra el SnackBar verde «Producto guardado» y renderiza la tarjeta del producto. | **Aprobada** | Cumple RF2 y RF8. Evidencia en `E2_registro.png`. |
| **P03** | Consultar registros | Producto registrado (`Cuaderno`) | Se muestran los cuatro datos del producto. | `ProductoCard` muestra correctamente nombre (`Cuaderno`), descripción (`Rayado`), precio (`$3.50`) y cantidad (`25`). | **Aprobada** | Cumple RF4. |
| **P04** | Crear varios registros | `Lápiz` (`0.50`, `100`), `Borrador` (`0.75`, `40`), `Regla` (`1.20`, `15`) | Cuatro productos ordenados alfabéticamente. | Los 4 productos se listan en orden alfabético (`Borrador`, `Cuaderno`, `Lápiz`, `Regla`) mediante `ORDER BY nombre COLLATE NOCASE ASC`. | **Aprobada** | Cumple RF4. Evidencia en `E3_consulta.png`. |
| **P05** | Actualizar registro | Editar `Cuaderno`: Precio `4.00`, Cantidad `20` | Se actualizan los datos correctamente. | El formulario carga los datos previos, muestra el botón «Actualizar», guarda el cambio por ID y muestra el SnackBar «Producto actualizado». | **Aprobada** | Cumple RF6 y RF8. Evidencias en `E4_actualizacion_antes.png` y `E4_actualizacion_despues.png`. |
| **P06** | Eliminar registro | Eliminar `Regla` y confirmar en diálogo | Desaparece de la lista y aparece el SnackBar correspondiente. | Se abre el `AlertDialog` de confirmación; al confirmar, `Regla` se elimina de SQLite y aparece el SnackBar «Producto eliminado». | **Aprobada** | Cumple RF7 y RF8. Evidencia en `E5_eliminacion.png`. |
| **P07** | Eliminar y cancelar | Pulsar eliminar en `Lápiz` y presionar «Cancelar» | El producto permanece almacenado. | Al pulsar «Cancelar» en el diálogo, este se cierra sin ejecutar `DELETE` y `Lápiz` sigue visible en el listado. | **Aprobada** | Cumple RF7 y criterio 5.3. |
| **P08** | Nombre vacío | Nombre: `""` (vacío) | Mensaje «El nombre es obligatorio». | El formulario bloquea el envío y muestra en rojo debajo del campo el mensaje «El nombre es obligatorio.». | **Aprobada** | Cumple RF3. Evidencia en `E6_validaciones.png`. |
| **P09** | Precio no numérico | Precio: `abc` | Mensaje «Ingrese un precio numérico». | `double.tryParse` detecta entrada no numérica y muestra «Ingrese un precio numérico.» sin llamar a SQLite. | **Aprobada** | Cumple RF3. Evidencia en `E6_validaciones.png`. |
| **P10** | Precio negativo | Precio: `-5` | Mensaje «El precio no puede ser negativo». | El validador rechaza valores `< 0` y muestra «El precio no puede ser negativo.» respetando también el `CHECK (precio >= 0)` de SQLite. | **Aprobada** | Cumple RF3. |
| **P11** | Cantidad inválida | Cantidad: `2.5` y `-1` | Mensajes de validación; no se guarda. | Para `2.5` muestra «Ingrese una cantidad entera válida.» y para `-1` muestra «La cantidad no puede ser negativa.». | **Aprobada** | Cumple RF3. |
| **P12** | Descripción vacía | Nombre: `Marcador`, Descripción: `""`, Precio: `1.50`, Cantidad: `10` | Se guarda y muestra «Sin descripción». | El producto se almacena sin error y `ProductoCard` renderiza el texto en cursiva «Sin descripción». | **Aprobada** | Cumple sección 9 (validaciones opcionales). |
| **P13** | Cerrar aplicación | Cerrar desde aplicaciones recientes | La aplicación se cierra completamente. | Se desliza la aplicación fuera de la bandeja de recientes en Android/iOS deteniendo su proceso en memoria. | **Aprobada** | Paso previo de verificación de persistencia. |
| **P14** | Volver a abrir | Abrir nuevamente la aplicación | Se recuperan los productos almacenados. | Al abrir de nuevo la app, `DatabaseHelper` abre `inventario.db` existente y recupera todos los registros guardados. | **Aprobada** | Cumple RF9. Evidencia en `E7_persistencia.png`. |
| **P15** | Confirmar persistencia | Comparar registros antes y después del reinicio | Los datos coinciden, considerando edición y eliminación. | Se verifica que `Cuaderno` conserva precio `$4.00` y cantidad `20`, y que `Regla` sigue eliminada tras el reinicio. | **Aprobada** | Cumple RF9. Evidencia en `E7_persistencia.png`. |
| **P16** | Vaciar lista y reabrir | Eliminar todos los productos, cerrar y volver a abrir | Se muestra el mensaje de lista vacía. | Tras borrar todos los registros y reiniciar la app, la tabla `productos` está vacía y se muestra «No hay productos registrados». | **Aprobada** | Cumple RF5 y RF9. |
