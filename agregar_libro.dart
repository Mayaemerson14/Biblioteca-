import 'dart:io';

// Función para solicitar los datos del libro y guardarlos en la lista
void agregarLibro(List<Map<String, dynamic>> libros) {
  print('\n--- AGREGAR LIBRO ---');

  // Validar Título
  stdout.write('Título del libro: ');
  String titulo = stdin.readLineSync() ?? '';
  while (titulo.trim().isEmpty) {
    print('❌ El título no puede estar vacío.');
    stdout.write('Título del libro: ');
    titulo = stdin.readLineSync() ?? '';
  }

  // Validar Autor
  stdout.write('Autor: ');
  String autor = stdin.readLineSync() ?? '';
  while (autor.trim().isEmpty) {
    print('❌ El autor no puede estar vacío.');
    stdout.write('Autor: ');
    autor = stdin.readLineSync() ?? '';
  }

  // Validar Año
  int? anio;
  while (anio == null) {
    stdout.write('Año de publicación: ');
    String? entradaAnio = stdin.readLineSync();
    anio = int.tryParse(entradaAnio ?? '');
    if (anio == null) {
      print('❌ Por favor, ingrese un año válido (número entero).');
    }
  }

  // Crear el mapa e insertarlo a la lista
  Map<String, dynamic> nuevoLibro = {
    'titulo': titulo,
    'autor': autor,
    'anio': anio,
  };

  libros.add(nuevoLibro);
  print('✅ Libro "$titulo" agregado con éxito.');
}