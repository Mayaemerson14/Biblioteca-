import 'dart:io';
import 'agregar_libro.dart'; // Importa la función de agregar libro

// Lista principal donde se almacenan los libros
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
        // Llama a la función que está en agregar_libro.dart
        agregarLibro(libros);
        break;
      case '2':
        print('\n⚠️ Opción a cargo de Axebiel.');
        break;
      case '3':
        print('\n⚠️ Opción a cargo de Axebiel.');
        break;
      case '4':
        print('\n⚠️ Opción a cargo de Jordy.');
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