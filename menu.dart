import 'dart:io';
import 'agregar_libro.dart';
import 'listar_libros.dart';      // Import de Axebiel
import 'actualizar_libro.dart';  // Import de Axebiel
import 'eliminar_libro.dart';    // Import de Jordy

List<Map<String, dynamic>> libros = [];

void main() {
  bool salir = false;

  while (!salir) {
    print('\n============================');
    print('   GESTIÓN DE BIBLIOTECA    ');
    print('============================');
    print('1. Agregar libro');
    print('2. Listar libros');
    print('3. Actualizar libro');
    print('4. Eliminar libro');
    print('5. Salir');
    stdout.write('Seleccione una opción: ');

    String? opcion = stdin.readLineSync();

    switch (opcion) {
      case '1':
        agregarLibro(libros);
        break;
      case '2':
        listarLibros(libros);
        break;
      case '3':
        actualizarLibro(libros);
        break;
      case '4':
        eliminarLibro(libros);
        break;
      case '5':
        print('\nSaliendo del programa...');
        salir = true;
        break;
      default:
        print('\n❌ Opción inválida. Intente de nuevo.');
    }
  }
}