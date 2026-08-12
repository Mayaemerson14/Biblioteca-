import 'dart:io';
import 'listar_libros.dart';

// Función para modificar los datos de un libro existente
void actualizarLibro(List<Map<String, dynamic>> libros) {
  print('\n--- ACTUALIZAR LIBRO ---');

  if (libros.isEmpty) {
    print(' No hay libros registrados para actualizar.');
    return;
  }

  // Muestra la lista previa para saber qué número editar
  listarLibros(libros);

  stdout.write('\nIngrese el número del libro que desea actualizar: ');
  String? entradaIndice = stdin.readLineSync();
  int? indice = int.tryParse(entradaIndice ?? '');

  if (indice == null || indice < 1 || indice > libros.length) {
    print('Número de libro inválido.');
    return;
  }

  int pos = indice - 1; // Ajusta a índice base 0

  print('\nDeje el campo en blanco si no desea modificarlo.');

  // Actualizar Título
  stdout.write('Nuevo título (${libros[pos]['titulo']}): ');
  String nuevoTitulo = stdin.readLineSync() ?? '';
  if (nuevoTitulo.trim().isNotEmpty) {
    libros[pos]['titulo'] = nuevoTitulo.trim();
  }

  // Actualizar Autor
  stdout.write('Nuevo autor (${libros[pos]['autor']}): ');
  String nuevoAutor = stdin.readLineSync() ?? '';
  if (nuevoAutor.trim().isNotEmpty) {
    libros[pos]['autor'] = nuevoAutor.trim();
  }

  // Actualizar Año
  stdout.write('Nuevo año (${libros[pos]['anio']}): ');
  String entradaAnio = stdin.readLineSync() ?? '';
  if (entradaAnio.trim().isNotEmpty) {
    int? nuevoAnio = int.tryParse(entradaAnio);
    if (nuevoAnio != null) {
      libros[pos]['anio'] = nuevoAnio;
    } else {
      print(' Año no válido, se conserva el valor anterior.');
    }
  }

  print(' Libro actualizado con éxito.');
}
