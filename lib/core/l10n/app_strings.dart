/// Textos de la interfaz centralizados (español). Al añadir la
/// internacionalización completa (RF-COM-05) se migrarán a archivos ARB.
abstract final class AppStrings {
  static const String appTitle = 'Pokédex';
  static const String retry = 'Reintentar';
  static const String syncNow = 'Sincronizar ahora';
  static const String simulateApiDown = 'Simular API caída';
  static const String imageUnavailable = 'Imagen no disponible';

  // Indicador global de conectividad
  static const String verifying = 'Verificando conexión…';
  static const String verifyingDetail = 'Comprobando el servicio';
  static const String online = 'En línea';
  static const String offline = 'Sin conexión';
  static const String unavailable = 'Servicio no disponible';
  static const String unavailableDetail =
      'Red activa, API sin respuesta · datos locales · reintentando automáticamente';
  static const String syncing = 'Sincronizando…';
  static const String syncingDetail = 'En línea · puedes seguir navegando';
  static const String tapToSync = 'Toca para sincronizar';

  // Catálogo
  static const String downloadingCatalog = 'Descargando el catálogo…';
  static const String downloadingCatalogHint =
      'Puedes seguir navegando mientras se descarga.';
  static const String emptyOfflineTitle = 'Aún no hay Pokémon guardados';
  static const String emptyOfflineHint =
      'Conéctate a Internet una vez para descargar el catálogo. '
      'Después podrás usarlo sin conexión.';
  static const String emptyTitle = 'No hay Pokémon para mostrar';
  static const String emptyHint = 'Intenta sincronizar de nuevo.';
  static const String errorTitle = 'No se pudo cargar el catálogo';

  // Mensajes de error comprensibles (RF-CAT-04)
  static const String errorOffline = 'No hay conexión a Internet.';
  static const String errorTimeout =
      'El servidor tardó demasiado en responder.';
  static const String errorUnavailable =
      'El servicio de PokeAPI no está disponible en este momento.';
  static const String errorRateLimit =
      'Demasiadas solicitudes. Intenta de nuevo en unos instantes.';
  static const String errorInvalidData =
      'Se recibieron datos inválidos del servidor.';
  static const String errorStorage =
      'No se pudo leer o guardar la información en el dispositivo.';
  static const String errorUnknown = 'Ocurrió un error inesperado.';

  static String pokedexNumber(int number) =>
      '#${number.toString().padLeft(4, '0')}';

  static String semanticsPokemon(String name, int number, List<String> types) {
    final typeText = types.isEmpty ? 'sin tipo' : 'tipo ${types.join(' y ')}';
    return '$name, Pokédex número $number, $typeText';
  }

  static String lastSync(String time) => 'Datos locales · última sync $time';
  static String remoteUpdated(String time) =>
      'Datos remotos · actualizado $time';
  static const String neverSynced = 'Datos locales · sin sincronizar aún';

  // Navegación
  static const String tabCatalog = 'Catálogo';
  static const String tabFavorites = 'Favoritos';
  static const String tabTrivia = 'Trivia';
  static const String tabSettings = 'Ajustes';

  // Búsqueda y filtros (RF-CAT-03, RF-FIL)
  static const String searchHint = 'Buscar por nombre o número';
  static const String clearSearch = 'Borrar búsqueda';
  static const String filters = 'Filtros';
  static const String filterType = 'Tipo';
  static const String filterGeneration = 'Generación';
  static const String filterAll = 'Todos';
  static const String sortBy = 'Ordenar por';
  static const String sortNumber = 'Número';
  static const String sortName = 'Nombre';
  static const String sortTotal = 'Total de estadísticas';
  static const String sortWeight = 'Peso';
  static const String ascending = 'Ascendente';
  static const String descending = 'Descendente';
  static const String clearFilters = 'Limpiar filtros';
  static const String apply = 'Aplicar';
  static const String noResultsTitle = 'Sin resultados';
  static const String noResultsHint =
      'Ningún Pokémon coincide con la búsqueda o los filtros.';
  static String generationLabel(int g) => 'Generación $g';
  static String partialCatalog(int n) =>
      'Catálogo parcial: $n Pokémon descargados. Los resultados pueden estar incompletos.';

  // Favoritos (RF-FAV)
  static const String addFavorite = 'Añadir a favoritos';
  static const String removeFavorite = 'Quitar de favoritos';
  static const String noFavoritesTitle = 'Aún no tienes favoritos';
  static const String goToCatalog = 'Ir al catálogo';
  static const String noFavoritesHint =
      'Toca el corazón de un Pokémon para guardarlo aquí.';

  // Detalle (RF-DET)
  static const String detailBasicOnly =
      'Mostrando datos básicos. Conéctate para descargar el detalle completo.';
  static const String detailRefreshing = 'Actualizando detalle…';
  static const String detailRefreshFailed =
      'No se pudo actualizar el detalle; se muestran los datos locales.';
  static const String baseStats = 'Estadísticas base';
  static const String total = 'Total';
  static const String abilities = 'Habilidades';
  static const String hidden = 'Oculta';
  static const String evolutions = 'Evoluciones';
  static const String noEvolution = 'No evoluciona';
  static const String moves = 'Movimientos';
  static const String matchups = 'Debilidades y resistencias';
  static const String weaknesses4 = 'Muy débil (×4)';
  static const String weaknesses2 = 'Débil (×2)';
  static const String resist2 = 'Resiste (×0.5)';
  static const String resist4 = 'Resiste mucho (×0.25)';
  static const String immune = 'Inmune (×0)';
  static const String none = 'Ninguno';
  static const String metadata = 'Datos físicos';
  static const String height = 'Altura';
  static const String weightLabel = 'Peso';
  static const String eggGroups = 'Grupos huevo';
  static const String forms = 'Formas y variantes';
  static const String shiny = 'Shiny';
  static const String normal = 'Normal';
  static const String share = 'Compartir tarjeta';
  static const String versionGroup = 'Juego';
  static const String methodLevelUp = 'Nivel';
  static const String methodMachine = 'MT/MO';
  static const String methodTutor = 'Tutor';
  static const String methodEgg = 'Huevo';
  static const String orderByLevel = 'Por nivel';
  static const String orderByName = 'Por nombre';
  static const String noMoves = 'Sin movimientos para este filtro.';
  static const String needsSyncForDetail =
      'Aún no hay datos de movimientos, habilidades y evoluciones sin conexión.';
  static String levelShort(int level) => 'Nv. $level';
  static String evoLevel(int level) => 'Nivel $level';
  static const String evoItem = 'Objeto';
  static const String evoTrade = 'Intercambio';
  static const String evoFriendship = 'Amistad';
  static const String evoTime = 'Hora del día';
  static const String evoOther = 'Especial';
  static const String sharing = 'Preparando tarjeta…';
  static const String shareFailed = 'No se pudo compartir la tarjeta.';

  // Ajustes
  static const String settings = 'Ajustes';
  static const String theme = 'Tema';
  static const String themeSystem = 'Sistema';
  static const String themeLight = 'Claro';
  static const String themeDark = 'Oscuro';
  static const String language = 'Idioma';
  static const String languageHint = 'Afecta a la trivia (español / inglés).';
  static const String debugTools = 'Herramientas de depuración';
  static const String debugToolsHint =
      'Conteos de la base, simulación de API caída y alteración de datos.';
}
