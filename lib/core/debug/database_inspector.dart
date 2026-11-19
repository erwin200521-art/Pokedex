/// Filas por tabla (evidencia de PA-13: el conteo no cambia tras repetir la
/// sincronización).
class TableCount {
  const TableCount(this.table, this.rows);

  final String table;
  final int rows;
}

/// Inspector de base de datos integrado en la aplicación (PA-09, PA-13, PA-16).
///
/// Permite mostrar conteos y metadatos de sincronización y alterar a propósito
/// un dato del catálogo para demostrar su restauración. Es una herramienta de
/// depuración documentada en `docs/demo-checklist.md`.
abstract interface class DatabaseInspector {
  Future<List<TableCount>> countRows();

  /// Una línea de texto por recurso: estado, cursor, última sync y error.
  Future<List<String>> describeSyncMetadata();

  /// Altera el catálogo local (nombre y primer tipo de un Pokémon) y devuelve
  /// una descripción de lo modificado.
  Future<String> tamperCatalog();
}
