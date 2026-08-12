import 'dart:io';

// Función para mostrar todos los libros registrados
void listarLibros(List<Map<String, dynamic>> libros) {
  print('\n--- LISTA DE LIBROS ---');

  if (libros.isEmpty) {
    print(' No hay libros registrados en la biblioteca.');
    return;
  }

  for (int i = 0; i < libros.length; i++) {
    print(
      '${i + 1}. Título: "${libros[i]['titulo']}" | Autor: ${libros[i]['autor']} | Año: ${libros[i]['anio']}',
    );
  }
}
