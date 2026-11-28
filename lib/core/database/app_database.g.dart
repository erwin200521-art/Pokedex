// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $PokemonsTable extends Pokemons
    with TableInfo<$PokemonsTable, PokemonRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PokemonsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nationalDexNumberMeta =
      const VerificationMeta('nationalDexNumber');
  @override
  late final GeneratedColumn<int> nationalDexNumber = GeneratedColumn<int>(
      'national_dex_number', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _heightMeta = const VerificationMeta('height');
  @override
  late final GeneratedColumn<int> height = GeneratedColumn<int>(
      'height', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _weightMeta = const VerificationMeta('weight');
  @override
  late final GeneratedColumn<int> weight = GeneratedColumn<int>(
      'weight', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _spriteUrlMeta =
      const VerificationMeta('spriteUrl');
  @override
  late final GeneratedColumn<String> spriteUrl = GeneratedColumn<String>(
      'sprite_url', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _artworkUrlMeta =
      const VerificationMeta('artworkUrl');
  @override
  late final GeneratedColumn<String> artworkUrl = GeneratedColumn<String>(
      'artwork_url', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _speciesIdMeta =
      const VerificationMeta('speciesId');
  @override
  late final GeneratedColumn<int> speciesId = GeneratedColumn<int>(
      'species_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _isDefaultMeta =
      const VerificationMeta('isDefault');
  @override
  late final GeneratedColumn<bool> isDefault = GeneratedColumn<bool>(
      'is_default', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_default" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _generationMeta =
      const VerificationMeta('generation');
  @override
  late final GeneratedColumn<int> generation = GeneratedColumn<int>(
      'generation', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _baseStatTotalMeta =
      const VerificationMeta('baseStatTotal');
  @override
  late final GeneratedColumn<int> baseStatTotal = GeneratedColumn<int>(
      'base_stat_total', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _eggGroupsMeta =
      const VerificationMeta('eggGroups');
  @override
  late final GeneratedColumn<String> eggGroups = GeneratedColumn<String>(
      'egg_groups', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _detailSyncedAtMeta =
      const VerificationMeta('detailSyncedAt');
  @override
  late final GeneratedColumn<DateTime> detailSyncedAt =
      GeneratedColumn<DateTime>('detail_synced_at', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        nationalDexNumber,
        height,
        weight,
        spriteUrl,
        artworkUrl,
        updatedAt,
        speciesId,
        isDefault,
        generation,
        baseStatTotal,
        eggGroups,
        detailSyncedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pokemons';
  @override
  VerificationContext validateIntegrity(Insertable<PokemonRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('national_dex_number')) {
      context.handle(
          _nationalDexNumberMeta,
          nationalDexNumber.isAcceptableOrUnknown(
              data['national_dex_number']!, _nationalDexNumberMeta));
    } else if (isInserting) {
      context.missing(_nationalDexNumberMeta);
    }
    if (data.containsKey('height')) {
      context.handle(_heightMeta,
          height.isAcceptableOrUnknown(data['height']!, _heightMeta));
    } else if (isInserting) {
      context.missing(_heightMeta);
    }
    if (data.containsKey('weight')) {
      context.handle(_weightMeta,
          weight.isAcceptableOrUnknown(data['weight']!, _weightMeta));
    } else if (isInserting) {
      context.missing(_weightMeta);
    }
    if (data.containsKey('sprite_url')) {
      context.handle(_spriteUrlMeta,
          spriteUrl.isAcceptableOrUnknown(data['sprite_url']!, _spriteUrlMeta));
    } else if (isInserting) {
      context.missing(_spriteUrlMeta);
    }
    if (data.containsKey('artwork_url')) {
      context.handle(
          _artworkUrlMeta,
          artworkUrl.isAcceptableOrUnknown(
              data['artwork_url']!, _artworkUrlMeta));
    } else if (isInserting) {
      context.missing(_artworkUrlMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('species_id')) {
      context.handle(_speciesIdMeta,
          speciesId.isAcceptableOrUnknown(data['species_id']!, _speciesIdMeta));
    }
    if (data.containsKey('is_default')) {
      context.handle(_isDefaultMeta,
          isDefault.isAcceptableOrUnknown(data['is_default']!, _isDefaultMeta));
    }
    if (data.containsKey('generation')) {
      context.handle(
          _generationMeta,
          generation.isAcceptableOrUnknown(
              data['generation']!, _generationMeta));
    }
    if (data.containsKey('base_stat_total')) {
      context.handle(
          _baseStatTotalMeta,
          baseStatTotal.isAcceptableOrUnknown(
              data['base_stat_total']!, _baseStatTotalMeta));
    }
    if (data.containsKey('egg_groups')) {
      context.handle(_eggGroupsMeta,
          eggGroups.isAcceptableOrUnknown(data['egg_groups']!, _eggGroupsMeta));
    }
    if (data.containsKey('detail_synced_at')) {
      context.handle(
          _detailSyncedAtMeta,
          detailSyncedAt.isAcceptableOrUnknown(
              data['detail_synced_at']!, _detailSyncedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PokemonRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PokemonRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      nationalDexNumber: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}national_dex_number'])!,
      height: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}height'])!,
      weight: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}weight'])!,
      spriteUrl: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sprite_url'])!,
      artworkUrl: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}artwork_url'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      speciesId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}species_id'])!,
      isDefault: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_default'])!,
      generation: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}generation'])!,
      baseStatTotal: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}base_stat_total'])!,
      eggGroups: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}egg_groups'])!,
      detailSyncedAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}detail_synced_at']),
    );
  }

  @override
  $PokemonsTable createAlias(String alias) {
    return $PokemonsTable(attachedDatabase, alias);
  }
}

class PokemonRow extends DataClass implements Insertable<PokemonRow> {
  final int id;
  final String name;

  /// Número de Pokédex nacional (= id de especie).
  final int nationalDexNumber;

  /// Altura en decímetros y peso en hectogramos (unidades de PokeAPI).
  final int height;
  final int weight;
  final String spriteUrl;
  final String artworkUrl;
  final DateTime updatedAt;

  /// Id de la especie (las formas alternativas comparten especie).
  final int speciesId;

  /// `true` para la forma por defecto (la que aparece en el catálogo).
  final bool isDefault;

  /// Generación (1–9) de la especie; 0 si aún no se conoce.
  final int generation;

  /// Suma de las estadísticas base: criterio derivado de ordenación (RF-FIL-03).
  final int baseStatTotal;

  /// Grupos de huevo separados por coma (metadatos del detalle).
  final String eggGroups;

  /// Última vez que se descargó el detalle completo; `null` si nunca.
  final DateTime? detailSyncedAt;
  const PokemonRow(
      {required this.id,
      required this.name,
      required this.nationalDexNumber,
      required this.height,
      required this.weight,
      required this.spriteUrl,
      required this.artworkUrl,
      required this.updatedAt,
      required this.speciesId,
      required this.isDefault,
      required this.generation,
      required this.baseStatTotal,
      required this.eggGroups,
      this.detailSyncedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['national_dex_number'] = Variable<int>(nationalDexNumber);
    map['height'] = Variable<int>(height);
    map['weight'] = Variable<int>(weight);
    map['sprite_url'] = Variable<String>(spriteUrl);
    map['artwork_url'] = Variable<String>(artworkUrl);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['species_id'] = Variable<int>(speciesId);
    map['is_default'] = Variable<bool>(isDefault);
    map['generation'] = Variable<int>(generation);
    map['base_stat_total'] = Variable<int>(baseStatTotal);
    map['egg_groups'] = Variable<String>(eggGroups);
    if (!nullToAbsent || detailSyncedAt != null) {
      map['detail_synced_at'] = Variable<DateTime>(detailSyncedAt);
    }
    return map;
  }

  PokemonsCompanion toCompanion(bool nullToAbsent) {
    return PokemonsCompanion(
      id: Value(id),
      name: Value(name),
      nationalDexNumber: Value(nationalDexNumber),
      height: Value(height),
      weight: Value(weight),
      spriteUrl: Value(spriteUrl),
      artworkUrl: Value(artworkUrl),
      updatedAt: Value(updatedAt),
      speciesId: Value(speciesId),
      isDefault: Value(isDefault),
      generation: Value(generation),
      baseStatTotal: Value(baseStatTotal),
      eggGroups: Value(eggGroups),
      detailSyncedAt: detailSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(detailSyncedAt),
    );
  }

  factory PokemonRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PokemonRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      nationalDexNumber: serializer.fromJson<int>(json['nationalDexNumber']),
      height: serializer.fromJson<int>(json['height']),
      weight: serializer.fromJson<int>(json['weight']),
      spriteUrl: serializer.fromJson<String>(json['spriteUrl']),
      artworkUrl: serializer.fromJson<String>(json['artworkUrl']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      speciesId: serializer.fromJson<int>(json['speciesId']),
      isDefault: serializer.fromJson<bool>(json['isDefault']),
      generation: serializer.fromJson<int>(json['generation']),
      baseStatTotal: serializer.fromJson<int>(json['baseStatTotal']),
      eggGroups: serializer.fromJson<String>(json['eggGroups']),
      detailSyncedAt: serializer.fromJson<DateTime?>(json['detailSyncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'nationalDexNumber': serializer.toJson<int>(nationalDexNumber),
      'height': serializer.toJson<int>(height),
      'weight': serializer.toJson<int>(weight),
      'spriteUrl': serializer.toJson<String>(spriteUrl),
      'artworkUrl': serializer.toJson<String>(artworkUrl),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'speciesId': serializer.toJson<int>(speciesId),
      'isDefault': serializer.toJson<bool>(isDefault),
      'generation': serializer.toJson<int>(generation),
      'baseStatTotal': serializer.toJson<int>(baseStatTotal),
      'eggGroups': serializer.toJson<String>(eggGroups),
      'detailSyncedAt': serializer.toJson<DateTime?>(detailSyncedAt),
    };
  }

  PokemonRow copyWith(
          {int? id,
          String? name,
          int? nationalDexNumber,
          int? height,
          int? weight,
          String? spriteUrl,
          String? artworkUrl,
          DateTime? updatedAt,
          int? speciesId,
          bool? isDefault,
          int? generation,
          int? baseStatTotal,
          String? eggGroups,
          Value<DateTime?> detailSyncedAt = const Value.absent()}) =>
      PokemonRow(
        id: id ?? this.id,
        name: name ?? this.name,
        nationalDexNumber: nationalDexNumber ?? this.nationalDexNumber,
        height: height ?? this.height,
        weight: weight ?? this.weight,
        spriteUrl: spriteUrl ?? this.spriteUrl,
        artworkUrl: artworkUrl ?? this.artworkUrl,
        updatedAt: updatedAt ?? this.updatedAt,
        speciesId: speciesId ?? this.speciesId,
        isDefault: isDefault ?? this.isDefault,
        generation: generation ?? this.generation,
        baseStatTotal: baseStatTotal ?? this.baseStatTotal,
        eggGroups: eggGroups ?? this.eggGroups,
        detailSyncedAt:
            detailSyncedAt.present ? detailSyncedAt.value : this.detailSyncedAt,
      );
  PokemonRow copyWithCompanion(PokemonsCompanion data) {
    return PokemonRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      nationalDexNumber: data.nationalDexNumber.present
          ? data.nationalDexNumber.value
          : this.nationalDexNumber,
      height: data.height.present ? data.height.value : this.height,
      weight: data.weight.present ? data.weight.value : this.weight,
      spriteUrl: data.spriteUrl.present ? data.spriteUrl.value : this.spriteUrl,
      artworkUrl:
          data.artworkUrl.present ? data.artworkUrl.value : this.artworkUrl,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      speciesId: data.speciesId.present ? data.speciesId.value : this.speciesId,
      isDefault: data.isDefault.present ? data.isDefault.value : this.isDefault,
      generation:
          data.generation.present ? data.generation.value : this.generation,
      baseStatTotal: data.baseStatTotal.present
          ? data.baseStatTotal.value
          : this.baseStatTotal,
      eggGroups: data.eggGroups.present ? data.eggGroups.value : this.eggGroups,
      detailSyncedAt: data.detailSyncedAt.present
          ? data.detailSyncedAt.value
          : this.detailSyncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PokemonRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('nationalDexNumber: $nationalDexNumber, ')
          ..write('height: $height, ')
          ..write('weight: $weight, ')
          ..write('spriteUrl: $spriteUrl, ')
          ..write('artworkUrl: $artworkUrl, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('speciesId: $speciesId, ')
          ..write('isDefault: $isDefault, ')
          ..write('generation: $generation, ')
          ..write('baseStatTotal: $baseStatTotal, ')
          ..write('eggGroups: $eggGroups, ')
          ..write('detailSyncedAt: $detailSyncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      name,
      nationalDexNumber,
      height,
      weight,
      spriteUrl,
      artworkUrl,
      updatedAt,
      speciesId,
      isDefault,
      generation,
      baseStatTotal,
      eggGroups,
      detailSyncedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PokemonRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.nationalDexNumber == this.nationalDexNumber &&
          other.height == this.height &&
          other.weight == this.weight &&
          other.spriteUrl == this.spriteUrl &&
          other.artworkUrl == this.artworkUrl &&
          other.updatedAt == this.updatedAt &&
          other.speciesId == this.speciesId &&
          other.isDefault == this.isDefault &&
          other.generation == this.generation &&
          other.baseStatTotal == this.baseStatTotal &&
          other.eggGroups == this.eggGroups &&
          other.detailSyncedAt == this.detailSyncedAt);
}

class PokemonsCompanion extends UpdateCompanion<PokemonRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> nationalDexNumber;
  final Value<int> height;
  final Value<int> weight;
  final Value<String> spriteUrl;
  final Value<String> artworkUrl;
  final Value<DateTime> updatedAt;
  final Value<int> speciesId;
  final Value<bool> isDefault;
  final Value<int> generation;
  final Value<int> baseStatTotal;
  final Value<String> eggGroups;
  final Value<DateTime?> detailSyncedAt;
  const PokemonsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.nationalDexNumber = const Value.absent(),
    this.height = const Value.absent(),
    this.weight = const Value.absent(),
    this.spriteUrl = const Value.absent(),
    this.artworkUrl = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.speciesId = const Value.absent(),
    this.isDefault = const Value.absent(),
    this.generation = const Value.absent(),
    this.baseStatTotal = const Value.absent(),
    this.eggGroups = const Value.absent(),
    this.detailSyncedAt = const Value.absent(),
  });
  PokemonsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int nationalDexNumber,
    required int height,
    required int weight,
    required String spriteUrl,
    required String artworkUrl,
    required DateTime updatedAt,
    this.speciesId = const Value.absent(),
    this.isDefault = const Value.absent(),
    this.generation = const Value.absent(),
    this.baseStatTotal = const Value.absent(),
    this.eggGroups = const Value.absent(),
    this.detailSyncedAt = const Value.absent(),
  })  : name = Value(name),
        nationalDexNumber = Value(nationalDexNumber),
        height = Value(height),
        weight = Value(weight),
        spriteUrl = Value(spriteUrl),
        artworkUrl = Value(artworkUrl),
        updatedAt = Value(updatedAt);
  static Insertable<PokemonRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? nationalDexNumber,
    Expression<int>? height,
    Expression<int>? weight,
    Expression<String>? spriteUrl,
    Expression<String>? artworkUrl,
    Expression<DateTime>? updatedAt,
    Expression<int>? speciesId,
    Expression<bool>? isDefault,
    Expression<int>? generation,
    Expression<int>? baseStatTotal,
    Expression<String>? eggGroups,
    Expression<DateTime>? detailSyncedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (nationalDexNumber != null) 'national_dex_number': nationalDexNumber,
      if (height != null) 'height': height,
      if (weight != null) 'weight': weight,
      if (spriteUrl != null) 'sprite_url': spriteUrl,
      if (artworkUrl != null) 'artwork_url': artworkUrl,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (speciesId != null) 'species_id': speciesId,
      if (isDefault != null) 'is_default': isDefault,
      if (generation != null) 'generation': generation,
      if (baseStatTotal != null) 'base_stat_total': baseStatTotal,
      if (eggGroups != null) 'egg_groups': eggGroups,
      if (detailSyncedAt != null) 'detail_synced_at': detailSyncedAt,
    });
  }

  PokemonsCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<int>? nationalDexNumber,
      Value<int>? height,
      Value<int>? weight,
      Value<String>? spriteUrl,
      Value<String>? artworkUrl,
      Value<DateTime>? updatedAt,
      Value<int>? speciesId,
      Value<bool>? isDefault,
      Value<int>? generation,
      Value<int>? baseStatTotal,
      Value<String>? eggGroups,
      Value<DateTime?>? detailSyncedAt}) {
    return PokemonsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      nationalDexNumber: nationalDexNumber ?? this.nationalDexNumber,
      height: height ?? this.height,
      weight: weight ?? this.weight,
      spriteUrl: spriteUrl ?? this.spriteUrl,
      artworkUrl: artworkUrl ?? this.artworkUrl,
      updatedAt: updatedAt ?? this.updatedAt,
      speciesId: speciesId ?? this.speciesId,
      isDefault: isDefault ?? this.isDefault,
      generation: generation ?? this.generation,
      baseStatTotal: baseStatTotal ?? this.baseStatTotal,
      eggGroups: eggGroups ?? this.eggGroups,
      detailSyncedAt: detailSyncedAt ?? this.detailSyncedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (nationalDexNumber.present) {
      map['national_dex_number'] = Variable<int>(nationalDexNumber.value);
    }
    if (height.present) {
      map['height'] = Variable<int>(height.value);
    }
    if (weight.present) {
      map['weight'] = Variable<int>(weight.value);
    }
    if (spriteUrl.present) {
      map['sprite_url'] = Variable<String>(spriteUrl.value);
    }
    if (artworkUrl.present) {
      map['artwork_url'] = Variable<String>(artworkUrl.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (speciesId.present) {
      map['species_id'] = Variable<int>(speciesId.value);
    }
    if (isDefault.present) {
      map['is_default'] = Variable<bool>(isDefault.value);
    }
    if (generation.present) {
      map['generation'] = Variable<int>(generation.value);
    }
    if (baseStatTotal.present) {
      map['base_stat_total'] = Variable<int>(baseStatTotal.value);
    }
    if (eggGroups.present) {
      map['egg_groups'] = Variable<String>(eggGroups.value);
    }
    if (detailSyncedAt.present) {
      map['detail_synced_at'] = Variable<DateTime>(detailSyncedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PokemonsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('nationalDexNumber: $nationalDexNumber, ')
          ..write('height: $height, ')
          ..write('weight: $weight, ')
          ..write('spriteUrl: $spriteUrl, ')
          ..write('artworkUrl: $artworkUrl, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('speciesId: $speciesId, ')
          ..write('isDefault: $isDefault, ')
          ..write('generation: $generation, ')
          ..write('baseStatTotal: $baseStatTotal, ')
          ..write('eggGroups: $eggGroups, ')
          ..write('detailSyncedAt: $detailSyncedAt')
          ..write(')'))
        .toString();
  }
}

class $ElementTypesTable extends ElementTypes
    with TableInfo<$ElementTypesTable, ElementTypeRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ElementTypesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, name];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'element_types';
  @override
  VerificationContext validateIntegrity(Insertable<ElementTypeRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ElementTypeRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ElementTypeRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
    );
  }

  @override
  $ElementTypesTable createAlias(String alias) {
    return $ElementTypesTable(attachedDatabase, alias);
  }
}

class ElementTypeRow extends DataClass implements Insertable<ElementTypeRow> {
  final int id;
  final String name;
  const ElementTypeRow({required this.id, required this.name});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    return map;
  }

  ElementTypesCompanion toCompanion(bool nullToAbsent) {
    return ElementTypesCompanion(
      id: Value(id),
      name: Value(name),
    );
  }

  factory ElementTypeRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ElementTypeRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
    };
  }

  ElementTypeRow copyWith({int? id, String? name}) => ElementTypeRow(
        id: id ?? this.id,
        name: name ?? this.name,
      );
  ElementTypeRow copyWithCompanion(ElementTypesCompanion data) {
    return ElementTypeRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ElementTypeRow(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ElementTypeRow &&
          other.id == this.id &&
          other.name == this.name);
}

class ElementTypesCompanion extends UpdateCompanion<ElementTypeRow> {
  final Value<int> id;
  final Value<String> name;
  const ElementTypesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
  });
  ElementTypesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
  }) : name = Value(name);
  static Insertable<ElementTypeRow> custom({
    Expression<int>? id,
    Expression<String>? name,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
    });
  }

  ElementTypesCompanion copyWith({Value<int>? id, Value<String>? name}) {
    return ElementTypesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ElementTypesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }
}

class $PokemonTypeLinksTable extends PokemonTypeLinks
    with TableInfo<$PokemonTypeLinksTable, PokemonTypeLinkRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PokemonTypeLinksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _pokemonIdMeta =
      const VerificationMeta('pokemonId');
  @override
  late final GeneratedColumn<int> pokemonId = GeneratedColumn<int>(
      'pokemon_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _typeIdMeta = const VerificationMeta('typeId');
  @override
  late final GeneratedColumn<int> typeId = GeneratedColumn<int>(
      'type_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _slotMeta = const VerificationMeta('slot');
  @override
  late final GeneratedColumn<int> slot = GeneratedColumn<int>(
      'slot', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [pokemonId, typeId, slot];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pokemon_type_links';
  @override
  VerificationContext validateIntegrity(Insertable<PokemonTypeLinkRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('pokemon_id')) {
      context.handle(_pokemonIdMeta,
          pokemonId.isAcceptableOrUnknown(data['pokemon_id']!, _pokemonIdMeta));
    } else if (isInserting) {
      context.missing(_pokemonIdMeta);
    }
    if (data.containsKey('type_id')) {
      context.handle(_typeIdMeta,
          typeId.isAcceptableOrUnknown(data['type_id']!, _typeIdMeta));
    } else if (isInserting) {
      context.missing(_typeIdMeta);
    }
    if (data.containsKey('slot')) {
      context.handle(
          _slotMeta, slot.isAcceptableOrUnknown(data['slot']!, _slotMeta));
    } else if (isInserting) {
      context.missing(_slotMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {pokemonId, slot};
  @override
  PokemonTypeLinkRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PokemonTypeLinkRow(
      pokemonId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}pokemon_id'])!,
      typeId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}type_id'])!,
      slot: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}slot'])!,
    );
  }

  @override
  $PokemonTypeLinksTable createAlias(String alias) {
    return $PokemonTypeLinksTable(attachedDatabase, alias);
  }
}

class PokemonTypeLinkRow extends DataClass
    implements Insertable<PokemonTypeLinkRow> {
  final int pokemonId;
  final int typeId;
  final int slot;
  const PokemonTypeLinkRow(
      {required this.pokemonId, required this.typeId, required this.slot});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['pokemon_id'] = Variable<int>(pokemonId);
    map['type_id'] = Variable<int>(typeId);
    map['slot'] = Variable<int>(slot);
    return map;
  }

  PokemonTypeLinksCompanion toCompanion(bool nullToAbsent) {
    return PokemonTypeLinksCompanion(
      pokemonId: Value(pokemonId),
      typeId: Value(typeId),
      slot: Value(slot),
    );
  }

  factory PokemonTypeLinkRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PokemonTypeLinkRow(
      pokemonId: serializer.fromJson<int>(json['pokemonId']),
      typeId: serializer.fromJson<int>(json['typeId']),
      slot: serializer.fromJson<int>(json['slot']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'pokemonId': serializer.toJson<int>(pokemonId),
      'typeId': serializer.toJson<int>(typeId),
      'slot': serializer.toJson<int>(slot),
    };
  }

  PokemonTypeLinkRow copyWith({int? pokemonId, int? typeId, int? slot}) =>
      PokemonTypeLinkRow(
        pokemonId: pokemonId ?? this.pokemonId,
        typeId: typeId ?? this.typeId,
        slot: slot ?? this.slot,
      );
  PokemonTypeLinkRow copyWithCompanion(PokemonTypeLinksCompanion data) {
    return PokemonTypeLinkRow(
      pokemonId: data.pokemonId.present ? data.pokemonId.value : this.pokemonId,
      typeId: data.typeId.present ? data.typeId.value : this.typeId,
      slot: data.slot.present ? data.slot.value : this.slot,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PokemonTypeLinkRow(')
          ..write('pokemonId: $pokemonId, ')
          ..write('typeId: $typeId, ')
          ..write('slot: $slot')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(pokemonId, typeId, slot);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PokemonTypeLinkRow &&
          other.pokemonId == this.pokemonId &&
          other.typeId == this.typeId &&
          other.slot == this.slot);
}

class PokemonTypeLinksCompanion extends UpdateCompanion<PokemonTypeLinkRow> {
  final Value<int> pokemonId;
  final Value<int> typeId;
  final Value<int> slot;
  final Value<int> rowid;
  const PokemonTypeLinksCompanion({
    this.pokemonId = const Value.absent(),
    this.typeId = const Value.absent(),
    this.slot = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PokemonTypeLinksCompanion.insert({
    required int pokemonId,
    required int typeId,
    required int slot,
    this.rowid = const Value.absent(),
  })  : pokemonId = Value(pokemonId),
        typeId = Value(typeId),
        slot = Value(slot);
  static Insertable<PokemonTypeLinkRow> custom({
    Expression<int>? pokemonId,
    Expression<int>? typeId,
    Expression<int>? slot,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (pokemonId != null) 'pokemon_id': pokemonId,
      if (typeId != null) 'type_id': typeId,
      if (slot != null) 'slot': slot,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PokemonTypeLinksCompanion copyWith(
      {Value<int>? pokemonId,
      Value<int>? typeId,
      Value<int>? slot,
      Value<int>? rowid}) {
    return PokemonTypeLinksCompanion(
      pokemonId: pokemonId ?? this.pokemonId,
      typeId: typeId ?? this.typeId,
      slot: slot ?? this.slot,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (pokemonId.present) {
      map['pokemon_id'] = Variable<int>(pokemonId.value);
    }
    if (typeId.present) {
      map['type_id'] = Variable<int>(typeId.value);
    }
    if (slot.present) {
      map['slot'] = Variable<int>(slot.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PokemonTypeLinksCompanion(')
          ..write('pokemonId: $pokemonId, ')
          ..write('typeId: $typeId, ')
          ..write('slot: $slot, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PokemonStatsTable extends PokemonStats
    with TableInfo<$PokemonStatsTable, PokemonStatRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PokemonStatsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _pokemonIdMeta =
      const VerificationMeta('pokemonId');
  @override
  late final GeneratedColumn<int> pokemonId = GeneratedColumn<int>(
      'pokemon_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _statNameMeta =
      const VerificationMeta('statName');
  @override
  late final GeneratedColumn<String> statName = GeneratedColumn<String>(
      'stat_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _baseStatMeta =
      const VerificationMeta('baseStat');
  @override
  late final GeneratedColumn<int> baseStat = GeneratedColumn<int>(
      'base_stat', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [pokemonId, statName, baseStat];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pokemon_stats';
  @override
  VerificationContext validateIntegrity(Insertable<PokemonStatRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('pokemon_id')) {
      context.handle(_pokemonIdMeta,
          pokemonId.isAcceptableOrUnknown(data['pokemon_id']!, _pokemonIdMeta));
    } else if (isInserting) {
      context.missing(_pokemonIdMeta);
    }
    if (data.containsKey('stat_name')) {
      context.handle(_statNameMeta,
          statName.isAcceptableOrUnknown(data['stat_name']!, _statNameMeta));
    } else if (isInserting) {
      context.missing(_statNameMeta);
    }
    if (data.containsKey('base_stat')) {
      context.handle(_baseStatMeta,
          baseStat.isAcceptableOrUnknown(data['base_stat']!, _baseStatMeta));
    } else if (isInserting) {
      context.missing(_baseStatMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {pokemonId, statName};
  @override
  PokemonStatRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PokemonStatRow(
      pokemonId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}pokemon_id'])!,
      statName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}stat_name'])!,
      baseStat: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}base_stat'])!,
    );
  }

  @override
  $PokemonStatsTable createAlias(String alias) {
    return $PokemonStatsTable(attachedDatabase, alias);
  }
}

class PokemonStatRow extends DataClass implements Insertable<PokemonStatRow> {
  final int pokemonId;
  final String statName;
  final int baseStat;
  const PokemonStatRow(
      {required this.pokemonId,
      required this.statName,
      required this.baseStat});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['pokemon_id'] = Variable<int>(pokemonId);
    map['stat_name'] = Variable<String>(statName);
    map['base_stat'] = Variable<int>(baseStat);
    return map;
  }

  PokemonStatsCompanion toCompanion(bool nullToAbsent) {
    return PokemonStatsCompanion(
      pokemonId: Value(pokemonId),
      statName: Value(statName),
      baseStat: Value(baseStat),
    );
  }

  factory PokemonStatRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PokemonStatRow(
      pokemonId: serializer.fromJson<int>(json['pokemonId']),
      statName: serializer.fromJson<String>(json['statName']),
      baseStat: serializer.fromJson<int>(json['baseStat']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'pokemonId': serializer.toJson<int>(pokemonId),
      'statName': serializer.toJson<String>(statName),
      'baseStat': serializer.toJson<int>(baseStat),
    };
  }

  PokemonStatRow copyWith({int? pokemonId, String? statName, int? baseStat}) =>
      PokemonStatRow(
        pokemonId: pokemonId ?? this.pokemonId,
        statName: statName ?? this.statName,
        baseStat: baseStat ?? this.baseStat,
      );
  PokemonStatRow copyWithCompanion(PokemonStatsCompanion data) {
    return PokemonStatRow(
      pokemonId: data.pokemonId.present ? data.pokemonId.value : this.pokemonId,
      statName: data.statName.present ? data.statName.value : this.statName,
      baseStat: data.baseStat.present ? data.baseStat.value : this.baseStat,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PokemonStatRow(')
          ..write('pokemonId: $pokemonId, ')
          ..write('statName: $statName, ')
          ..write('baseStat: $baseStat')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(pokemonId, statName, baseStat);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PokemonStatRow &&
          other.pokemonId == this.pokemonId &&
          other.statName == this.statName &&
          other.baseStat == this.baseStat);
}

class PokemonStatsCompanion extends UpdateCompanion<PokemonStatRow> {
  final Value<int> pokemonId;
  final Value<String> statName;
  final Value<int> baseStat;
  final Value<int> rowid;
  const PokemonStatsCompanion({
    this.pokemonId = const Value.absent(),
    this.statName = const Value.absent(),
    this.baseStat = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PokemonStatsCompanion.insert({
    required int pokemonId,
    required String statName,
    required int baseStat,
    this.rowid = const Value.absent(),
  })  : pokemonId = Value(pokemonId),
        statName = Value(statName),
        baseStat = Value(baseStat);
  static Insertable<PokemonStatRow> custom({
    Expression<int>? pokemonId,
    Expression<String>? statName,
    Expression<int>? baseStat,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (pokemonId != null) 'pokemon_id': pokemonId,
      if (statName != null) 'stat_name': statName,
      if (baseStat != null) 'base_stat': baseStat,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PokemonStatsCompanion copyWith(
      {Value<int>? pokemonId,
      Value<String>? statName,
      Value<int>? baseStat,
      Value<int>? rowid}) {
    return PokemonStatsCompanion(
      pokemonId: pokemonId ?? this.pokemonId,
      statName: statName ?? this.statName,
      baseStat: baseStat ?? this.baseStat,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (pokemonId.present) {
      map['pokemon_id'] = Variable<int>(pokemonId.value);
    }
    if (statName.present) {
      map['stat_name'] = Variable<String>(statName.value);
    }
    if (baseStat.present) {
      map['base_stat'] = Variable<int>(baseStat.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PokemonStatsCompanion(')
          ..write('pokemonId: $pokemonId, ')
          ..write('statName: $statName, ')
          ..write('baseStat: $baseStat, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AbilitiesTable extends Abilities
    with TableInfo<$AbilitiesTable, AbilityRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AbilitiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _effectSummaryMeta =
      const VerificationMeta('effectSummary');
  @override
  late final GeneratedColumn<String> effectSummary = GeneratedColumn<String>(
      'effect_summary', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  @override
  List<GeneratedColumn> get $columns => [id, name, effectSummary];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'abilities';
  @override
  VerificationContext validateIntegrity(Insertable<AbilityRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('effect_summary')) {
      context.handle(
          _effectSummaryMeta,
          effectSummary.isAcceptableOrUnknown(
              data['effect_summary']!, _effectSummaryMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AbilityRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AbilityRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      effectSummary: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}effect_summary'])!,
    );
  }

  @override
  $AbilitiesTable createAlias(String alias) {
    return $AbilitiesTable(attachedDatabase, alias);
  }
}

class AbilityRow extends DataClass implements Insertable<AbilityRow> {
  final int id;
  final String name;
  final String effectSummary;
  const AbilityRow(
      {required this.id, required this.name, required this.effectSummary});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['effect_summary'] = Variable<String>(effectSummary);
    return map;
  }

  AbilitiesCompanion toCompanion(bool nullToAbsent) {
    return AbilitiesCompanion(
      id: Value(id),
      name: Value(name),
      effectSummary: Value(effectSummary),
    );
  }

  factory AbilityRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AbilityRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      effectSummary: serializer.fromJson<String>(json['effectSummary']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'effectSummary': serializer.toJson<String>(effectSummary),
    };
  }

  AbilityRow copyWith({int? id, String? name, String? effectSummary}) =>
      AbilityRow(
        id: id ?? this.id,
        name: name ?? this.name,
        effectSummary: effectSummary ?? this.effectSummary,
      );
  AbilityRow copyWithCompanion(AbilitiesCompanion data) {
    return AbilityRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      effectSummary: data.effectSummary.present
          ? data.effectSummary.value
          : this.effectSummary,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AbilityRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('effectSummary: $effectSummary')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, effectSummary);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AbilityRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.effectSummary == this.effectSummary);
}

class AbilitiesCompanion extends UpdateCompanion<AbilityRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> effectSummary;
  const AbilitiesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.effectSummary = const Value.absent(),
  });
  AbilitiesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.effectSummary = const Value.absent(),
  }) : name = Value(name);
  static Insertable<AbilityRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? effectSummary,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (effectSummary != null) 'effect_summary': effectSummary,
    });
  }

  AbilitiesCompanion copyWith(
      {Value<int>? id, Value<String>? name, Value<String>? effectSummary}) {
    return AbilitiesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      effectSummary: effectSummary ?? this.effectSummary,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (effectSummary.present) {
      map['effect_summary'] = Variable<String>(effectSummary.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AbilitiesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('effectSummary: $effectSummary')
          ..write(')'))
        .toString();
  }
}

class $PokemonAbilitiesTable extends PokemonAbilities
    with TableInfo<$PokemonAbilitiesTable, PokemonAbilityRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PokemonAbilitiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _pokemonIdMeta =
      const VerificationMeta('pokemonId');
  @override
  late final GeneratedColumn<int> pokemonId = GeneratedColumn<int>(
      'pokemon_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _slotMeta = const VerificationMeta('slot');
  @override
  late final GeneratedColumn<int> slot = GeneratedColumn<int>(
      'slot', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _abilityIdMeta =
      const VerificationMeta('abilityId');
  @override
  late final GeneratedColumn<int> abilityId = GeneratedColumn<int>(
      'ability_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _isHiddenMeta =
      const VerificationMeta('isHidden');
  @override
  late final GeneratedColumn<bool> isHidden = GeneratedColumn<bool>(
      'is_hidden', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_hidden" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [pokemonId, slot, abilityId, isHidden];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pokemon_abilities';
  @override
  VerificationContext validateIntegrity(Insertable<PokemonAbilityRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('pokemon_id')) {
      context.handle(_pokemonIdMeta,
          pokemonId.isAcceptableOrUnknown(data['pokemon_id']!, _pokemonIdMeta));
    } else if (isInserting) {
      context.missing(_pokemonIdMeta);
    }
    if (data.containsKey('slot')) {
      context.handle(
          _slotMeta, slot.isAcceptableOrUnknown(data['slot']!, _slotMeta));
    } else if (isInserting) {
      context.missing(_slotMeta);
    }
    if (data.containsKey('ability_id')) {
      context.handle(_abilityIdMeta,
          abilityId.isAcceptableOrUnknown(data['ability_id']!, _abilityIdMeta));
    } else if (isInserting) {
      context.missing(_abilityIdMeta);
    }
    if (data.containsKey('is_hidden')) {
      context.handle(_isHiddenMeta,
          isHidden.isAcceptableOrUnknown(data['is_hidden']!, _isHiddenMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {pokemonId, slot};
  @override
  PokemonAbilityRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PokemonAbilityRow(
      pokemonId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}pokemon_id'])!,
      slot: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}slot'])!,
      abilityId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}ability_id'])!,
      isHidden: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_hidden'])!,
    );
  }

  @override
  $PokemonAbilitiesTable createAlias(String alias) {
    return $PokemonAbilitiesTable(attachedDatabase, alias);
  }
}

class PokemonAbilityRow extends DataClass
    implements Insertable<PokemonAbilityRow> {
  final int pokemonId;
  final int slot;
  final int abilityId;
  final bool isHidden;
  const PokemonAbilityRow(
      {required this.pokemonId,
      required this.slot,
      required this.abilityId,
      required this.isHidden});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['pokemon_id'] = Variable<int>(pokemonId);
    map['slot'] = Variable<int>(slot);
    map['ability_id'] = Variable<int>(abilityId);
    map['is_hidden'] = Variable<bool>(isHidden);
    return map;
  }

  PokemonAbilitiesCompanion toCompanion(bool nullToAbsent) {
    return PokemonAbilitiesCompanion(
      pokemonId: Value(pokemonId),
      slot: Value(slot),
      abilityId: Value(abilityId),
      isHidden: Value(isHidden),
    );
  }

  factory PokemonAbilityRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PokemonAbilityRow(
      pokemonId: serializer.fromJson<int>(json['pokemonId']),
      slot: serializer.fromJson<int>(json['slot']),
      abilityId: serializer.fromJson<int>(json['abilityId']),
      isHidden: serializer.fromJson<bool>(json['isHidden']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'pokemonId': serializer.toJson<int>(pokemonId),
      'slot': serializer.toJson<int>(slot),
      'abilityId': serializer.toJson<int>(abilityId),
      'isHidden': serializer.toJson<bool>(isHidden),
    };
  }

  PokemonAbilityRow copyWith(
          {int? pokemonId, int? slot, int? abilityId, bool? isHidden}) =>
      PokemonAbilityRow(
        pokemonId: pokemonId ?? this.pokemonId,
        slot: slot ?? this.slot,
        abilityId: abilityId ?? this.abilityId,
        isHidden: isHidden ?? this.isHidden,
      );
  PokemonAbilityRow copyWithCompanion(PokemonAbilitiesCompanion data) {
    return PokemonAbilityRow(
      pokemonId: data.pokemonId.present ? data.pokemonId.value : this.pokemonId,
      slot: data.slot.present ? data.slot.value : this.slot,
      abilityId: data.abilityId.present ? data.abilityId.value : this.abilityId,
      isHidden: data.isHidden.present ? data.isHidden.value : this.isHidden,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PokemonAbilityRow(')
          ..write('pokemonId: $pokemonId, ')
          ..write('slot: $slot, ')
          ..write('abilityId: $abilityId, ')
          ..write('isHidden: $isHidden')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(pokemonId, slot, abilityId, isHidden);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PokemonAbilityRow &&
          other.pokemonId == this.pokemonId &&
          other.slot == this.slot &&
          other.abilityId == this.abilityId &&
          other.isHidden == this.isHidden);
}

class PokemonAbilitiesCompanion extends UpdateCompanion<PokemonAbilityRow> {
  final Value<int> pokemonId;
  final Value<int> slot;
  final Value<int> abilityId;
  final Value<bool> isHidden;
  final Value<int> rowid;
  const PokemonAbilitiesCompanion({
    this.pokemonId = const Value.absent(),
    this.slot = const Value.absent(),
    this.abilityId = const Value.absent(),
    this.isHidden = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PokemonAbilitiesCompanion.insert({
    required int pokemonId,
    required int slot,
    required int abilityId,
    this.isHidden = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : pokemonId = Value(pokemonId),
        slot = Value(slot),
        abilityId = Value(abilityId);
  static Insertable<PokemonAbilityRow> custom({
    Expression<int>? pokemonId,
    Expression<int>? slot,
    Expression<int>? abilityId,
    Expression<bool>? isHidden,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (pokemonId != null) 'pokemon_id': pokemonId,
      if (slot != null) 'slot': slot,
      if (abilityId != null) 'ability_id': abilityId,
      if (isHidden != null) 'is_hidden': isHidden,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PokemonAbilitiesCompanion copyWith(
      {Value<int>? pokemonId,
      Value<int>? slot,
      Value<int>? abilityId,
      Value<bool>? isHidden,
      Value<int>? rowid}) {
    return PokemonAbilitiesCompanion(
      pokemonId: pokemonId ?? this.pokemonId,
      slot: slot ?? this.slot,
      abilityId: abilityId ?? this.abilityId,
      isHidden: isHidden ?? this.isHidden,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (pokemonId.present) {
      map['pokemon_id'] = Variable<int>(pokemonId.value);
    }
    if (slot.present) {
      map['slot'] = Variable<int>(slot.value);
    }
    if (abilityId.present) {
      map['ability_id'] = Variable<int>(abilityId.value);
    }
    if (isHidden.present) {
      map['is_hidden'] = Variable<bool>(isHidden.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PokemonAbilitiesCompanion(')
          ..write('pokemonId: $pokemonId, ')
          ..write('slot: $slot, ')
          ..write('abilityId: $abilityId, ')
          ..write('isHidden: $isHidden, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MovesTable extends Moves with TableInfo<$MovesTable, MoveRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MovesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, name];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'moves';
  @override
  VerificationContext validateIntegrity(Insertable<MoveRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MoveRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MoveRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
    );
  }

  @override
  $MovesTable createAlias(String alias) {
    return $MovesTable(attachedDatabase, alias);
  }
}

class MoveRow extends DataClass implements Insertable<MoveRow> {
  final int id;
  final String name;
  const MoveRow({required this.id, required this.name});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    return map;
  }

  MovesCompanion toCompanion(bool nullToAbsent) {
    return MovesCompanion(
      id: Value(id),
      name: Value(name),
    );
  }

  factory MoveRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MoveRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
    };
  }

  MoveRow copyWith({int? id, String? name}) => MoveRow(
        id: id ?? this.id,
        name: name ?? this.name,
      );
  MoveRow copyWithCompanion(MovesCompanion data) {
    return MoveRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MoveRow(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MoveRow && other.id == this.id && other.name == this.name);
}

class MovesCompanion extends UpdateCompanion<MoveRow> {
  final Value<int> id;
  final Value<String> name;
  const MovesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
  });
  MovesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
  }) : name = Value(name);
  static Insertable<MoveRow> custom({
    Expression<int>? id,
    Expression<String>? name,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
    });
  }

  MovesCompanion copyWith({Value<int>? id, Value<String>? name}) {
    return MovesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MovesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }
}

class $PokemonMovesTable extends PokemonMoves
    with TableInfo<$PokemonMovesTable, PokemonMoveRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PokemonMovesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _pokemonIdMeta =
      const VerificationMeta('pokemonId');
  @override
  late final GeneratedColumn<int> pokemonId = GeneratedColumn<int>(
      'pokemon_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _moveIdMeta = const VerificationMeta('moveId');
  @override
  late final GeneratedColumn<int> moveId = GeneratedColumn<int>(
      'move_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _versionGroupMeta =
      const VerificationMeta('versionGroup');
  @override
  late final GeneratedColumn<String> versionGroup = GeneratedColumn<String>(
      'version_group', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _learnMethodMeta =
      const VerificationMeta('learnMethod');
  @override
  late final GeneratedColumn<String> learnMethod = GeneratedColumn<String>(
      'learn_method', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _levelLearnedMeta =
      const VerificationMeta('levelLearned');
  @override
  late final GeneratedColumn<int> levelLearned = GeneratedColumn<int>(
      'level_learned', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns =>
      [pokemonId, moveId, versionGroup, learnMethod, levelLearned];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pokemon_moves';
  @override
  VerificationContext validateIntegrity(Insertable<PokemonMoveRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('pokemon_id')) {
      context.handle(_pokemonIdMeta,
          pokemonId.isAcceptableOrUnknown(data['pokemon_id']!, _pokemonIdMeta));
    } else if (isInserting) {
      context.missing(_pokemonIdMeta);
    }
    if (data.containsKey('move_id')) {
      context.handle(_moveIdMeta,
          moveId.isAcceptableOrUnknown(data['move_id']!, _moveIdMeta));
    } else if (isInserting) {
      context.missing(_moveIdMeta);
    }
    if (data.containsKey('version_group')) {
      context.handle(
          _versionGroupMeta,
          versionGroup.isAcceptableOrUnknown(
              data['version_group']!, _versionGroupMeta));
    } else if (isInserting) {
      context.missing(_versionGroupMeta);
    }
    if (data.containsKey('learn_method')) {
      context.handle(
          _learnMethodMeta,
          learnMethod.isAcceptableOrUnknown(
              data['learn_method']!, _learnMethodMeta));
    } else if (isInserting) {
      context.missing(_learnMethodMeta);
    }
    if (data.containsKey('level_learned')) {
      context.handle(
          _levelLearnedMeta,
          levelLearned.isAcceptableOrUnknown(
              data['level_learned']!, _levelLearnedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey =>
      {pokemonId, moveId, versionGroup, learnMethod, levelLearned};
  @override
  PokemonMoveRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PokemonMoveRow(
      pokemonId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}pokemon_id'])!,
      moveId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}move_id'])!,
      versionGroup: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}version_group'])!,
      learnMethod: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}learn_method'])!,
      levelLearned: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}level_learned'])!,
    );
  }

  @override
  $PokemonMovesTable createAlias(String alias) {
    return $PokemonMovesTable(attachedDatabase, alias);
  }
}

class PokemonMoveRow extends DataClass implements Insertable<PokemonMoveRow> {
  final int pokemonId;
  final int moveId;
  final String versionGroup;
  final String learnMethod;
  final int levelLearned;
  const PokemonMoveRow(
      {required this.pokemonId,
      required this.moveId,
      required this.versionGroup,
      required this.learnMethod,
      required this.levelLearned});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['pokemon_id'] = Variable<int>(pokemonId);
    map['move_id'] = Variable<int>(moveId);
    map['version_group'] = Variable<String>(versionGroup);
    map['learn_method'] = Variable<String>(learnMethod);
    map['level_learned'] = Variable<int>(levelLearned);
    return map;
  }

  PokemonMovesCompanion toCompanion(bool nullToAbsent) {
    return PokemonMovesCompanion(
      pokemonId: Value(pokemonId),
      moveId: Value(moveId),
      versionGroup: Value(versionGroup),
      learnMethod: Value(learnMethod),
      levelLearned: Value(levelLearned),
    );
  }

  factory PokemonMoveRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PokemonMoveRow(
      pokemonId: serializer.fromJson<int>(json['pokemonId']),
      moveId: serializer.fromJson<int>(json['moveId']),
      versionGroup: serializer.fromJson<String>(json['versionGroup']),
      learnMethod: serializer.fromJson<String>(json['learnMethod']),
      levelLearned: serializer.fromJson<int>(json['levelLearned']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'pokemonId': serializer.toJson<int>(pokemonId),
      'moveId': serializer.toJson<int>(moveId),
      'versionGroup': serializer.toJson<String>(versionGroup),
      'learnMethod': serializer.toJson<String>(learnMethod),
      'levelLearned': serializer.toJson<int>(levelLearned),
    };
  }

  PokemonMoveRow copyWith(
          {int? pokemonId,
          int? moveId,
          String? versionGroup,
          String? learnMethod,
          int? levelLearned}) =>
      PokemonMoveRow(
        pokemonId: pokemonId ?? this.pokemonId,
        moveId: moveId ?? this.moveId,
        versionGroup: versionGroup ?? this.versionGroup,
        learnMethod: learnMethod ?? this.learnMethod,
        levelLearned: levelLearned ?? this.levelLearned,
      );
  PokemonMoveRow copyWithCompanion(PokemonMovesCompanion data) {
    return PokemonMoveRow(
      pokemonId: data.pokemonId.present ? data.pokemonId.value : this.pokemonId,
      moveId: data.moveId.present ? data.moveId.value : this.moveId,
      versionGroup: data.versionGroup.present
          ? data.versionGroup.value
          : this.versionGroup,
      learnMethod:
          data.learnMethod.present ? data.learnMethod.value : this.learnMethod,
      levelLearned: data.levelLearned.present
          ? data.levelLearned.value
          : this.levelLearned,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PokemonMoveRow(')
          ..write('pokemonId: $pokemonId, ')
          ..write('moveId: $moveId, ')
          ..write('versionGroup: $versionGroup, ')
          ..write('learnMethod: $learnMethod, ')
          ..write('levelLearned: $levelLearned')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(pokemonId, moveId, versionGroup, learnMethod, levelLearned);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PokemonMoveRow &&
          other.pokemonId == this.pokemonId &&
          other.moveId == this.moveId &&
          other.versionGroup == this.versionGroup &&
          other.learnMethod == this.learnMethod &&
          other.levelLearned == this.levelLearned);
}

class PokemonMovesCompanion extends UpdateCompanion<PokemonMoveRow> {
  final Value<int> pokemonId;
  final Value<int> moveId;
  final Value<String> versionGroup;
  final Value<String> learnMethod;
  final Value<int> levelLearned;
  final Value<int> rowid;
  const PokemonMovesCompanion({
    this.pokemonId = const Value.absent(),
    this.moveId = const Value.absent(),
    this.versionGroup = const Value.absent(),
    this.learnMethod = const Value.absent(),
    this.levelLearned = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PokemonMovesCompanion.insert({
    required int pokemonId,
    required int moveId,
    required String versionGroup,
    required String learnMethod,
    this.levelLearned = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : pokemonId = Value(pokemonId),
        moveId = Value(moveId),
        versionGroup = Value(versionGroup),
        learnMethod = Value(learnMethod);
  static Insertable<PokemonMoveRow> custom({
    Expression<int>? pokemonId,
    Expression<int>? moveId,
    Expression<String>? versionGroup,
    Expression<String>? learnMethod,
    Expression<int>? levelLearned,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (pokemonId != null) 'pokemon_id': pokemonId,
      if (moveId != null) 'move_id': moveId,
      if (versionGroup != null) 'version_group': versionGroup,
      if (learnMethod != null) 'learn_method': learnMethod,
      if (levelLearned != null) 'level_learned': levelLearned,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PokemonMovesCompanion copyWith(
      {Value<int>? pokemonId,
      Value<int>? moveId,
      Value<String>? versionGroup,
      Value<String>? learnMethod,
      Value<int>? levelLearned,
      Value<int>? rowid}) {
    return PokemonMovesCompanion(
      pokemonId: pokemonId ?? this.pokemonId,
      moveId: moveId ?? this.moveId,
      versionGroup: versionGroup ?? this.versionGroup,
      learnMethod: learnMethod ?? this.learnMethod,
      levelLearned: levelLearned ?? this.levelLearned,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (pokemonId.present) {
      map['pokemon_id'] = Variable<int>(pokemonId.value);
    }
    if (moveId.present) {
      map['move_id'] = Variable<int>(moveId.value);
    }
    if (versionGroup.present) {
      map['version_group'] = Variable<String>(versionGroup.value);
    }
    if (learnMethod.present) {
      map['learn_method'] = Variable<String>(learnMethod.value);
    }
    if (levelLearned.present) {
      map['level_learned'] = Variable<int>(levelLearned.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PokemonMovesCompanion(')
          ..write('pokemonId: $pokemonId, ')
          ..write('moveId: $moveId, ')
          ..write('versionGroup: $versionGroup, ')
          ..write('learnMethod: $learnMethod, ')
          ..write('levelLearned: $levelLearned, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EvolutionsTable extends Evolutions
    with TableInfo<$EvolutionsTable, EvolutionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EvolutionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _chainIdMeta =
      const VerificationMeta('chainId');
  @override
  late final GeneratedColumn<int> chainId = GeneratedColumn<int>(
      'chain_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _fromIdMeta = const VerificationMeta('fromId');
  @override
  late final GeneratedColumn<int> fromId = GeneratedColumn<int>(
      'from_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _toIdMeta = const VerificationMeta('toId');
  @override
  late final GeneratedColumn<int> toId = GeneratedColumn<int>(
      'to_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _fromNameMeta =
      const VerificationMeta('fromName');
  @override
  late final GeneratedColumn<String> fromName = GeneratedColumn<String>(
      'from_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _toNameMeta = const VerificationMeta('toName');
  @override
  late final GeneratedColumn<String> toName = GeneratedColumn<String>(
      'to_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _evolutionTriggerMeta =
      const VerificationMeta('evolutionTrigger');
  @override
  late final GeneratedColumn<String> evolutionTrigger = GeneratedColumn<String>(
      'evolution_trigger', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _minLevelMeta =
      const VerificationMeta('minLevel');
  @override
  late final GeneratedColumn<int> minLevel = GeneratedColumn<int>(
      'min_level', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _minHappinessMeta =
      const VerificationMeta('minHappiness');
  @override
  late final GeneratedColumn<int> minHappiness = GeneratedColumn<int>(
      'min_happiness', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _timeOfDayMeta =
      const VerificationMeta('timeOfDay');
  @override
  late final GeneratedColumn<String> timeOfDay = GeneratedColumn<String>(
      'time_of_day', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  @override
  List<GeneratedColumn> get $columns => [
        chainId,
        fromId,
        toId,
        fromName,
        toName,
        evolutionTrigger,
        minLevel,
        minHappiness,
        timeOfDay
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'evolutions';
  @override
  VerificationContext validateIntegrity(Insertable<EvolutionRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('chain_id')) {
      context.handle(_chainIdMeta,
          chainId.isAcceptableOrUnknown(data['chain_id']!, _chainIdMeta));
    } else if (isInserting) {
      context.missing(_chainIdMeta);
    }
    if (data.containsKey('from_id')) {
      context.handle(_fromIdMeta,
          fromId.isAcceptableOrUnknown(data['from_id']!, _fromIdMeta));
    } else if (isInserting) {
      context.missing(_fromIdMeta);
    }
    if (data.containsKey('to_id')) {
      context.handle(
          _toIdMeta, toId.isAcceptableOrUnknown(data['to_id']!, _toIdMeta));
    } else if (isInserting) {
      context.missing(_toIdMeta);
    }
    if (data.containsKey('from_name')) {
      context.handle(_fromNameMeta,
          fromName.isAcceptableOrUnknown(data['from_name']!, _fromNameMeta));
    } else if (isInserting) {
      context.missing(_fromNameMeta);
    }
    if (data.containsKey('to_name')) {
      context.handle(_toNameMeta,
          toName.isAcceptableOrUnknown(data['to_name']!, _toNameMeta));
    } else if (isInserting) {
      context.missing(_toNameMeta);
    }
    if (data.containsKey('evolution_trigger')) {
      context.handle(
          _evolutionTriggerMeta,
          evolutionTrigger.isAcceptableOrUnknown(
              data['evolution_trigger']!, _evolutionTriggerMeta));
    }
    if (data.containsKey('min_level')) {
      context.handle(_minLevelMeta,
          minLevel.isAcceptableOrUnknown(data['min_level']!, _minLevelMeta));
    }
    if (data.containsKey('min_happiness')) {
      context.handle(
          _minHappinessMeta,
          minHappiness.isAcceptableOrUnknown(
              data['min_happiness']!, _minHappinessMeta));
    }
    if (data.containsKey('time_of_day')) {
      context.handle(
          _timeOfDayMeta,
          timeOfDay.isAcceptableOrUnknown(
              data['time_of_day']!, _timeOfDayMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {fromId, toId};
  @override
  EvolutionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EvolutionRow(
      chainId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}chain_id'])!,
      fromId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}from_id'])!,
      toId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}to_id'])!,
      fromName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}from_name'])!,
      toName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}to_name'])!,
      evolutionTrigger: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}evolution_trigger'])!,
      minLevel: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}min_level']),
      minHappiness: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}min_happiness']),
      timeOfDay: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}time_of_day'])!,
    );
  }

  @override
  $EvolutionsTable createAlias(String alias) {
    return $EvolutionsTable(attachedDatabase, alias);
  }
}

class EvolutionRow extends DataClass implements Insertable<EvolutionRow> {
  final int chainId;
  final int fromId;
  final int toId;
  final String fromName;
  final String toName;
  final String evolutionTrigger;
  final int? minLevel;
  final int? minHappiness;
  final String timeOfDay;
  const EvolutionRow(
      {required this.chainId,
      required this.fromId,
      required this.toId,
      required this.fromName,
      required this.toName,
      required this.evolutionTrigger,
      this.minLevel,
      this.minHappiness,
      required this.timeOfDay});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['chain_id'] = Variable<int>(chainId);
    map['from_id'] = Variable<int>(fromId);
    map['to_id'] = Variable<int>(toId);
    map['from_name'] = Variable<String>(fromName);
    map['to_name'] = Variable<String>(toName);
    map['evolution_trigger'] = Variable<String>(evolutionTrigger);
    if (!nullToAbsent || minLevel != null) {
      map['min_level'] = Variable<int>(minLevel);
    }
    if (!nullToAbsent || minHappiness != null) {
      map['min_happiness'] = Variable<int>(minHappiness);
    }
    map['time_of_day'] = Variable<String>(timeOfDay);
    return map;
  }

  EvolutionsCompanion toCompanion(bool nullToAbsent) {
    return EvolutionsCompanion(
      chainId: Value(chainId),
      fromId: Value(fromId),
      toId: Value(toId),
      fromName: Value(fromName),
      toName: Value(toName),
      evolutionTrigger: Value(evolutionTrigger),
      minLevel: minLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(minLevel),
      minHappiness: minHappiness == null && nullToAbsent
          ? const Value.absent()
          : Value(minHappiness),
      timeOfDay: Value(timeOfDay),
    );
  }

  factory EvolutionRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EvolutionRow(
      chainId: serializer.fromJson<int>(json['chainId']),
      fromId: serializer.fromJson<int>(json['fromId']),
      toId: serializer.fromJson<int>(json['toId']),
      fromName: serializer.fromJson<String>(json['fromName']),
      toName: serializer.fromJson<String>(json['toName']),
      evolutionTrigger: serializer.fromJson<String>(json['evolutionTrigger']),
      minLevel: serializer.fromJson<int?>(json['minLevel']),
      minHappiness: serializer.fromJson<int?>(json['minHappiness']),
      timeOfDay: serializer.fromJson<String>(json['timeOfDay']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'chainId': serializer.toJson<int>(chainId),
      'fromId': serializer.toJson<int>(fromId),
      'toId': serializer.toJson<int>(toId),
      'fromName': serializer.toJson<String>(fromName),
      'toName': serializer.toJson<String>(toName),
      'evolutionTrigger': serializer.toJson<String>(evolutionTrigger),
      'minLevel': serializer.toJson<int?>(minLevel),
      'minHappiness': serializer.toJson<int?>(minHappiness),
      'timeOfDay': serializer.toJson<String>(timeOfDay),
    };
  }

  EvolutionRow copyWith(
          {int? chainId,
          int? fromId,
          int? toId,
          String? fromName,
          String? toName,
          String? evolutionTrigger,
          Value<int?> minLevel = const Value.absent(),
          Value<int?> minHappiness = const Value.absent(),
          String? timeOfDay}) =>
      EvolutionRow(
        chainId: chainId ?? this.chainId,
        fromId: fromId ?? this.fromId,
        toId: toId ?? this.toId,
        fromName: fromName ?? this.fromName,
        toName: toName ?? this.toName,
        evolutionTrigger: evolutionTrigger ?? this.evolutionTrigger,
        minLevel: minLevel.present ? minLevel.value : this.minLevel,
        minHappiness:
            minHappiness.present ? minHappiness.value : this.minHappiness,
        timeOfDay: timeOfDay ?? this.timeOfDay,
      );
  EvolutionRow copyWithCompanion(EvolutionsCompanion data) {
    return EvolutionRow(
      chainId: data.chainId.present ? data.chainId.value : this.chainId,
      fromId: data.fromId.present ? data.fromId.value : this.fromId,
      toId: data.toId.present ? data.toId.value : this.toId,
      fromName: data.fromName.present ? data.fromName.value : this.fromName,
      toName: data.toName.present ? data.toName.value : this.toName,
      evolutionTrigger: data.evolutionTrigger.present
          ? data.evolutionTrigger.value
          : this.evolutionTrigger,
      minLevel: data.minLevel.present ? data.minLevel.value : this.minLevel,
      minHappiness: data.minHappiness.present
          ? data.minHappiness.value
          : this.minHappiness,
      timeOfDay: data.timeOfDay.present ? data.timeOfDay.value : this.timeOfDay,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EvolutionRow(')
          ..write('chainId: $chainId, ')
          ..write('fromId: $fromId, ')
          ..write('toId: $toId, ')
          ..write('fromName: $fromName, ')
          ..write('toName: $toName, ')
          ..write('evolutionTrigger: $evolutionTrigger, ')
          ..write('minLevel: $minLevel, ')
          ..write('minHappiness: $minHappiness, ')
          ..write('timeOfDay: $timeOfDay')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(chainId, fromId, toId, fromName, toName,
      evolutionTrigger, minLevel, minHappiness, timeOfDay);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EvolutionRow &&
          other.chainId == this.chainId &&
          other.fromId == this.fromId &&
          other.toId == this.toId &&
          other.fromName == this.fromName &&
          other.toName == this.toName &&
          other.evolutionTrigger == this.evolutionTrigger &&
          other.minLevel == this.minLevel &&
          other.minHappiness == this.minHappiness &&
          other.timeOfDay == this.timeOfDay);
}

class EvolutionsCompanion extends UpdateCompanion<EvolutionRow> {
  final Value<int> chainId;
  final Value<int> fromId;
  final Value<int> toId;
  final Value<String> fromName;
  final Value<String> toName;
  final Value<String> evolutionTrigger;
  final Value<int?> minLevel;
  final Value<int?> minHappiness;
  final Value<String> timeOfDay;
  final Value<int> rowid;
  const EvolutionsCompanion({
    this.chainId = const Value.absent(),
    this.fromId = const Value.absent(),
    this.toId = const Value.absent(),
    this.fromName = const Value.absent(),
    this.toName = const Value.absent(),
    this.evolutionTrigger = const Value.absent(),
    this.minLevel = const Value.absent(),
    this.minHappiness = const Value.absent(),
    this.timeOfDay = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EvolutionsCompanion.insert({
    required int chainId,
    required int fromId,
    required int toId,
    required String fromName,
    required String toName,
    this.evolutionTrigger = const Value.absent(),
    this.minLevel = const Value.absent(),
    this.minHappiness = const Value.absent(),
    this.timeOfDay = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : chainId = Value(chainId),
        fromId = Value(fromId),
        toId = Value(toId),
        fromName = Value(fromName),
        toName = Value(toName);
  static Insertable<EvolutionRow> custom({
    Expression<int>? chainId,
    Expression<int>? fromId,
    Expression<int>? toId,
    Expression<String>? fromName,
    Expression<String>? toName,
    Expression<String>? evolutionTrigger,
    Expression<int>? minLevel,
    Expression<int>? minHappiness,
    Expression<String>? timeOfDay,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (chainId != null) 'chain_id': chainId,
      if (fromId != null) 'from_id': fromId,
      if (toId != null) 'to_id': toId,
      if (fromName != null) 'from_name': fromName,
      if (toName != null) 'to_name': toName,
      if (evolutionTrigger != null) 'evolution_trigger': evolutionTrigger,
      if (minLevel != null) 'min_level': minLevel,
      if (minHappiness != null) 'min_happiness': minHappiness,
      if (timeOfDay != null) 'time_of_day': timeOfDay,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EvolutionsCompanion copyWith(
      {Value<int>? chainId,
      Value<int>? fromId,
      Value<int>? toId,
      Value<String>? fromName,
      Value<String>? toName,
      Value<String>? evolutionTrigger,
      Value<int?>? minLevel,
      Value<int?>? minHappiness,
      Value<String>? timeOfDay,
      Value<int>? rowid}) {
    return EvolutionsCompanion(
      chainId: chainId ?? this.chainId,
      fromId: fromId ?? this.fromId,
      toId: toId ?? this.toId,
      fromName: fromName ?? this.fromName,
      toName: toName ?? this.toName,
      evolutionTrigger: evolutionTrigger ?? this.evolutionTrigger,
      minLevel: minLevel ?? this.minLevel,
      minHappiness: minHappiness ?? this.minHappiness,
      timeOfDay: timeOfDay ?? this.timeOfDay,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (chainId.present) {
      map['chain_id'] = Variable<int>(chainId.value);
    }
    if (fromId.present) {
      map['from_id'] = Variable<int>(fromId.value);
    }
    if (toId.present) {
      map['to_id'] = Variable<int>(toId.value);
    }
    if (fromName.present) {
      map['from_name'] = Variable<String>(fromName.value);
    }
    if (toName.present) {
      map['to_name'] = Variable<String>(toName.value);
    }
    if (evolutionTrigger.present) {
      map['evolution_trigger'] = Variable<String>(evolutionTrigger.value);
    }
    if (minLevel.present) {
      map['min_level'] = Variable<int>(minLevel.value);
    }
    if (minHappiness.present) {
      map['min_happiness'] = Variable<int>(minHappiness.value);
    }
    if (timeOfDay.present) {
      map['time_of_day'] = Variable<String>(timeOfDay.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EvolutionsCompanion(')
          ..write('chainId: $chainId, ')
          ..write('fromId: $fromId, ')
          ..write('toId: $toId, ')
          ..write('fromName: $fromName, ')
          ..write('toName: $toName, ')
          ..write('evolutionTrigger: $evolutionTrigger, ')
          ..write('minLevel: $minLevel, ')
          ..write('minHappiness: $minHappiness, ')
          ..write('timeOfDay: $timeOfDay, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TypeEfficaciesTable extends TypeEfficacies
    with TableInfo<$TypeEfficaciesTable, TypeEfficacyRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TypeEfficaciesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _attackTypeIdMeta =
      const VerificationMeta('attackTypeId');
  @override
  late final GeneratedColumn<int> attackTypeId = GeneratedColumn<int>(
      'attack_type_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _defenseTypeIdMeta =
      const VerificationMeta('defenseTypeId');
  @override
  late final GeneratedColumn<int> defenseTypeId = GeneratedColumn<int>(
      'defense_type_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _damagePercentMeta =
      const VerificationMeta('damagePercent');
  @override
  late final GeneratedColumn<int> damagePercent = GeneratedColumn<int>(
      'damage_percent', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [attackTypeId, defenseTypeId, damagePercent];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'type_efficacies';
  @override
  VerificationContext validateIntegrity(Insertable<TypeEfficacyRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('attack_type_id')) {
      context.handle(
          _attackTypeIdMeta,
          attackTypeId.isAcceptableOrUnknown(
              data['attack_type_id']!, _attackTypeIdMeta));
    } else if (isInserting) {
      context.missing(_attackTypeIdMeta);
    }
    if (data.containsKey('defense_type_id')) {
      context.handle(
          _defenseTypeIdMeta,
          defenseTypeId.isAcceptableOrUnknown(
              data['defense_type_id']!, _defenseTypeIdMeta));
    } else if (isInserting) {
      context.missing(_defenseTypeIdMeta);
    }
    if (data.containsKey('damage_percent')) {
      context.handle(
          _damagePercentMeta,
          damagePercent.isAcceptableOrUnknown(
              data['damage_percent']!, _damagePercentMeta));
    } else if (isInserting) {
      context.missing(_damagePercentMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {attackTypeId, defenseTypeId};
  @override
  TypeEfficacyRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TypeEfficacyRow(
      attackTypeId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}attack_type_id'])!,
      defenseTypeId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}defense_type_id'])!,
      damagePercent: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}damage_percent'])!,
    );
  }

  @override
  $TypeEfficaciesTable createAlias(String alias) {
    return $TypeEfficaciesTable(attachedDatabase, alias);
  }
}

class TypeEfficacyRow extends DataClass implements Insertable<TypeEfficacyRow> {
  final int attackTypeId;
  final int defenseTypeId;
  final int damagePercent;
  const TypeEfficacyRow(
      {required this.attackTypeId,
      required this.defenseTypeId,
      required this.damagePercent});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['attack_type_id'] = Variable<int>(attackTypeId);
    map['defense_type_id'] = Variable<int>(defenseTypeId);
    map['damage_percent'] = Variable<int>(damagePercent);
    return map;
  }

  TypeEfficaciesCompanion toCompanion(bool nullToAbsent) {
    return TypeEfficaciesCompanion(
      attackTypeId: Value(attackTypeId),
      defenseTypeId: Value(defenseTypeId),
      damagePercent: Value(damagePercent),
    );
  }

  factory TypeEfficacyRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TypeEfficacyRow(
      attackTypeId: serializer.fromJson<int>(json['attackTypeId']),
      defenseTypeId: serializer.fromJson<int>(json['defenseTypeId']),
      damagePercent: serializer.fromJson<int>(json['damagePercent']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'attackTypeId': serializer.toJson<int>(attackTypeId),
      'defenseTypeId': serializer.toJson<int>(defenseTypeId),
      'damagePercent': serializer.toJson<int>(damagePercent),
    };
  }

  TypeEfficacyRow copyWith(
          {int? attackTypeId, int? defenseTypeId, int? damagePercent}) =>
      TypeEfficacyRow(
        attackTypeId: attackTypeId ?? this.attackTypeId,
        defenseTypeId: defenseTypeId ?? this.defenseTypeId,
        damagePercent: damagePercent ?? this.damagePercent,
      );
  TypeEfficacyRow copyWithCompanion(TypeEfficaciesCompanion data) {
    return TypeEfficacyRow(
      attackTypeId: data.attackTypeId.present
          ? data.attackTypeId.value
          : this.attackTypeId,
      defenseTypeId: data.defenseTypeId.present
          ? data.defenseTypeId.value
          : this.defenseTypeId,
      damagePercent: data.damagePercent.present
          ? data.damagePercent.value
          : this.damagePercent,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TypeEfficacyRow(')
          ..write('attackTypeId: $attackTypeId, ')
          ..write('defenseTypeId: $defenseTypeId, ')
          ..write('damagePercent: $damagePercent')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(attackTypeId, defenseTypeId, damagePercent);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TypeEfficacyRow &&
          other.attackTypeId == this.attackTypeId &&
          other.defenseTypeId == this.defenseTypeId &&
          other.damagePercent == this.damagePercent);
}

class TypeEfficaciesCompanion extends UpdateCompanion<TypeEfficacyRow> {
  final Value<int> attackTypeId;
  final Value<int> defenseTypeId;
  final Value<int> damagePercent;
  final Value<int> rowid;
  const TypeEfficaciesCompanion({
    this.attackTypeId = const Value.absent(),
    this.defenseTypeId = const Value.absent(),
    this.damagePercent = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TypeEfficaciesCompanion.insert({
    required int attackTypeId,
    required int defenseTypeId,
    required int damagePercent,
    this.rowid = const Value.absent(),
  })  : attackTypeId = Value(attackTypeId),
        defenseTypeId = Value(defenseTypeId),
        damagePercent = Value(damagePercent);
  static Insertable<TypeEfficacyRow> custom({
    Expression<int>? attackTypeId,
    Expression<int>? defenseTypeId,
    Expression<int>? damagePercent,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (attackTypeId != null) 'attack_type_id': attackTypeId,
      if (defenseTypeId != null) 'defense_type_id': defenseTypeId,
      if (damagePercent != null) 'damage_percent': damagePercent,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TypeEfficaciesCompanion copyWith(
      {Value<int>? attackTypeId,
      Value<int>? defenseTypeId,
      Value<int>? damagePercent,
      Value<int>? rowid}) {
    return TypeEfficaciesCompanion(
      attackTypeId: attackTypeId ?? this.attackTypeId,
      defenseTypeId: defenseTypeId ?? this.defenseTypeId,
      damagePercent: damagePercent ?? this.damagePercent,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (attackTypeId.present) {
      map['attack_type_id'] = Variable<int>(attackTypeId.value);
    }
    if (defenseTypeId.present) {
      map['defense_type_id'] = Variable<int>(defenseTypeId.value);
    }
    if (damagePercent.present) {
      map['damage_percent'] = Variable<int>(damagePercent.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TypeEfficaciesCompanion(')
          ..write('attackTypeId: $attackTypeId, ')
          ..write('defenseTypeId: $defenseTypeId, ')
          ..write('damagePercent: $damagePercent, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FavoritesTable extends Favorites
    with TableInfo<$FavoritesTable, FavoriteRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FavoritesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _pokemonIdMeta =
      const VerificationMeta('pokemonId');
  @override
  late final GeneratedColumn<int> pokemonId = GeneratedColumn<int>(
      'pokemon_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [pokemonId, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'favorites';
  @override
  VerificationContext validateIntegrity(Insertable<FavoriteRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('pokemon_id')) {
      context.handle(_pokemonIdMeta,
          pokemonId.isAcceptableOrUnknown(data['pokemon_id']!, _pokemonIdMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {pokemonId};
  @override
  FavoriteRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FavoriteRow(
      pokemonId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}pokemon_id'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $FavoritesTable createAlias(String alias) {
    return $FavoritesTable(attachedDatabase, alias);
  }
}

class FavoriteRow extends DataClass implements Insertable<FavoriteRow> {
  final int pokemonId;
  final DateTime createdAt;
  const FavoriteRow({required this.pokemonId, required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['pokemon_id'] = Variable<int>(pokemonId);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  FavoritesCompanion toCompanion(bool nullToAbsent) {
    return FavoritesCompanion(
      pokemonId: Value(pokemonId),
      createdAt: Value(createdAt),
    );
  }

  factory FavoriteRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FavoriteRow(
      pokemonId: serializer.fromJson<int>(json['pokemonId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'pokemonId': serializer.toJson<int>(pokemonId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  FavoriteRow copyWith({int? pokemonId, DateTime? createdAt}) => FavoriteRow(
        pokemonId: pokemonId ?? this.pokemonId,
        createdAt: createdAt ?? this.createdAt,
      );
  FavoriteRow copyWithCompanion(FavoritesCompanion data) {
    return FavoriteRow(
      pokemonId: data.pokemonId.present ? data.pokemonId.value : this.pokemonId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FavoriteRow(')
          ..write('pokemonId: $pokemonId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(pokemonId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FavoriteRow &&
          other.pokemonId == this.pokemonId &&
          other.createdAt == this.createdAt);
}

class FavoritesCompanion extends UpdateCompanion<FavoriteRow> {
  final Value<int> pokemonId;
  final Value<DateTime> createdAt;
  const FavoritesCompanion({
    this.pokemonId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  FavoritesCompanion.insert({
    this.pokemonId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  static Insertable<FavoriteRow> custom({
    Expression<int>? pokemonId,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (pokemonId != null) 'pokemon_id': pokemonId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  FavoritesCompanion copyWith(
      {Value<int>? pokemonId, Value<DateTime>? createdAt}) {
    return FavoritesCompanion(
      pokemonId: pokemonId ?? this.pokemonId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (pokemonId.present) {
      map['pokemon_id'] = Variable<int>(pokemonId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FavoritesCompanion(')
          ..write('pokemonId: $pokemonId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $TriviaResultsTable extends TriviaResults
    with TableInfo<$TriviaResultsTable, TriviaResultRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TriviaResultsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _scoreMeta = const VerificationMeta('score');
  @override
  late final GeneratedColumn<int> score = GeneratedColumn<int>(
      'score', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _correctAnswersMeta =
      const VerificationMeta('correctAnswers');
  @override
  late final GeneratedColumn<int> correctAnswers = GeneratedColumn<int>(
      'correct_answers', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _totalQuestionsMeta =
      const VerificationMeta('totalQuestions');
  @override
  late final GeneratedColumn<int> totalQuestions = GeneratedColumn<int>(
      'total_questions', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _playedAtMeta =
      const VerificationMeta('playedAt');
  @override
  late final GeneratedColumn<DateTime> playedAt = GeneratedColumn<DateTime>(
      'played_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, score, correctAnswers, totalQuestions, playedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'trivia_results';
  @override
  VerificationContext validateIntegrity(Insertable<TriviaResultRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('score')) {
      context.handle(
          _scoreMeta, score.isAcceptableOrUnknown(data['score']!, _scoreMeta));
    } else if (isInserting) {
      context.missing(_scoreMeta);
    }
    if (data.containsKey('correct_answers')) {
      context.handle(
          _correctAnswersMeta,
          correctAnswers.isAcceptableOrUnknown(
              data['correct_answers']!, _correctAnswersMeta));
    } else if (isInserting) {
      context.missing(_correctAnswersMeta);
    }
    if (data.containsKey('total_questions')) {
      context.handle(
          _totalQuestionsMeta,
          totalQuestions.isAcceptableOrUnknown(
              data['total_questions']!, _totalQuestionsMeta));
    } else if (isInserting) {
      context.missing(_totalQuestionsMeta);
    }
    if (data.containsKey('played_at')) {
      context.handle(_playedAtMeta,
          playedAt.isAcceptableOrUnknown(data['played_at']!, _playedAtMeta));
    } else if (isInserting) {
      context.missing(_playedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TriviaResultRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TriviaResultRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      score: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}score'])!,
      correctAnswers: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}correct_answers'])!,
      totalQuestions: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}total_questions'])!,
      playedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}played_at'])!,
    );
  }

  @override
  $TriviaResultsTable createAlias(String alias) {
    return $TriviaResultsTable(attachedDatabase, alias);
  }
}

class TriviaResultRow extends DataClass implements Insertable<TriviaResultRow> {
  final int id;
  final int score;
  final int correctAnswers;
  final int totalQuestions;
  final DateTime playedAt;
  const TriviaResultRow(
      {required this.id,
      required this.score,
      required this.correctAnswers,
      required this.totalQuestions,
      required this.playedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['score'] = Variable<int>(score);
    map['correct_answers'] = Variable<int>(correctAnswers);
    map['total_questions'] = Variable<int>(totalQuestions);
    map['played_at'] = Variable<DateTime>(playedAt);
    return map;
  }

  TriviaResultsCompanion toCompanion(bool nullToAbsent) {
    return TriviaResultsCompanion(
      id: Value(id),
      score: Value(score),
      correctAnswers: Value(correctAnswers),
      totalQuestions: Value(totalQuestions),
      playedAt: Value(playedAt),
    );
  }

  factory TriviaResultRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TriviaResultRow(
      id: serializer.fromJson<int>(json['id']),
      score: serializer.fromJson<int>(json['score']),
      correctAnswers: serializer.fromJson<int>(json['correctAnswers']),
      totalQuestions: serializer.fromJson<int>(json['totalQuestions']),
      playedAt: serializer.fromJson<DateTime>(json['playedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'score': serializer.toJson<int>(score),
      'correctAnswers': serializer.toJson<int>(correctAnswers),
      'totalQuestions': serializer.toJson<int>(totalQuestions),
      'playedAt': serializer.toJson<DateTime>(playedAt),
    };
  }

  TriviaResultRow copyWith(
          {int? id,
          int? score,
          int? correctAnswers,
          int? totalQuestions,
          DateTime? playedAt}) =>
      TriviaResultRow(
        id: id ?? this.id,
        score: score ?? this.score,
        correctAnswers: correctAnswers ?? this.correctAnswers,
        totalQuestions: totalQuestions ?? this.totalQuestions,
        playedAt: playedAt ?? this.playedAt,
      );
  TriviaResultRow copyWithCompanion(TriviaResultsCompanion data) {
    return TriviaResultRow(
      id: data.id.present ? data.id.value : this.id,
      score: data.score.present ? data.score.value : this.score,
      correctAnswers: data.correctAnswers.present
          ? data.correctAnswers.value
          : this.correctAnswers,
      totalQuestions: data.totalQuestions.present
          ? data.totalQuestions.value
          : this.totalQuestions,
      playedAt: data.playedAt.present ? data.playedAt.value : this.playedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TriviaResultRow(')
          ..write('id: $id, ')
          ..write('score: $score, ')
          ..write('correctAnswers: $correctAnswers, ')
          ..write('totalQuestions: $totalQuestions, ')
          ..write('playedAt: $playedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, score, correctAnswers, totalQuestions, playedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TriviaResultRow &&
          other.id == this.id &&
          other.score == this.score &&
          other.correctAnswers == this.correctAnswers &&
          other.totalQuestions == this.totalQuestions &&
          other.playedAt == this.playedAt);
}

class TriviaResultsCompanion extends UpdateCompanion<TriviaResultRow> {
  final Value<int> id;
  final Value<int> score;
  final Value<int> correctAnswers;
  final Value<int> totalQuestions;
  final Value<DateTime> playedAt;
  const TriviaResultsCompanion({
    this.id = const Value.absent(),
    this.score = const Value.absent(),
    this.correctAnswers = const Value.absent(),
    this.totalQuestions = const Value.absent(),
    this.playedAt = const Value.absent(),
  });
  TriviaResultsCompanion.insert({
    this.id = const Value.absent(),
    required int score,
    required int correctAnswers,
    required int totalQuestions,
    required DateTime playedAt,
  })  : score = Value(score),
        correctAnswers = Value(correctAnswers),
        totalQuestions = Value(totalQuestions),
        playedAt = Value(playedAt);
  static Insertable<TriviaResultRow> custom({
    Expression<int>? id,
    Expression<int>? score,
    Expression<int>? correctAnswers,
    Expression<int>? totalQuestions,
    Expression<DateTime>? playedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (score != null) 'score': score,
      if (correctAnswers != null) 'correct_answers': correctAnswers,
      if (totalQuestions != null) 'total_questions': totalQuestions,
      if (playedAt != null) 'played_at': playedAt,
    });
  }

  TriviaResultsCompanion copyWith(
      {Value<int>? id,
      Value<int>? score,
      Value<int>? correctAnswers,
      Value<int>? totalQuestions,
      Value<DateTime>? playedAt}) {
    return TriviaResultsCompanion(
      id: id ?? this.id,
      score: score ?? this.score,
      correctAnswers: correctAnswers ?? this.correctAnswers,
      totalQuestions: totalQuestions ?? this.totalQuestions,
      playedAt: playedAt ?? this.playedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (score.present) {
      map['score'] = Variable<int>(score.value);
    }
    if (correctAnswers.present) {
      map['correct_answers'] = Variable<int>(correctAnswers.value);
    }
    if (totalQuestions.present) {
      map['total_questions'] = Variable<int>(totalQuestions.value);
    }
    if (playedAt.present) {
      map['played_at'] = Variable<DateTime>(playedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TriviaResultsCompanion(')
          ..write('id: $id, ')
          ..write('score: $score, ')
          ..write('correctAnswers: $correctAnswers, ')
          ..write('totalQuestions: $totalQuestions, ')
          ..write('playedAt: $playedAt')
          ..write(')'))
        .toString();
  }
}

class $TriviaAnswersTable extends TriviaAnswers
    with TableInfo<$TriviaAnswersTable, TriviaAnswerRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TriviaAnswersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _resultIdMeta =
      const VerificationMeta('resultId');
  @override
  late final GeneratedColumn<int> resultId = GeneratedColumn<int>(
      'result_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _pokemonIdMeta =
      const VerificationMeta('pokemonId');
  @override
  late final GeneratedColumn<int> pokemonId = GeneratedColumn<int>(
      'pokemon_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _correctMeta =
      const VerificationMeta('correct');
  @override
  late final GeneratedColumn<bool> correct = GeneratedColumn<bool>(
      'correct', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("correct" IN (0, 1))'));
  static const VerificationMeta _elapsedMsMeta =
      const VerificationMeta('elapsedMs');
  @override
  late final GeneratedColumn<int> elapsedMs = GeneratedColumn<int>(
      'elapsed_ms', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, resultId, pokemonId, correct, elapsedMs];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'trivia_answers';
  @override
  VerificationContext validateIntegrity(Insertable<TriviaAnswerRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('result_id')) {
      context.handle(_resultIdMeta,
          resultId.isAcceptableOrUnknown(data['result_id']!, _resultIdMeta));
    } else if (isInserting) {
      context.missing(_resultIdMeta);
    }
    if (data.containsKey('pokemon_id')) {
      context.handle(_pokemonIdMeta,
          pokemonId.isAcceptableOrUnknown(data['pokemon_id']!, _pokemonIdMeta));
    } else if (isInserting) {
      context.missing(_pokemonIdMeta);
    }
    if (data.containsKey('correct')) {
      context.handle(_correctMeta,
          correct.isAcceptableOrUnknown(data['correct']!, _correctMeta));
    } else if (isInserting) {
      context.missing(_correctMeta);
    }
    if (data.containsKey('elapsed_ms')) {
      context.handle(_elapsedMsMeta,
          elapsedMs.isAcceptableOrUnknown(data['elapsed_ms']!, _elapsedMsMeta));
    } else if (isInserting) {
      context.missing(_elapsedMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TriviaAnswerRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TriviaAnswerRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      resultId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}result_id'])!,
      pokemonId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}pokemon_id'])!,
      correct: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}correct'])!,
      elapsedMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}elapsed_ms'])!,
    );
  }

  @override
  $TriviaAnswersTable createAlias(String alias) {
    return $TriviaAnswersTable(attachedDatabase, alias);
  }
}

class TriviaAnswerRow extends DataClass implements Insertable<TriviaAnswerRow> {
  final int id;
  final int resultId;
  final int pokemonId;
  final bool correct;
  final int elapsedMs;
  const TriviaAnswerRow(
      {required this.id,
      required this.resultId,
      required this.pokemonId,
      required this.correct,
      required this.elapsedMs});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['result_id'] = Variable<int>(resultId);
    map['pokemon_id'] = Variable<int>(pokemonId);
    map['correct'] = Variable<bool>(correct);
    map['elapsed_ms'] = Variable<int>(elapsedMs);
    return map;
  }

  TriviaAnswersCompanion toCompanion(bool nullToAbsent) {
    return TriviaAnswersCompanion(
      id: Value(id),
      resultId: Value(resultId),
      pokemonId: Value(pokemonId),
      correct: Value(correct),
      elapsedMs: Value(elapsedMs),
    );
  }

  factory TriviaAnswerRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TriviaAnswerRow(
      id: serializer.fromJson<int>(json['id']),
      resultId: serializer.fromJson<int>(json['resultId']),
      pokemonId: serializer.fromJson<int>(json['pokemonId']),
      correct: serializer.fromJson<bool>(json['correct']),
      elapsedMs: serializer.fromJson<int>(json['elapsedMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'resultId': serializer.toJson<int>(resultId),
      'pokemonId': serializer.toJson<int>(pokemonId),
      'correct': serializer.toJson<bool>(correct),
      'elapsedMs': serializer.toJson<int>(elapsedMs),
    };
  }

  TriviaAnswerRow copyWith(
          {int? id,
          int? resultId,
          int? pokemonId,
          bool? correct,
          int? elapsedMs}) =>
      TriviaAnswerRow(
        id: id ?? this.id,
        resultId: resultId ?? this.resultId,
        pokemonId: pokemonId ?? this.pokemonId,
        correct: correct ?? this.correct,
        elapsedMs: elapsedMs ?? this.elapsedMs,
      );
  TriviaAnswerRow copyWithCompanion(TriviaAnswersCompanion data) {
    return TriviaAnswerRow(
      id: data.id.present ? data.id.value : this.id,
      resultId: data.resultId.present ? data.resultId.value : this.resultId,
      pokemonId: data.pokemonId.present ? data.pokemonId.value : this.pokemonId,
      correct: data.correct.present ? data.correct.value : this.correct,
      elapsedMs: data.elapsedMs.present ? data.elapsedMs.value : this.elapsedMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TriviaAnswerRow(')
          ..write('id: $id, ')
          ..write('resultId: $resultId, ')
          ..write('pokemonId: $pokemonId, ')
          ..write('correct: $correct, ')
          ..write('elapsedMs: $elapsedMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, resultId, pokemonId, correct, elapsedMs);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TriviaAnswerRow &&
          other.id == this.id &&
          other.resultId == this.resultId &&
          other.pokemonId == this.pokemonId &&
          other.correct == this.correct &&
          other.elapsedMs == this.elapsedMs);
}

class TriviaAnswersCompanion extends UpdateCompanion<TriviaAnswerRow> {
  final Value<int> id;
  final Value<int> resultId;
  final Value<int> pokemonId;
  final Value<bool> correct;
  final Value<int> elapsedMs;
  const TriviaAnswersCompanion({
    this.id = const Value.absent(),
    this.resultId = const Value.absent(),
    this.pokemonId = const Value.absent(),
    this.correct = const Value.absent(),
    this.elapsedMs = const Value.absent(),
  });
  TriviaAnswersCompanion.insert({
    this.id = const Value.absent(),
    required int resultId,
    required int pokemonId,
    required bool correct,
    required int elapsedMs,
  })  : resultId = Value(resultId),
        pokemonId = Value(pokemonId),
        correct = Value(correct),
        elapsedMs = Value(elapsedMs);
  static Insertable<TriviaAnswerRow> custom({
    Expression<int>? id,
    Expression<int>? resultId,
    Expression<int>? pokemonId,
    Expression<bool>? correct,
    Expression<int>? elapsedMs,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (resultId != null) 'result_id': resultId,
      if (pokemonId != null) 'pokemon_id': pokemonId,
      if (correct != null) 'correct': correct,
      if (elapsedMs != null) 'elapsed_ms': elapsedMs,
    });
  }

  TriviaAnswersCompanion copyWith(
      {Value<int>? id,
      Value<int>? resultId,
      Value<int>? pokemonId,
      Value<bool>? correct,
      Value<int>? elapsedMs}) {
    return TriviaAnswersCompanion(
      id: id ?? this.id,
      resultId: resultId ?? this.resultId,
      pokemonId: pokemonId ?? this.pokemonId,
      correct: correct ?? this.correct,
      elapsedMs: elapsedMs ?? this.elapsedMs,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (resultId.present) {
      map['result_id'] = Variable<int>(resultId.value);
    }
    if (pokemonId.present) {
      map['pokemon_id'] = Variable<int>(pokemonId.value);
    }
    if (correct.present) {
      map['correct'] = Variable<bool>(correct.value);
    }
    if (elapsedMs.present) {
      map['elapsed_ms'] = Variable<int>(elapsedMs.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TriviaAnswersCompanion(')
          ..write('id: $id, ')
          ..write('resultId: $resultId, ')
          ..write('pokemonId: $pokemonId, ')
          ..write('correct: $correct, ')
          ..write('elapsedMs: $elapsedMs')
          ..write(')'))
        .toString();
  }
}

class $AchievementsTable extends Achievements
    with TableInfo<$AchievementsTable, AchievementRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AchievementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _achievementKeyMeta =
      const VerificationMeta('achievementKey');
  @override
  late final GeneratedColumn<String> achievementKey = GeneratedColumn<String>(
      'achievement_key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _unlockedAtMeta =
      const VerificationMeta('unlockedAt');
  @override
  late final GeneratedColumn<DateTime> unlockedAt = GeneratedColumn<DateTime>(
      'unlocked_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [achievementKey, unlockedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'achievements';
  @override
  VerificationContext validateIntegrity(Insertable<AchievementRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('achievement_key')) {
      context.handle(
          _achievementKeyMeta,
          achievementKey.isAcceptableOrUnknown(
              data['achievement_key']!, _achievementKeyMeta));
    } else if (isInserting) {
      context.missing(_achievementKeyMeta);
    }
    if (data.containsKey('unlocked_at')) {
      context.handle(
          _unlockedAtMeta,
          unlockedAt.isAcceptableOrUnknown(
              data['unlocked_at']!, _unlockedAtMeta));
    } else if (isInserting) {
      context.missing(_unlockedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {achievementKey};
  @override
  AchievementRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AchievementRow(
      achievementKey: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}achievement_key'])!,
      unlockedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}unlocked_at'])!,
    );
  }

  @override
  $AchievementsTable createAlias(String alias) {
    return $AchievementsTable(attachedDatabase, alias);
  }
}

class AchievementRow extends DataClass implements Insertable<AchievementRow> {
  final String achievementKey;
  final DateTime unlockedAt;
  const AchievementRow(
      {required this.achievementKey, required this.unlockedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['achievement_key'] = Variable<String>(achievementKey);
    map['unlocked_at'] = Variable<DateTime>(unlockedAt);
    return map;
  }

  AchievementsCompanion toCompanion(bool nullToAbsent) {
    return AchievementsCompanion(
      achievementKey: Value(achievementKey),
      unlockedAt: Value(unlockedAt),
    );
  }

  factory AchievementRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AchievementRow(
      achievementKey: serializer.fromJson<String>(json['achievementKey']),
      unlockedAt: serializer.fromJson<DateTime>(json['unlockedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'achievementKey': serializer.toJson<String>(achievementKey),
      'unlockedAt': serializer.toJson<DateTime>(unlockedAt),
    };
  }

  AchievementRow copyWith({String? achievementKey, DateTime? unlockedAt}) =>
      AchievementRow(
        achievementKey: achievementKey ?? this.achievementKey,
        unlockedAt: unlockedAt ?? this.unlockedAt,
      );
  AchievementRow copyWithCompanion(AchievementsCompanion data) {
    return AchievementRow(
      achievementKey: data.achievementKey.present
          ? data.achievementKey.value
          : this.achievementKey,
      unlockedAt:
          data.unlockedAt.present ? data.unlockedAt.value : this.unlockedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AchievementRow(')
          ..write('achievementKey: $achievementKey, ')
          ..write('unlockedAt: $unlockedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(achievementKey, unlockedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AchievementRow &&
          other.achievementKey == this.achievementKey &&
          other.unlockedAt == this.unlockedAt);
}

class AchievementsCompanion extends UpdateCompanion<AchievementRow> {
  final Value<String> achievementKey;
  final Value<DateTime> unlockedAt;
  final Value<int> rowid;
  const AchievementsCompanion({
    this.achievementKey = const Value.absent(),
    this.unlockedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AchievementsCompanion.insert({
    required String achievementKey,
    required DateTime unlockedAt,
    this.rowid = const Value.absent(),
  })  : achievementKey = Value(achievementKey),
        unlockedAt = Value(unlockedAt);
  static Insertable<AchievementRow> custom({
    Expression<String>? achievementKey,
    Expression<DateTime>? unlockedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (achievementKey != null) 'achievement_key': achievementKey,
      if (unlockedAt != null) 'unlocked_at': unlockedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AchievementsCompanion copyWith(
      {Value<String>? achievementKey,
      Value<DateTime>? unlockedAt,
      Value<int>? rowid}) {
    return AchievementsCompanion(
      achievementKey: achievementKey ?? this.achievementKey,
      unlockedAt: unlockedAt ?? this.unlockedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (achievementKey.present) {
      map['achievement_key'] = Variable<String>(achievementKey.value);
    }
    if (unlockedAt.present) {
      map['unlocked_at'] = Variable<DateTime>(unlockedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AchievementsCompanion(')
          ..write('achievementKey: $achievementKey, ')
          ..write('unlockedAt: $unlockedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserPreferencesTable extends UserPreferences
    with TableInfo<$UserPreferencesTable, UserPreferenceRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserPreferencesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _prefKeyMeta =
      const VerificationMeta('prefKey');
  @override
  late final GeneratedColumn<String> prefKey = GeneratedColumn<String>(
      'pref_key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _prefValueMeta =
      const VerificationMeta('prefValue');
  @override
  late final GeneratedColumn<String> prefValue = GeneratedColumn<String>(
      'pref_value', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [prefKey, prefValue];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_preferences';
  @override
  VerificationContext validateIntegrity(Insertable<UserPreferenceRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('pref_key')) {
      context.handle(_prefKeyMeta,
          prefKey.isAcceptableOrUnknown(data['pref_key']!, _prefKeyMeta));
    } else if (isInserting) {
      context.missing(_prefKeyMeta);
    }
    if (data.containsKey('pref_value')) {
      context.handle(_prefValueMeta,
          prefValue.isAcceptableOrUnknown(data['pref_value']!, _prefValueMeta));
    } else if (isInserting) {
      context.missing(_prefValueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {prefKey};
  @override
  UserPreferenceRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserPreferenceRow(
      prefKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}pref_key'])!,
      prefValue: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}pref_value'])!,
    );
  }

  @override
  $UserPreferencesTable createAlias(String alias) {
    return $UserPreferencesTable(attachedDatabase, alias);
  }
}

class UserPreferenceRow extends DataClass
    implements Insertable<UserPreferenceRow> {
  final String prefKey;
  final String prefValue;
  const UserPreferenceRow({required this.prefKey, required this.prefValue});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['pref_key'] = Variable<String>(prefKey);
    map['pref_value'] = Variable<String>(prefValue);
    return map;
  }

  UserPreferencesCompanion toCompanion(bool nullToAbsent) {
    return UserPreferencesCompanion(
      prefKey: Value(prefKey),
      prefValue: Value(prefValue),
    );
  }

  factory UserPreferenceRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserPreferenceRow(
      prefKey: serializer.fromJson<String>(json['prefKey']),
      prefValue: serializer.fromJson<String>(json['prefValue']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'prefKey': serializer.toJson<String>(prefKey),
      'prefValue': serializer.toJson<String>(prefValue),
    };
  }

  UserPreferenceRow copyWith({String? prefKey, String? prefValue}) =>
      UserPreferenceRow(
        prefKey: prefKey ?? this.prefKey,
        prefValue: prefValue ?? this.prefValue,
      );
  UserPreferenceRow copyWithCompanion(UserPreferencesCompanion data) {
    return UserPreferenceRow(
      prefKey: data.prefKey.present ? data.prefKey.value : this.prefKey,
      prefValue: data.prefValue.present ? data.prefValue.value : this.prefValue,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserPreferenceRow(')
          ..write('prefKey: $prefKey, ')
          ..write('prefValue: $prefValue')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(prefKey, prefValue);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserPreferenceRow &&
          other.prefKey == this.prefKey &&
          other.prefValue == this.prefValue);
}

class UserPreferencesCompanion extends UpdateCompanion<UserPreferenceRow> {
  final Value<String> prefKey;
  final Value<String> prefValue;
  final Value<int> rowid;
  const UserPreferencesCompanion({
    this.prefKey = const Value.absent(),
    this.prefValue = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserPreferencesCompanion.insert({
    required String prefKey,
    required String prefValue,
    this.rowid = const Value.absent(),
  })  : prefKey = Value(prefKey),
        prefValue = Value(prefValue);
  static Insertable<UserPreferenceRow> custom({
    Expression<String>? prefKey,
    Expression<String>? prefValue,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (prefKey != null) 'pref_key': prefKey,
      if (prefValue != null) 'pref_value': prefValue,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserPreferencesCompanion copyWith(
      {Value<String>? prefKey, Value<String>? prefValue, Value<int>? rowid}) {
    return UserPreferencesCompanion(
      prefKey: prefKey ?? this.prefKey,
      prefValue: prefValue ?? this.prefValue,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (prefKey.present) {
      map['pref_key'] = Variable<String>(prefKey.value);
    }
    if (prefValue.present) {
      map['pref_value'] = Variable<String>(prefValue.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserPreferencesCompanion(')
          ..write('prefKey: $prefKey, ')
          ..write('prefValue: $prefValue, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncMetadataEntriesTable extends SyncMetadataEntries
    with TableInfo<$SyncMetadataEntriesTable, SyncMetadataRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncMetadataEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _resourceKeyMeta =
      const VerificationMeta('resourceKey');
  @override
  late final GeneratedColumn<String> resourceKey = GeneratedColumn<String>(
      'resource_key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('idle'));
  static const VerificationMeta _cursorMeta = const VerificationMeta('cursor');
  @override
  late final GeneratedColumn<int> cursor = GeneratedColumn<int>(
      'cursor', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _lastSuccessAtMeta =
      const VerificationMeta('lastSuccessAt');
  @override
  late final GeneratedColumn<DateTime> lastSuccessAt =
      GeneratedColumn<DateTime>('last_success_at', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _lastErrorMeta =
      const VerificationMeta('lastError');
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
      'last_error', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [resourceKey, status, cursor, lastSuccessAt, lastError, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_metadata_entries';
  @override
  VerificationContext validateIntegrity(Insertable<SyncMetadataRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('resource_key')) {
      context.handle(
          _resourceKeyMeta,
          resourceKey.isAcceptableOrUnknown(
              data['resource_key']!, _resourceKeyMeta));
    } else if (isInserting) {
      context.missing(_resourceKeyMeta);
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('cursor')) {
      context.handle(_cursorMeta,
          cursor.isAcceptableOrUnknown(data['cursor']!, _cursorMeta));
    }
    if (data.containsKey('last_success_at')) {
      context.handle(
          _lastSuccessAtMeta,
          lastSuccessAt.isAcceptableOrUnknown(
              data['last_success_at']!, _lastSuccessAtMeta));
    }
    if (data.containsKey('last_error')) {
      context.handle(_lastErrorMeta,
          lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {resourceKey};
  @override
  SyncMetadataRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncMetadataRow(
      resourceKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}resource_key'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      cursor: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}cursor'])!,
      lastSuccessAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_success_at']),
      lastError: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_error']),
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $SyncMetadataEntriesTable createAlias(String alias) {
    return $SyncMetadataEntriesTable(attachedDatabase, alias);
  }
}

class SyncMetadataRow extends DataClass implements Insertable<SyncMetadataRow> {
  final String resourceKey;
  final String status;
  final int cursor;
  final DateTime? lastSuccessAt;
  final String? lastError;
  final DateTime updatedAt;
  const SyncMetadataRow(
      {required this.resourceKey,
      required this.status,
      required this.cursor,
      this.lastSuccessAt,
      this.lastError,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['resource_key'] = Variable<String>(resourceKey);
    map['status'] = Variable<String>(status);
    map['cursor'] = Variable<int>(cursor);
    if (!nullToAbsent || lastSuccessAt != null) {
      map['last_success_at'] = Variable<DateTime>(lastSuccessAt);
    }
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SyncMetadataEntriesCompanion toCompanion(bool nullToAbsent) {
    return SyncMetadataEntriesCompanion(
      resourceKey: Value(resourceKey),
      status: Value(status),
      cursor: Value(cursor),
      lastSuccessAt: lastSuccessAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSuccessAt),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      updatedAt: Value(updatedAt),
    );
  }

  factory SyncMetadataRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncMetadataRow(
      resourceKey: serializer.fromJson<String>(json['resourceKey']),
      status: serializer.fromJson<String>(json['status']),
      cursor: serializer.fromJson<int>(json['cursor']),
      lastSuccessAt: serializer.fromJson<DateTime?>(json['lastSuccessAt']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'resourceKey': serializer.toJson<String>(resourceKey),
      'status': serializer.toJson<String>(status),
      'cursor': serializer.toJson<int>(cursor),
      'lastSuccessAt': serializer.toJson<DateTime?>(lastSuccessAt),
      'lastError': serializer.toJson<String?>(lastError),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  SyncMetadataRow copyWith(
          {String? resourceKey,
          String? status,
          int? cursor,
          Value<DateTime?> lastSuccessAt = const Value.absent(),
          Value<String?> lastError = const Value.absent(),
          DateTime? updatedAt}) =>
      SyncMetadataRow(
        resourceKey: resourceKey ?? this.resourceKey,
        status: status ?? this.status,
        cursor: cursor ?? this.cursor,
        lastSuccessAt:
            lastSuccessAt.present ? lastSuccessAt.value : this.lastSuccessAt,
        lastError: lastError.present ? lastError.value : this.lastError,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  SyncMetadataRow copyWithCompanion(SyncMetadataEntriesCompanion data) {
    return SyncMetadataRow(
      resourceKey:
          data.resourceKey.present ? data.resourceKey.value : this.resourceKey,
      status: data.status.present ? data.status.value : this.status,
      cursor: data.cursor.present ? data.cursor.value : this.cursor,
      lastSuccessAt: data.lastSuccessAt.present
          ? data.lastSuccessAt.value
          : this.lastSuccessAt,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncMetadataRow(')
          ..write('resourceKey: $resourceKey, ')
          ..write('status: $status, ')
          ..write('cursor: $cursor, ')
          ..write('lastSuccessAt: $lastSuccessAt, ')
          ..write('lastError: $lastError, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      resourceKey, status, cursor, lastSuccessAt, lastError, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncMetadataRow &&
          other.resourceKey == this.resourceKey &&
          other.status == this.status &&
          other.cursor == this.cursor &&
          other.lastSuccessAt == this.lastSuccessAt &&
          other.lastError == this.lastError &&
          other.updatedAt == this.updatedAt);
}

class SyncMetadataEntriesCompanion extends UpdateCompanion<SyncMetadataRow> {
  final Value<String> resourceKey;
  final Value<String> status;
  final Value<int> cursor;
  final Value<DateTime?> lastSuccessAt;
  final Value<String?> lastError;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const SyncMetadataEntriesCompanion({
    this.resourceKey = const Value.absent(),
    this.status = const Value.absent(),
    this.cursor = const Value.absent(),
    this.lastSuccessAt = const Value.absent(),
    this.lastError = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncMetadataEntriesCompanion.insert({
    required String resourceKey,
    this.status = const Value.absent(),
    this.cursor = const Value.absent(),
    this.lastSuccessAt = const Value.absent(),
    this.lastError = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  })  : resourceKey = Value(resourceKey),
        updatedAt = Value(updatedAt);
  static Insertable<SyncMetadataRow> custom({
    Expression<String>? resourceKey,
    Expression<String>? status,
    Expression<int>? cursor,
    Expression<DateTime>? lastSuccessAt,
    Expression<String>? lastError,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (resourceKey != null) 'resource_key': resourceKey,
      if (status != null) 'status': status,
      if (cursor != null) 'cursor': cursor,
      if (lastSuccessAt != null) 'last_success_at': lastSuccessAt,
      if (lastError != null) 'last_error': lastError,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncMetadataEntriesCompanion copyWith(
      {Value<String>? resourceKey,
      Value<String>? status,
      Value<int>? cursor,
      Value<DateTime?>? lastSuccessAt,
      Value<String?>? lastError,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return SyncMetadataEntriesCompanion(
      resourceKey: resourceKey ?? this.resourceKey,
      status: status ?? this.status,
      cursor: cursor ?? this.cursor,
      lastSuccessAt: lastSuccessAt ?? this.lastSuccessAt,
      lastError: lastError ?? this.lastError,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (resourceKey.present) {
      map['resource_key'] = Variable<String>(resourceKey.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (cursor.present) {
      map['cursor'] = Variable<int>(cursor.value);
    }
    if (lastSuccessAt.present) {
      map['last_success_at'] = Variable<DateTime>(lastSuccessAt.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncMetadataEntriesCompanion(')
          ..write('resourceKey: $resourceKey, ')
          ..write('status: $status, ')
          ..write('cursor: $cursor, ')
          ..write('lastSuccessAt: $lastSuccessAt, ')
          ..write('lastError: $lastError, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $PokemonsTable pokemons = $PokemonsTable(this);
  late final $ElementTypesTable elementTypes = $ElementTypesTable(this);
  late final $PokemonTypeLinksTable pokemonTypeLinks =
      $PokemonTypeLinksTable(this);
  late final $PokemonStatsTable pokemonStats = $PokemonStatsTable(this);
  late final $AbilitiesTable abilities = $AbilitiesTable(this);
  late final $PokemonAbilitiesTable pokemonAbilities =
      $PokemonAbilitiesTable(this);
  late final $MovesTable moves = $MovesTable(this);
  late final $PokemonMovesTable pokemonMoves = $PokemonMovesTable(this);
  late final $EvolutionsTable evolutions = $EvolutionsTable(this);
  late final $TypeEfficaciesTable typeEfficacies = $TypeEfficaciesTable(this);
  late final $FavoritesTable favorites = $FavoritesTable(this);
  late final $TriviaResultsTable triviaResults = $TriviaResultsTable(this);
  late final $TriviaAnswersTable triviaAnswers = $TriviaAnswersTable(this);
  late final $AchievementsTable achievements = $AchievementsTable(this);
  late final $UserPreferencesTable userPreferences =
      $UserPreferencesTable(this);
  late final $SyncMetadataEntriesTable syncMetadataEntries =
      $SyncMetadataEntriesTable(this);
  late final Index idxPokemonsName = Index(
      'idx_pokemons_name', 'CREATE INDEX idx_pokemons_name ON pokemons (name)');
  late final Index idxPokemonsDex = Index('idx_pokemons_dex',
      'CREATE INDEX idx_pokemons_dex ON pokemons (national_dex_number)');
  late final Index idxPokemonsGeneration = Index('idx_pokemons_generation',
      'CREATE INDEX idx_pokemons_generation ON pokemons (generation)');
  late final Index idxPokemonsTotal = Index('idx_pokemons_total',
      'CREATE INDEX idx_pokemons_total ON pokemons (base_stat_total)');
  late final Index idxPokemonsSpecies = Index('idx_pokemons_species',
      'CREATE INDEX idx_pokemons_species ON pokemons (species_id)');
  late final Index idxPokemonTypeLinksType = Index(
      'idx_pokemon_type_links_type',
      'CREATE INDEX idx_pokemon_type_links_type ON pokemon_type_links (type_id)');
  late final Index idxPokemonMovesPokemon = Index('idx_pokemon_moves_pokemon',
      'CREATE INDEX idx_pokemon_moves_pokemon ON pokemon_moves (pokemon_id)');
  late final Index idxEvolutionsChain = Index('idx_evolutions_chain',
      'CREATE INDEX idx_evolutions_chain ON evolutions (chain_id)');
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        pokemons,
        elementTypes,
        pokemonTypeLinks,
        pokemonStats,
        abilities,
        pokemonAbilities,
        moves,
        pokemonMoves,
        evolutions,
        typeEfficacies,
        favorites,
        triviaResults,
        triviaAnswers,
        achievements,
        userPreferences,
        syncMetadataEntries,
        idxPokemonsName,
        idxPokemonsDex,
        idxPokemonsGeneration,
        idxPokemonsTotal,
        idxPokemonsSpecies,
        idxPokemonTypeLinksType,
        idxPokemonMovesPokemon,
        idxEvolutionsChain
      ];
}

typedef $$PokemonsTableCreateCompanionBuilder = PokemonsCompanion Function({
  Value<int> id,
  required String name,
  required int nationalDexNumber,
  required int height,
  required int weight,
  required String spriteUrl,
  required String artworkUrl,
  required DateTime updatedAt,
  Value<int> speciesId,
  Value<bool> isDefault,
  Value<int> generation,
  Value<int> baseStatTotal,
  Value<String> eggGroups,
  Value<DateTime?> detailSyncedAt,
});
typedef $$PokemonsTableUpdateCompanionBuilder = PokemonsCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<int> nationalDexNumber,
  Value<int> height,
  Value<int> weight,
  Value<String> spriteUrl,
  Value<String> artworkUrl,
  Value<DateTime> updatedAt,
  Value<int> speciesId,
  Value<bool> isDefault,
  Value<int> generation,
  Value<int> baseStatTotal,
  Value<String> eggGroups,
  Value<DateTime?> detailSyncedAt,
});

class $$PokemonsTableFilterComposer
    extends Composer<_$AppDatabase, $PokemonsTable> {
  $$PokemonsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get nationalDexNumber => $composableBuilder(
      column: $table.nationalDexNumber,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get height => $composableBuilder(
      column: $table.height, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get weight => $composableBuilder(
      column: $table.weight, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get spriteUrl => $composableBuilder(
      column: $table.spriteUrl, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get artworkUrl => $composableBuilder(
      column: $table.artworkUrl, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get speciesId => $composableBuilder(
      column: $table.speciesId, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isDefault => $composableBuilder(
      column: $table.isDefault, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get generation => $composableBuilder(
      column: $table.generation, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get baseStatTotal => $composableBuilder(
      column: $table.baseStatTotal, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get eggGroups => $composableBuilder(
      column: $table.eggGroups, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get detailSyncedAt => $composableBuilder(
      column: $table.detailSyncedAt,
      builder: (column) => ColumnFilters(column));
}

class $$PokemonsTableOrderingComposer
    extends Composer<_$AppDatabase, $PokemonsTable> {
  $$PokemonsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get nationalDexNumber => $composableBuilder(
      column: $table.nationalDexNumber,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get height => $composableBuilder(
      column: $table.height, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get weight => $composableBuilder(
      column: $table.weight, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get spriteUrl => $composableBuilder(
      column: $table.spriteUrl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get artworkUrl => $composableBuilder(
      column: $table.artworkUrl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get speciesId => $composableBuilder(
      column: $table.speciesId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isDefault => $composableBuilder(
      column: $table.isDefault, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get generation => $composableBuilder(
      column: $table.generation, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get baseStatTotal => $composableBuilder(
      column: $table.baseStatTotal,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get eggGroups => $composableBuilder(
      column: $table.eggGroups, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get detailSyncedAt => $composableBuilder(
      column: $table.detailSyncedAt,
      builder: (column) => ColumnOrderings(column));
}

class $$PokemonsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PokemonsTable> {
  $$PokemonsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get nationalDexNumber => $composableBuilder(
      column: $table.nationalDexNumber, builder: (column) => column);

  GeneratedColumn<int> get height =>
      $composableBuilder(column: $table.height, builder: (column) => column);

  GeneratedColumn<int> get weight =>
      $composableBuilder(column: $table.weight, builder: (column) => column);

  GeneratedColumn<String> get spriteUrl =>
      $composableBuilder(column: $table.spriteUrl, builder: (column) => column);

  GeneratedColumn<String> get artworkUrl => $composableBuilder(
      column: $table.artworkUrl, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get speciesId =>
      $composableBuilder(column: $table.speciesId, builder: (column) => column);

  GeneratedColumn<bool> get isDefault =>
      $composableBuilder(column: $table.isDefault, builder: (column) => column);

  GeneratedColumn<int> get generation => $composableBuilder(
      column: $table.generation, builder: (column) => column);

  GeneratedColumn<int> get baseStatTotal => $composableBuilder(
      column: $table.baseStatTotal, builder: (column) => column);

  GeneratedColumn<String> get eggGroups =>
      $composableBuilder(column: $table.eggGroups, builder: (column) => column);

  GeneratedColumn<DateTime> get detailSyncedAt => $composableBuilder(
      column: $table.detailSyncedAt, builder: (column) => column);
}

class $$PokemonsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PokemonsTable,
    PokemonRow,
    $$PokemonsTableFilterComposer,
    $$PokemonsTableOrderingComposer,
    $$PokemonsTableAnnotationComposer,
    $$PokemonsTableCreateCompanionBuilder,
    $$PokemonsTableUpdateCompanionBuilder,
    (PokemonRow, BaseReferences<_$AppDatabase, $PokemonsTable, PokemonRow>),
    PokemonRow,
    PrefetchHooks Function()> {
  $$PokemonsTableTableManager(_$AppDatabase db, $PokemonsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PokemonsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PokemonsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PokemonsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> nationalDexNumber = const Value.absent(),
            Value<int> height = const Value.absent(),
            Value<int> weight = const Value.absent(),
            Value<String> spriteUrl = const Value.absent(),
            Value<String> artworkUrl = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> speciesId = const Value.absent(),
            Value<bool> isDefault = const Value.absent(),
            Value<int> generation = const Value.absent(),
            Value<int> baseStatTotal = const Value.absent(),
            Value<String> eggGroups = const Value.absent(),
            Value<DateTime?> detailSyncedAt = const Value.absent(),
          }) =>
              PokemonsCompanion(
            id: id,
            name: name,
            nationalDexNumber: nationalDexNumber,
            height: height,
            weight: weight,
            spriteUrl: spriteUrl,
            artworkUrl: artworkUrl,
            updatedAt: updatedAt,
            speciesId: speciesId,
            isDefault: isDefault,
            generation: generation,
            baseStatTotal: baseStatTotal,
            eggGroups: eggGroups,
            detailSyncedAt: detailSyncedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            required int nationalDexNumber,
            required int height,
            required int weight,
            required String spriteUrl,
            required String artworkUrl,
            required DateTime updatedAt,
            Value<int> speciesId = const Value.absent(),
            Value<bool> isDefault = const Value.absent(),
            Value<int> generation = const Value.absent(),
            Value<int> baseStatTotal = const Value.absent(),
            Value<String> eggGroups = const Value.absent(),
            Value<DateTime?> detailSyncedAt = const Value.absent(),
          }) =>
              PokemonsCompanion.insert(
            id: id,
            name: name,
            nationalDexNumber: nationalDexNumber,
            height: height,
            weight: weight,
            spriteUrl: spriteUrl,
            artworkUrl: artworkUrl,
            updatedAt: updatedAt,
            speciesId: speciesId,
            isDefault: isDefault,
            generation: generation,
            baseStatTotal: baseStatTotal,
            eggGroups: eggGroups,
            detailSyncedAt: detailSyncedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$PokemonsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PokemonsTable,
    PokemonRow,
    $$PokemonsTableFilterComposer,
    $$PokemonsTableOrderingComposer,
    $$PokemonsTableAnnotationComposer,
    $$PokemonsTableCreateCompanionBuilder,
    $$PokemonsTableUpdateCompanionBuilder,
    (PokemonRow, BaseReferences<_$AppDatabase, $PokemonsTable, PokemonRow>),
    PokemonRow,
    PrefetchHooks Function()>;
typedef $$ElementTypesTableCreateCompanionBuilder = ElementTypesCompanion
    Function({
  Value<int> id,
  required String name,
});
typedef $$ElementTypesTableUpdateCompanionBuilder = ElementTypesCompanion
    Function({
  Value<int> id,
  Value<String> name,
});

class $$ElementTypesTableFilterComposer
    extends Composer<_$AppDatabase, $ElementTypesTable> {
  $$ElementTypesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));
}

class $$ElementTypesTableOrderingComposer
    extends Composer<_$AppDatabase, $ElementTypesTable> {
  $$ElementTypesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));
}

class $$ElementTypesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ElementTypesTable> {
  $$ElementTypesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);
}

class $$ElementTypesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ElementTypesTable,
    ElementTypeRow,
    $$ElementTypesTableFilterComposer,
    $$ElementTypesTableOrderingComposer,
    $$ElementTypesTableAnnotationComposer,
    $$ElementTypesTableCreateCompanionBuilder,
    $$ElementTypesTableUpdateCompanionBuilder,
    (
      ElementTypeRow,
      BaseReferences<_$AppDatabase, $ElementTypesTable, ElementTypeRow>
    ),
    ElementTypeRow,
    PrefetchHooks Function()> {
  $$ElementTypesTableTableManager(_$AppDatabase db, $ElementTypesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ElementTypesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ElementTypesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ElementTypesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
          }) =>
              ElementTypesCompanion(
            id: id,
            name: name,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
          }) =>
              ElementTypesCompanion.insert(
            id: id,
            name: name,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ElementTypesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ElementTypesTable,
    ElementTypeRow,
    $$ElementTypesTableFilterComposer,
    $$ElementTypesTableOrderingComposer,
    $$ElementTypesTableAnnotationComposer,
    $$ElementTypesTableCreateCompanionBuilder,
    $$ElementTypesTableUpdateCompanionBuilder,
    (
      ElementTypeRow,
      BaseReferences<_$AppDatabase, $ElementTypesTable, ElementTypeRow>
    ),
    ElementTypeRow,
    PrefetchHooks Function()>;
typedef $$PokemonTypeLinksTableCreateCompanionBuilder
    = PokemonTypeLinksCompanion Function({
  required int pokemonId,
  required int typeId,
  required int slot,
  Value<int> rowid,
});
typedef $$PokemonTypeLinksTableUpdateCompanionBuilder
    = PokemonTypeLinksCompanion Function({
  Value<int> pokemonId,
  Value<int> typeId,
  Value<int> slot,
  Value<int> rowid,
});

class $$PokemonTypeLinksTableFilterComposer
    extends Composer<_$AppDatabase, $PokemonTypeLinksTable> {
  $$PokemonTypeLinksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get pokemonId => $composableBuilder(
      column: $table.pokemonId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get typeId => $composableBuilder(
      column: $table.typeId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get slot => $composableBuilder(
      column: $table.slot, builder: (column) => ColumnFilters(column));
}

class $$PokemonTypeLinksTableOrderingComposer
    extends Composer<_$AppDatabase, $PokemonTypeLinksTable> {
  $$PokemonTypeLinksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get pokemonId => $composableBuilder(
      column: $table.pokemonId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get typeId => $composableBuilder(
      column: $table.typeId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get slot => $composableBuilder(
      column: $table.slot, builder: (column) => ColumnOrderings(column));
}

class $$PokemonTypeLinksTableAnnotationComposer
    extends Composer<_$AppDatabase, $PokemonTypeLinksTable> {
  $$PokemonTypeLinksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get pokemonId =>
      $composableBuilder(column: $table.pokemonId, builder: (column) => column);

  GeneratedColumn<int> get typeId =>
      $composableBuilder(column: $table.typeId, builder: (column) => column);

  GeneratedColumn<int> get slot =>
      $composableBuilder(column: $table.slot, builder: (column) => column);
}

class $$PokemonTypeLinksTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PokemonTypeLinksTable,
    PokemonTypeLinkRow,
    $$PokemonTypeLinksTableFilterComposer,
    $$PokemonTypeLinksTableOrderingComposer,
    $$PokemonTypeLinksTableAnnotationComposer,
    $$PokemonTypeLinksTableCreateCompanionBuilder,
    $$PokemonTypeLinksTableUpdateCompanionBuilder,
    (
      PokemonTypeLinkRow,
      BaseReferences<_$AppDatabase, $PokemonTypeLinksTable, PokemonTypeLinkRow>
    ),
    PokemonTypeLinkRow,
    PrefetchHooks Function()> {
  $$PokemonTypeLinksTableTableManager(
      _$AppDatabase db, $PokemonTypeLinksTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PokemonTypeLinksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PokemonTypeLinksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PokemonTypeLinksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> pokemonId = const Value.absent(),
            Value<int> typeId = const Value.absent(),
            Value<int> slot = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PokemonTypeLinksCompanion(
            pokemonId: pokemonId,
            typeId: typeId,
            slot: slot,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required int pokemonId,
            required int typeId,
            required int slot,
            Value<int> rowid = const Value.absent(),
          }) =>
              PokemonTypeLinksCompanion.insert(
            pokemonId: pokemonId,
            typeId: typeId,
            slot: slot,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$PokemonTypeLinksTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PokemonTypeLinksTable,
    PokemonTypeLinkRow,
    $$PokemonTypeLinksTableFilterComposer,
    $$PokemonTypeLinksTableOrderingComposer,
    $$PokemonTypeLinksTableAnnotationComposer,
    $$PokemonTypeLinksTableCreateCompanionBuilder,
    $$PokemonTypeLinksTableUpdateCompanionBuilder,
    (
      PokemonTypeLinkRow,
      BaseReferences<_$AppDatabase, $PokemonTypeLinksTable, PokemonTypeLinkRow>
    ),
    PokemonTypeLinkRow,
    PrefetchHooks Function()>;
typedef $$PokemonStatsTableCreateCompanionBuilder = PokemonStatsCompanion
    Function({
  required int pokemonId,
  required String statName,
  required int baseStat,
  Value<int> rowid,
});
typedef $$PokemonStatsTableUpdateCompanionBuilder = PokemonStatsCompanion
    Function({
  Value<int> pokemonId,
  Value<String> statName,
  Value<int> baseStat,
  Value<int> rowid,
});

class $$PokemonStatsTableFilterComposer
    extends Composer<_$AppDatabase, $PokemonStatsTable> {
  $$PokemonStatsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get pokemonId => $composableBuilder(
      column: $table.pokemonId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get statName => $composableBuilder(
      column: $table.statName, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get baseStat => $composableBuilder(
      column: $table.baseStat, builder: (column) => ColumnFilters(column));
}

class $$PokemonStatsTableOrderingComposer
    extends Composer<_$AppDatabase, $PokemonStatsTable> {
  $$PokemonStatsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get pokemonId => $composableBuilder(
      column: $table.pokemonId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get statName => $composableBuilder(
      column: $table.statName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get baseStat => $composableBuilder(
      column: $table.baseStat, builder: (column) => ColumnOrderings(column));
}

class $$PokemonStatsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PokemonStatsTable> {
  $$PokemonStatsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get pokemonId =>
      $composableBuilder(column: $table.pokemonId, builder: (column) => column);

  GeneratedColumn<String> get statName =>
      $composableBuilder(column: $table.statName, builder: (column) => column);

  GeneratedColumn<int> get baseStat =>
      $composableBuilder(column: $table.baseStat, builder: (column) => column);
}

class $$PokemonStatsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PokemonStatsTable,
    PokemonStatRow,
    $$PokemonStatsTableFilterComposer,
    $$PokemonStatsTableOrderingComposer,
    $$PokemonStatsTableAnnotationComposer,
    $$PokemonStatsTableCreateCompanionBuilder,
    $$PokemonStatsTableUpdateCompanionBuilder,
    (
      PokemonStatRow,
      BaseReferences<_$AppDatabase, $PokemonStatsTable, PokemonStatRow>
    ),
    PokemonStatRow,
    PrefetchHooks Function()> {
  $$PokemonStatsTableTableManager(_$AppDatabase db, $PokemonStatsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PokemonStatsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PokemonStatsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PokemonStatsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> pokemonId = const Value.absent(),
            Value<String> statName = const Value.absent(),
            Value<int> baseStat = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PokemonStatsCompanion(
            pokemonId: pokemonId,
            statName: statName,
            baseStat: baseStat,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required int pokemonId,
            required String statName,
            required int baseStat,
            Value<int> rowid = const Value.absent(),
          }) =>
              PokemonStatsCompanion.insert(
            pokemonId: pokemonId,
            statName: statName,
            baseStat: baseStat,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$PokemonStatsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PokemonStatsTable,
    PokemonStatRow,
    $$PokemonStatsTableFilterComposer,
    $$PokemonStatsTableOrderingComposer,
    $$PokemonStatsTableAnnotationComposer,
    $$PokemonStatsTableCreateCompanionBuilder,
    $$PokemonStatsTableUpdateCompanionBuilder,
    (
      PokemonStatRow,
      BaseReferences<_$AppDatabase, $PokemonStatsTable, PokemonStatRow>
    ),
    PokemonStatRow,
    PrefetchHooks Function()>;
typedef $$AbilitiesTableCreateCompanionBuilder = AbilitiesCompanion Function({
  Value<int> id,
  required String name,
  Value<String> effectSummary,
});
typedef $$AbilitiesTableUpdateCompanionBuilder = AbilitiesCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> effectSummary,
});

class $$AbilitiesTableFilterComposer
    extends Composer<_$AppDatabase, $AbilitiesTable> {
  $$AbilitiesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get effectSummary => $composableBuilder(
      column: $table.effectSummary, builder: (column) => ColumnFilters(column));
}

class $$AbilitiesTableOrderingComposer
    extends Composer<_$AppDatabase, $AbilitiesTable> {
  $$AbilitiesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get effectSummary => $composableBuilder(
      column: $table.effectSummary,
      builder: (column) => ColumnOrderings(column));
}

class $$AbilitiesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AbilitiesTable> {
  $$AbilitiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get effectSummary => $composableBuilder(
      column: $table.effectSummary, builder: (column) => column);
}

class $$AbilitiesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AbilitiesTable,
    AbilityRow,
    $$AbilitiesTableFilterComposer,
    $$AbilitiesTableOrderingComposer,
    $$AbilitiesTableAnnotationComposer,
    $$AbilitiesTableCreateCompanionBuilder,
    $$AbilitiesTableUpdateCompanionBuilder,
    (AbilityRow, BaseReferences<_$AppDatabase, $AbilitiesTable, AbilityRow>),
    AbilityRow,
    PrefetchHooks Function()> {
  $$AbilitiesTableTableManager(_$AppDatabase db, $AbilitiesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AbilitiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AbilitiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AbilitiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> effectSummary = const Value.absent(),
          }) =>
              AbilitiesCompanion(
            id: id,
            name: name,
            effectSummary: effectSummary,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            Value<String> effectSummary = const Value.absent(),
          }) =>
              AbilitiesCompanion.insert(
            id: id,
            name: name,
            effectSummary: effectSummary,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AbilitiesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AbilitiesTable,
    AbilityRow,
    $$AbilitiesTableFilterComposer,
    $$AbilitiesTableOrderingComposer,
    $$AbilitiesTableAnnotationComposer,
    $$AbilitiesTableCreateCompanionBuilder,
    $$AbilitiesTableUpdateCompanionBuilder,
    (AbilityRow, BaseReferences<_$AppDatabase, $AbilitiesTable, AbilityRow>),
    AbilityRow,
    PrefetchHooks Function()>;
typedef $$PokemonAbilitiesTableCreateCompanionBuilder
    = PokemonAbilitiesCompanion Function({
  required int pokemonId,
  required int slot,
  required int abilityId,
  Value<bool> isHidden,
  Value<int> rowid,
});
typedef $$PokemonAbilitiesTableUpdateCompanionBuilder
    = PokemonAbilitiesCompanion Function({
  Value<int> pokemonId,
  Value<int> slot,
  Value<int> abilityId,
  Value<bool> isHidden,
  Value<int> rowid,
});

class $$PokemonAbilitiesTableFilterComposer
    extends Composer<_$AppDatabase, $PokemonAbilitiesTable> {
  $$PokemonAbilitiesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get pokemonId => $composableBuilder(
      column: $table.pokemonId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get slot => $composableBuilder(
      column: $table.slot, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get abilityId => $composableBuilder(
      column: $table.abilityId, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isHidden => $composableBuilder(
      column: $table.isHidden, builder: (column) => ColumnFilters(column));
}

class $$PokemonAbilitiesTableOrderingComposer
    extends Composer<_$AppDatabase, $PokemonAbilitiesTable> {
  $$PokemonAbilitiesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get pokemonId => $composableBuilder(
      column: $table.pokemonId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get slot => $composableBuilder(
      column: $table.slot, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get abilityId => $composableBuilder(
      column: $table.abilityId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isHidden => $composableBuilder(
      column: $table.isHidden, builder: (column) => ColumnOrderings(column));
}

class $$PokemonAbilitiesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PokemonAbilitiesTable> {
  $$PokemonAbilitiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get pokemonId =>
      $composableBuilder(column: $table.pokemonId, builder: (column) => column);

  GeneratedColumn<int> get slot =>
      $composableBuilder(column: $table.slot, builder: (column) => column);

  GeneratedColumn<int> get abilityId =>
      $composableBuilder(column: $table.abilityId, builder: (column) => column);

  GeneratedColumn<bool> get isHidden =>
      $composableBuilder(column: $table.isHidden, builder: (column) => column);
}

class $$PokemonAbilitiesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PokemonAbilitiesTable,
    PokemonAbilityRow,
    $$PokemonAbilitiesTableFilterComposer,
    $$PokemonAbilitiesTableOrderingComposer,
    $$PokemonAbilitiesTableAnnotationComposer,
    $$PokemonAbilitiesTableCreateCompanionBuilder,
    $$PokemonAbilitiesTableUpdateCompanionBuilder,
    (
      PokemonAbilityRow,
      BaseReferences<_$AppDatabase, $PokemonAbilitiesTable, PokemonAbilityRow>
    ),
    PokemonAbilityRow,
    PrefetchHooks Function()> {
  $$PokemonAbilitiesTableTableManager(
      _$AppDatabase db, $PokemonAbilitiesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PokemonAbilitiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PokemonAbilitiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PokemonAbilitiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> pokemonId = const Value.absent(),
            Value<int> slot = const Value.absent(),
            Value<int> abilityId = const Value.absent(),
            Value<bool> isHidden = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PokemonAbilitiesCompanion(
            pokemonId: pokemonId,
            slot: slot,
            abilityId: abilityId,
            isHidden: isHidden,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required int pokemonId,
            required int slot,
            required int abilityId,
            Value<bool> isHidden = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PokemonAbilitiesCompanion.insert(
            pokemonId: pokemonId,
            slot: slot,
            abilityId: abilityId,
            isHidden: isHidden,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$PokemonAbilitiesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PokemonAbilitiesTable,
    PokemonAbilityRow,
    $$PokemonAbilitiesTableFilterComposer,
    $$PokemonAbilitiesTableOrderingComposer,
    $$PokemonAbilitiesTableAnnotationComposer,
    $$PokemonAbilitiesTableCreateCompanionBuilder,
    $$PokemonAbilitiesTableUpdateCompanionBuilder,
    (
      PokemonAbilityRow,
      BaseReferences<_$AppDatabase, $PokemonAbilitiesTable, PokemonAbilityRow>
    ),
    PokemonAbilityRow,
    PrefetchHooks Function()>;
typedef $$MovesTableCreateCompanionBuilder = MovesCompanion Function({
  Value<int> id,
  required String name,
});
typedef $$MovesTableUpdateCompanionBuilder = MovesCompanion Function({
  Value<int> id,
  Value<String> name,
});

class $$MovesTableFilterComposer extends Composer<_$AppDatabase, $MovesTable> {
  $$MovesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));
}

class $$MovesTableOrderingComposer
    extends Composer<_$AppDatabase, $MovesTable> {
  $$MovesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));
}

class $$MovesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MovesTable> {
  $$MovesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);
}

class $$MovesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $MovesTable,
    MoveRow,
    $$MovesTableFilterComposer,
    $$MovesTableOrderingComposer,
    $$MovesTableAnnotationComposer,
    $$MovesTableCreateCompanionBuilder,
    $$MovesTableUpdateCompanionBuilder,
    (MoveRow, BaseReferences<_$AppDatabase, $MovesTable, MoveRow>),
    MoveRow,
    PrefetchHooks Function()> {
  $$MovesTableTableManager(_$AppDatabase db, $MovesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MovesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MovesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MovesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
          }) =>
              MovesCompanion(
            id: id,
            name: name,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
          }) =>
              MovesCompanion.insert(
            id: id,
            name: name,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$MovesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $MovesTable,
    MoveRow,
    $$MovesTableFilterComposer,
    $$MovesTableOrderingComposer,
    $$MovesTableAnnotationComposer,
    $$MovesTableCreateCompanionBuilder,
    $$MovesTableUpdateCompanionBuilder,
    (MoveRow, BaseReferences<_$AppDatabase, $MovesTable, MoveRow>),
    MoveRow,
    PrefetchHooks Function()>;
typedef $$PokemonMovesTableCreateCompanionBuilder = PokemonMovesCompanion
    Function({
  required int pokemonId,
  required int moveId,
  required String versionGroup,
  required String learnMethod,
  Value<int> levelLearned,
  Value<int> rowid,
});
typedef $$PokemonMovesTableUpdateCompanionBuilder = PokemonMovesCompanion
    Function({
  Value<int> pokemonId,
  Value<int> moveId,
  Value<String> versionGroup,
  Value<String> learnMethod,
  Value<int> levelLearned,
  Value<int> rowid,
});

class $$PokemonMovesTableFilterComposer
    extends Composer<_$AppDatabase, $PokemonMovesTable> {
  $$PokemonMovesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get pokemonId => $composableBuilder(
      column: $table.pokemonId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get moveId => $composableBuilder(
      column: $table.moveId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get versionGroup => $composableBuilder(
      column: $table.versionGroup, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get learnMethod => $composableBuilder(
      column: $table.learnMethod, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get levelLearned => $composableBuilder(
      column: $table.levelLearned, builder: (column) => ColumnFilters(column));
}

class $$PokemonMovesTableOrderingComposer
    extends Composer<_$AppDatabase, $PokemonMovesTable> {
  $$PokemonMovesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get pokemonId => $composableBuilder(
      column: $table.pokemonId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get moveId => $composableBuilder(
      column: $table.moveId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get versionGroup => $composableBuilder(
      column: $table.versionGroup,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get learnMethod => $composableBuilder(
      column: $table.learnMethod, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get levelLearned => $composableBuilder(
      column: $table.levelLearned,
      builder: (column) => ColumnOrderings(column));
}

class $$PokemonMovesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PokemonMovesTable> {
  $$PokemonMovesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get pokemonId =>
      $composableBuilder(column: $table.pokemonId, builder: (column) => column);

  GeneratedColumn<int> get moveId =>
      $composableBuilder(column: $table.moveId, builder: (column) => column);

  GeneratedColumn<String> get versionGroup => $composableBuilder(
      column: $table.versionGroup, builder: (column) => column);

  GeneratedColumn<String> get learnMethod => $composableBuilder(
      column: $table.learnMethod, builder: (column) => column);

  GeneratedColumn<int> get levelLearned => $composableBuilder(
      column: $table.levelLearned, builder: (column) => column);
}

class $$PokemonMovesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PokemonMovesTable,
    PokemonMoveRow,
    $$PokemonMovesTableFilterComposer,
    $$PokemonMovesTableOrderingComposer,
    $$PokemonMovesTableAnnotationComposer,
    $$PokemonMovesTableCreateCompanionBuilder,
    $$PokemonMovesTableUpdateCompanionBuilder,
    (
      PokemonMoveRow,
      BaseReferences<_$AppDatabase, $PokemonMovesTable, PokemonMoveRow>
    ),
    PokemonMoveRow,
    PrefetchHooks Function()> {
  $$PokemonMovesTableTableManager(_$AppDatabase db, $PokemonMovesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PokemonMovesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PokemonMovesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PokemonMovesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> pokemonId = const Value.absent(),
            Value<int> moveId = const Value.absent(),
            Value<String> versionGroup = const Value.absent(),
            Value<String> learnMethod = const Value.absent(),
            Value<int> levelLearned = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PokemonMovesCompanion(
            pokemonId: pokemonId,
            moveId: moveId,
            versionGroup: versionGroup,
            learnMethod: learnMethod,
            levelLearned: levelLearned,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required int pokemonId,
            required int moveId,
            required String versionGroup,
            required String learnMethod,
            Value<int> levelLearned = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PokemonMovesCompanion.insert(
            pokemonId: pokemonId,
            moveId: moveId,
            versionGroup: versionGroup,
            learnMethod: learnMethod,
            levelLearned: levelLearned,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$PokemonMovesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PokemonMovesTable,
    PokemonMoveRow,
    $$PokemonMovesTableFilterComposer,
    $$PokemonMovesTableOrderingComposer,
    $$PokemonMovesTableAnnotationComposer,
    $$PokemonMovesTableCreateCompanionBuilder,
    $$PokemonMovesTableUpdateCompanionBuilder,
    (
      PokemonMoveRow,
      BaseReferences<_$AppDatabase, $PokemonMovesTable, PokemonMoveRow>
    ),
    PokemonMoveRow,
    PrefetchHooks Function()>;
typedef $$EvolutionsTableCreateCompanionBuilder = EvolutionsCompanion Function({
  required int chainId,
  required int fromId,
  required int toId,
  required String fromName,
  required String toName,
  Value<String> evolutionTrigger,
  Value<int?> minLevel,
  Value<int?> minHappiness,
  Value<String> timeOfDay,
  Value<int> rowid,
});
typedef $$EvolutionsTableUpdateCompanionBuilder = EvolutionsCompanion Function({
  Value<int> chainId,
  Value<int> fromId,
  Value<int> toId,
  Value<String> fromName,
  Value<String> toName,
  Value<String> evolutionTrigger,
  Value<int?> minLevel,
  Value<int?> minHappiness,
  Value<String> timeOfDay,
  Value<int> rowid,
});

class $$EvolutionsTableFilterComposer
    extends Composer<_$AppDatabase, $EvolutionsTable> {
  $$EvolutionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get chainId => $composableBuilder(
      column: $table.chainId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get fromId => $composableBuilder(
      column: $table.fromId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get toId => $composableBuilder(
      column: $table.toId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fromName => $composableBuilder(
      column: $table.fromName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get toName => $composableBuilder(
      column: $table.toName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get evolutionTrigger => $composableBuilder(
      column: $table.evolutionTrigger,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get minLevel => $composableBuilder(
      column: $table.minLevel, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get minHappiness => $composableBuilder(
      column: $table.minHappiness, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get timeOfDay => $composableBuilder(
      column: $table.timeOfDay, builder: (column) => ColumnFilters(column));
}

class $$EvolutionsTableOrderingComposer
    extends Composer<_$AppDatabase, $EvolutionsTable> {
  $$EvolutionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get chainId => $composableBuilder(
      column: $table.chainId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get fromId => $composableBuilder(
      column: $table.fromId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get toId => $composableBuilder(
      column: $table.toId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fromName => $composableBuilder(
      column: $table.fromName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get toName => $composableBuilder(
      column: $table.toName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get evolutionTrigger => $composableBuilder(
      column: $table.evolutionTrigger,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get minLevel => $composableBuilder(
      column: $table.minLevel, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get minHappiness => $composableBuilder(
      column: $table.minHappiness,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get timeOfDay => $composableBuilder(
      column: $table.timeOfDay, builder: (column) => ColumnOrderings(column));
}

class $$EvolutionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EvolutionsTable> {
  $$EvolutionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get chainId =>
      $composableBuilder(column: $table.chainId, builder: (column) => column);

  GeneratedColumn<int> get fromId =>
      $composableBuilder(column: $table.fromId, builder: (column) => column);

  GeneratedColumn<int> get toId =>
      $composableBuilder(column: $table.toId, builder: (column) => column);

  GeneratedColumn<String> get fromName =>
      $composableBuilder(column: $table.fromName, builder: (column) => column);

  GeneratedColumn<String> get toName =>
      $composableBuilder(column: $table.toName, builder: (column) => column);

  GeneratedColumn<String> get evolutionTrigger => $composableBuilder(
      column: $table.evolutionTrigger, builder: (column) => column);

  GeneratedColumn<int> get minLevel =>
      $composableBuilder(column: $table.minLevel, builder: (column) => column);

  GeneratedColumn<int> get minHappiness => $composableBuilder(
      column: $table.minHappiness, builder: (column) => column);

  GeneratedColumn<String> get timeOfDay =>
      $composableBuilder(column: $table.timeOfDay, builder: (column) => column);
}

class $$EvolutionsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $EvolutionsTable,
    EvolutionRow,
    $$EvolutionsTableFilterComposer,
    $$EvolutionsTableOrderingComposer,
    $$EvolutionsTableAnnotationComposer,
    $$EvolutionsTableCreateCompanionBuilder,
    $$EvolutionsTableUpdateCompanionBuilder,
    (
      EvolutionRow,
      BaseReferences<_$AppDatabase, $EvolutionsTable, EvolutionRow>
    ),
    EvolutionRow,
    PrefetchHooks Function()> {
  $$EvolutionsTableTableManager(_$AppDatabase db, $EvolutionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EvolutionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EvolutionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EvolutionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> chainId = const Value.absent(),
            Value<int> fromId = const Value.absent(),
            Value<int> toId = const Value.absent(),
            Value<String> fromName = const Value.absent(),
            Value<String> toName = const Value.absent(),
            Value<String> evolutionTrigger = const Value.absent(),
            Value<int?> minLevel = const Value.absent(),
            Value<int?> minHappiness = const Value.absent(),
            Value<String> timeOfDay = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              EvolutionsCompanion(
            chainId: chainId,
            fromId: fromId,
            toId: toId,
            fromName: fromName,
            toName: toName,
            evolutionTrigger: evolutionTrigger,
            minLevel: minLevel,
            minHappiness: minHappiness,
            timeOfDay: timeOfDay,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required int chainId,
            required int fromId,
            required int toId,
            required String fromName,
            required String toName,
            Value<String> evolutionTrigger = const Value.absent(),
            Value<int?> minLevel = const Value.absent(),
            Value<int?> minHappiness = const Value.absent(),
            Value<String> timeOfDay = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              EvolutionsCompanion.insert(
            chainId: chainId,
            fromId: fromId,
            toId: toId,
            fromName: fromName,
            toName: toName,
            evolutionTrigger: evolutionTrigger,
            minLevel: minLevel,
            minHappiness: minHappiness,
            timeOfDay: timeOfDay,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$EvolutionsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $EvolutionsTable,
    EvolutionRow,
    $$EvolutionsTableFilterComposer,
    $$EvolutionsTableOrderingComposer,
    $$EvolutionsTableAnnotationComposer,
    $$EvolutionsTableCreateCompanionBuilder,
    $$EvolutionsTableUpdateCompanionBuilder,
    (
      EvolutionRow,
      BaseReferences<_$AppDatabase, $EvolutionsTable, EvolutionRow>
    ),
    EvolutionRow,
    PrefetchHooks Function()>;
typedef $$TypeEfficaciesTableCreateCompanionBuilder = TypeEfficaciesCompanion
    Function({
  required int attackTypeId,
  required int defenseTypeId,
  required int damagePercent,
  Value<int> rowid,
});
typedef $$TypeEfficaciesTableUpdateCompanionBuilder = TypeEfficaciesCompanion
    Function({
  Value<int> attackTypeId,
  Value<int> defenseTypeId,
  Value<int> damagePercent,
  Value<int> rowid,
});

class $$TypeEfficaciesTableFilterComposer
    extends Composer<_$AppDatabase, $TypeEfficaciesTable> {
  $$TypeEfficaciesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get attackTypeId => $composableBuilder(
      column: $table.attackTypeId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get defenseTypeId => $composableBuilder(
      column: $table.defenseTypeId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get damagePercent => $composableBuilder(
      column: $table.damagePercent, builder: (column) => ColumnFilters(column));
}

class $$TypeEfficaciesTableOrderingComposer
    extends Composer<_$AppDatabase, $TypeEfficaciesTable> {
  $$TypeEfficaciesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get attackTypeId => $composableBuilder(
      column: $table.attackTypeId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get defenseTypeId => $composableBuilder(
      column: $table.defenseTypeId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get damagePercent => $composableBuilder(
      column: $table.damagePercent,
      builder: (column) => ColumnOrderings(column));
}

class $$TypeEfficaciesTableAnnotationComposer
    extends Composer<_$AppDatabase, $TypeEfficaciesTable> {
  $$TypeEfficaciesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get attackTypeId => $composableBuilder(
      column: $table.attackTypeId, builder: (column) => column);

  GeneratedColumn<int> get defenseTypeId => $composableBuilder(
      column: $table.defenseTypeId, builder: (column) => column);

  GeneratedColumn<int> get damagePercent => $composableBuilder(
      column: $table.damagePercent, builder: (column) => column);
}

class $$TypeEfficaciesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $TypeEfficaciesTable,
    TypeEfficacyRow,
    $$TypeEfficaciesTableFilterComposer,
    $$TypeEfficaciesTableOrderingComposer,
    $$TypeEfficaciesTableAnnotationComposer,
    $$TypeEfficaciesTableCreateCompanionBuilder,
    $$TypeEfficaciesTableUpdateCompanionBuilder,
    (
      TypeEfficacyRow,
      BaseReferences<_$AppDatabase, $TypeEfficaciesTable, TypeEfficacyRow>
    ),
    TypeEfficacyRow,
    PrefetchHooks Function()> {
  $$TypeEfficaciesTableTableManager(
      _$AppDatabase db, $TypeEfficaciesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TypeEfficaciesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TypeEfficaciesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TypeEfficaciesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> attackTypeId = const Value.absent(),
            Value<int> defenseTypeId = const Value.absent(),
            Value<int> damagePercent = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              TypeEfficaciesCompanion(
            attackTypeId: attackTypeId,
            defenseTypeId: defenseTypeId,
            damagePercent: damagePercent,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required int attackTypeId,
            required int defenseTypeId,
            required int damagePercent,
            Value<int> rowid = const Value.absent(),
          }) =>
              TypeEfficaciesCompanion.insert(
            attackTypeId: attackTypeId,
            defenseTypeId: defenseTypeId,
            damagePercent: damagePercent,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$TypeEfficaciesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $TypeEfficaciesTable,
    TypeEfficacyRow,
    $$TypeEfficaciesTableFilterComposer,
    $$TypeEfficaciesTableOrderingComposer,
    $$TypeEfficaciesTableAnnotationComposer,
    $$TypeEfficaciesTableCreateCompanionBuilder,
    $$TypeEfficaciesTableUpdateCompanionBuilder,
    (
      TypeEfficacyRow,
      BaseReferences<_$AppDatabase, $TypeEfficaciesTable, TypeEfficacyRow>
    ),
    TypeEfficacyRow,
    PrefetchHooks Function()>;
typedef $$FavoritesTableCreateCompanionBuilder = FavoritesCompanion Function({
  Value<int> pokemonId,
  Value<DateTime> createdAt,
});
typedef $$FavoritesTableUpdateCompanionBuilder = FavoritesCompanion Function({
  Value<int> pokemonId,
  Value<DateTime> createdAt,
});

class $$FavoritesTableFilterComposer
    extends Composer<_$AppDatabase, $FavoritesTable> {
  $$FavoritesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get pokemonId => $composableBuilder(
      column: $table.pokemonId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$FavoritesTableOrderingComposer
    extends Composer<_$AppDatabase, $FavoritesTable> {
  $$FavoritesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get pokemonId => $composableBuilder(
      column: $table.pokemonId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$FavoritesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FavoritesTable> {
  $$FavoritesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get pokemonId =>
      $composableBuilder(column: $table.pokemonId, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$FavoritesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $FavoritesTable,
    FavoriteRow,
    $$FavoritesTableFilterComposer,
    $$FavoritesTableOrderingComposer,
    $$FavoritesTableAnnotationComposer,
    $$FavoritesTableCreateCompanionBuilder,
    $$FavoritesTableUpdateCompanionBuilder,
    (FavoriteRow, BaseReferences<_$AppDatabase, $FavoritesTable, FavoriteRow>),
    FavoriteRow,
    PrefetchHooks Function()> {
  $$FavoritesTableTableManager(_$AppDatabase db, $FavoritesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FavoritesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FavoritesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FavoritesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> pokemonId = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              FavoritesCompanion(
            pokemonId: pokemonId,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> pokemonId = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              FavoritesCompanion.insert(
            pokemonId: pokemonId,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$FavoritesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $FavoritesTable,
    FavoriteRow,
    $$FavoritesTableFilterComposer,
    $$FavoritesTableOrderingComposer,
    $$FavoritesTableAnnotationComposer,
    $$FavoritesTableCreateCompanionBuilder,
    $$FavoritesTableUpdateCompanionBuilder,
    (FavoriteRow, BaseReferences<_$AppDatabase, $FavoritesTable, FavoriteRow>),
    FavoriteRow,
    PrefetchHooks Function()>;
typedef $$TriviaResultsTableCreateCompanionBuilder = TriviaResultsCompanion
    Function({
  Value<int> id,
  required int score,
  required int correctAnswers,
  required int totalQuestions,
  required DateTime playedAt,
});
typedef $$TriviaResultsTableUpdateCompanionBuilder = TriviaResultsCompanion
    Function({
  Value<int> id,
  Value<int> score,
  Value<int> correctAnswers,
  Value<int> totalQuestions,
  Value<DateTime> playedAt,
});

class $$TriviaResultsTableFilterComposer
    extends Composer<_$AppDatabase, $TriviaResultsTable> {
  $$TriviaResultsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get score => $composableBuilder(
      column: $table.score, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get correctAnswers => $composableBuilder(
      column: $table.correctAnswers,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get totalQuestions => $composableBuilder(
      column: $table.totalQuestions,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get playedAt => $composableBuilder(
      column: $table.playedAt, builder: (column) => ColumnFilters(column));
}

class $$TriviaResultsTableOrderingComposer
    extends Composer<_$AppDatabase, $TriviaResultsTable> {
  $$TriviaResultsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get score => $composableBuilder(
      column: $table.score, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get correctAnswers => $composableBuilder(
      column: $table.correctAnswers,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get totalQuestions => $composableBuilder(
      column: $table.totalQuestions,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get playedAt => $composableBuilder(
      column: $table.playedAt, builder: (column) => ColumnOrderings(column));
}

class $$TriviaResultsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TriviaResultsTable> {
  $$TriviaResultsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get score =>
      $composableBuilder(column: $table.score, builder: (column) => column);

  GeneratedColumn<int> get correctAnswers => $composableBuilder(
      column: $table.correctAnswers, builder: (column) => column);

  GeneratedColumn<int> get totalQuestions => $composableBuilder(
      column: $table.totalQuestions, builder: (column) => column);

  GeneratedColumn<DateTime> get playedAt =>
      $composableBuilder(column: $table.playedAt, builder: (column) => column);
}

class $$TriviaResultsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $TriviaResultsTable,
    TriviaResultRow,
    $$TriviaResultsTableFilterComposer,
    $$TriviaResultsTableOrderingComposer,
    $$TriviaResultsTableAnnotationComposer,
    $$TriviaResultsTableCreateCompanionBuilder,
    $$TriviaResultsTableUpdateCompanionBuilder,
    (
      TriviaResultRow,
      BaseReferences<_$AppDatabase, $TriviaResultsTable, TriviaResultRow>
    ),
    TriviaResultRow,
    PrefetchHooks Function()> {
  $$TriviaResultsTableTableManager(_$AppDatabase db, $TriviaResultsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TriviaResultsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TriviaResultsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TriviaResultsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> score = const Value.absent(),
            Value<int> correctAnswers = const Value.absent(),
            Value<int> totalQuestions = const Value.absent(),
            Value<DateTime> playedAt = const Value.absent(),
          }) =>
              TriviaResultsCompanion(
            id: id,
            score: score,
            correctAnswers: correctAnswers,
            totalQuestions: totalQuestions,
            playedAt: playedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int score,
            required int correctAnswers,
            required int totalQuestions,
            required DateTime playedAt,
          }) =>
              TriviaResultsCompanion.insert(
            id: id,
            score: score,
            correctAnswers: correctAnswers,
            totalQuestions: totalQuestions,
            playedAt: playedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$TriviaResultsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $TriviaResultsTable,
    TriviaResultRow,
    $$TriviaResultsTableFilterComposer,
    $$TriviaResultsTableOrderingComposer,
    $$TriviaResultsTableAnnotationComposer,
    $$TriviaResultsTableCreateCompanionBuilder,
    $$TriviaResultsTableUpdateCompanionBuilder,
    (
      TriviaResultRow,
      BaseReferences<_$AppDatabase, $TriviaResultsTable, TriviaResultRow>
    ),
    TriviaResultRow,
    PrefetchHooks Function()>;
typedef $$TriviaAnswersTableCreateCompanionBuilder = TriviaAnswersCompanion
    Function({
  Value<int> id,
  required int resultId,
  required int pokemonId,
  required bool correct,
  required int elapsedMs,
});
typedef $$TriviaAnswersTableUpdateCompanionBuilder = TriviaAnswersCompanion
    Function({
  Value<int> id,
  Value<int> resultId,
  Value<int> pokemonId,
  Value<bool> correct,
  Value<int> elapsedMs,
});

class $$TriviaAnswersTableFilterComposer
    extends Composer<_$AppDatabase, $TriviaAnswersTable> {
  $$TriviaAnswersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get resultId => $composableBuilder(
      column: $table.resultId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get pokemonId => $composableBuilder(
      column: $table.pokemonId, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get correct => $composableBuilder(
      column: $table.correct, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get elapsedMs => $composableBuilder(
      column: $table.elapsedMs, builder: (column) => ColumnFilters(column));
}

class $$TriviaAnswersTableOrderingComposer
    extends Composer<_$AppDatabase, $TriviaAnswersTable> {
  $$TriviaAnswersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get resultId => $composableBuilder(
      column: $table.resultId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get pokemonId => $composableBuilder(
      column: $table.pokemonId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get correct => $composableBuilder(
      column: $table.correct, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get elapsedMs => $composableBuilder(
      column: $table.elapsedMs, builder: (column) => ColumnOrderings(column));
}

class $$TriviaAnswersTableAnnotationComposer
    extends Composer<_$AppDatabase, $TriviaAnswersTable> {
  $$TriviaAnswersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get resultId =>
      $composableBuilder(column: $table.resultId, builder: (column) => column);

  GeneratedColumn<int> get pokemonId =>
      $composableBuilder(column: $table.pokemonId, builder: (column) => column);

  GeneratedColumn<bool> get correct =>
      $composableBuilder(column: $table.correct, builder: (column) => column);

  GeneratedColumn<int> get elapsedMs =>
      $composableBuilder(column: $table.elapsedMs, builder: (column) => column);
}

class $$TriviaAnswersTableTableManager extends RootTableManager<
    _$AppDatabase,
    $TriviaAnswersTable,
    TriviaAnswerRow,
    $$TriviaAnswersTableFilterComposer,
    $$TriviaAnswersTableOrderingComposer,
    $$TriviaAnswersTableAnnotationComposer,
    $$TriviaAnswersTableCreateCompanionBuilder,
    $$TriviaAnswersTableUpdateCompanionBuilder,
    (
      TriviaAnswerRow,
      BaseReferences<_$AppDatabase, $TriviaAnswersTable, TriviaAnswerRow>
    ),
    TriviaAnswerRow,
    PrefetchHooks Function()> {
  $$TriviaAnswersTableTableManager(_$AppDatabase db, $TriviaAnswersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TriviaAnswersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TriviaAnswersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TriviaAnswersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> resultId = const Value.absent(),
            Value<int> pokemonId = const Value.absent(),
            Value<bool> correct = const Value.absent(),
            Value<int> elapsedMs = const Value.absent(),
          }) =>
              TriviaAnswersCompanion(
            id: id,
            resultId: resultId,
            pokemonId: pokemonId,
            correct: correct,
            elapsedMs: elapsedMs,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int resultId,
            required int pokemonId,
            required bool correct,
            required int elapsedMs,
          }) =>
              TriviaAnswersCompanion.insert(
            id: id,
            resultId: resultId,
            pokemonId: pokemonId,
            correct: correct,
            elapsedMs: elapsedMs,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$TriviaAnswersTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $TriviaAnswersTable,
    TriviaAnswerRow,
    $$TriviaAnswersTableFilterComposer,
    $$TriviaAnswersTableOrderingComposer,
    $$TriviaAnswersTableAnnotationComposer,
    $$TriviaAnswersTableCreateCompanionBuilder,
    $$TriviaAnswersTableUpdateCompanionBuilder,
    (
      TriviaAnswerRow,
      BaseReferences<_$AppDatabase, $TriviaAnswersTable, TriviaAnswerRow>
    ),
    TriviaAnswerRow,
    PrefetchHooks Function()>;
typedef $$AchievementsTableCreateCompanionBuilder = AchievementsCompanion
    Function({
  required String achievementKey,
  required DateTime unlockedAt,
  Value<int> rowid,
});
typedef $$AchievementsTableUpdateCompanionBuilder = AchievementsCompanion
    Function({
  Value<String> achievementKey,
  Value<DateTime> unlockedAt,
  Value<int> rowid,
});

class $$AchievementsTableFilterComposer
    extends Composer<_$AppDatabase, $AchievementsTable> {
  $$AchievementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get achievementKey => $composableBuilder(
      column: $table.achievementKey,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get unlockedAt => $composableBuilder(
      column: $table.unlockedAt, builder: (column) => ColumnFilters(column));
}

class $$AchievementsTableOrderingComposer
    extends Composer<_$AppDatabase, $AchievementsTable> {
  $$AchievementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get achievementKey => $composableBuilder(
      column: $table.achievementKey,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get unlockedAt => $composableBuilder(
      column: $table.unlockedAt, builder: (column) => ColumnOrderings(column));
}

class $$AchievementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AchievementsTable> {
  $$AchievementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get achievementKey => $composableBuilder(
      column: $table.achievementKey, builder: (column) => column);

  GeneratedColumn<DateTime> get unlockedAt => $composableBuilder(
      column: $table.unlockedAt, builder: (column) => column);
}

class $$AchievementsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AchievementsTable,
    AchievementRow,
    $$AchievementsTableFilterComposer,
    $$AchievementsTableOrderingComposer,
    $$AchievementsTableAnnotationComposer,
    $$AchievementsTableCreateCompanionBuilder,
    $$AchievementsTableUpdateCompanionBuilder,
    (
      AchievementRow,
      BaseReferences<_$AppDatabase, $AchievementsTable, AchievementRow>
    ),
    AchievementRow,
    PrefetchHooks Function()> {
  $$AchievementsTableTableManager(_$AppDatabase db, $AchievementsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AchievementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AchievementsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AchievementsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> achievementKey = const Value.absent(),
            Value<DateTime> unlockedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AchievementsCompanion(
            achievementKey: achievementKey,
            unlockedAt: unlockedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String achievementKey,
            required DateTime unlockedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              AchievementsCompanion.insert(
            achievementKey: achievementKey,
            unlockedAt: unlockedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AchievementsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AchievementsTable,
    AchievementRow,
    $$AchievementsTableFilterComposer,
    $$AchievementsTableOrderingComposer,
    $$AchievementsTableAnnotationComposer,
    $$AchievementsTableCreateCompanionBuilder,
    $$AchievementsTableUpdateCompanionBuilder,
    (
      AchievementRow,
      BaseReferences<_$AppDatabase, $AchievementsTable, AchievementRow>
    ),
    AchievementRow,
    PrefetchHooks Function()>;
typedef $$UserPreferencesTableCreateCompanionBuilder = UserPreferencesCompanion
    Function({
  required String prefKey,
  required String prefValue,
  Value<int> rowid,
});
typedef $$UserPreferencesTableUpdateCompanionBuilder = UserPreferencesCompanion
    Function({
  Value<String> prefKey,
  Value<String> prefValue,
  Value<int> rowid,
});

class $$UserPreferencesTableFilterComposer
    extends Composer<_$AppDatabase, $UserPreferencesTable> {
  $$UserPreferencesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get prefKey => $composableBuilder(
      column: $table.prefKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get prefValue => $composableBuilder(
      column: $table.prefValue, builder: (column) => ColumnFilters(column));
}

class $$UserPreferencesTableOrderingComposer
    extends Composer<_$AppDatabase, $UserPreferencesTable> {
  $$UserPreferencesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get prefKey => $composableBuilder(
      column: $table.prefKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get prefValue => $composableBuilder(
      column: $table.prefValue, builder: (column) => ColumnOrderings(column));
}

class $$UserPreferencesTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserPreferencesTable> {
  $$UserPreferencesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get prefKey =>
      $composableBuilder(column: $table.prefKey, builder: (column) => column);

  GeneratedColumn<String> get prefValue =>
      $composableBuilder(column: $table.prefValue, builder: (column) => column);
}

class $$UserPreferencesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $UserPreferencesTable,
    UserPreferenceRow,
    $$UserPreferencesTableFilterComposer,
    $$UserPreferencesTableOrderingComposer,
    $$UserPreferencesTableAnnotationComposer,
    $$UserPreferencesTableCreateCompanionBuilder,
    $$UserPreferencesTableUpdateCompanionBuilder,
    (
      UserPreferenceRow,
      BaseReferences<_$AppDatabase, $UserPreferencesTable, UserPreferenceRow>
    ),
    UserPreferenceRow,
    PrefetchHooks Function()> {
  $$UserPreferencesTableTableManager(
      _$AppDatabase db, $UserPreferencesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserPreferencesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserPreferencesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserPreferencesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> prefKey = const Value.absent(),
            Value<String> prefValue = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UserPreferencesCompanion(
            prefKey: prefKey,
            prefValue: prefValue,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String prefKey,
            required String prefValue,
            Value<int> rowid = const Value.absent(),
          }) =>
              UserPreferencesCompanion.insert(
            prefKey: prefKey,
            prefValue: prefValue,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$UserPreferencesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $UserPreferencesTable,
    UserPreferenceRow,
    $$UserPreferencesTableFilterComposer,
    $$UserPreferencesTableOrderingComposer,
    $$UserPreferencesTableAnnotationComposer,
    $$UserPreferencesTableCreateCompanionBuilder,
    $$UserPreferencesTableUpdateCompanionBuilder,
    (
      UserPreferenceRow,
      BaseReferences<_$AppDatabase, $UserPreferencesTable, UserPreferenceRow>
    ),
    UserPreferenceRow,
    PrefetchHooks Function()>;
typedef $$SyncMetadataEntriesTableCreateCompanionBuilder
    = SyncMetadataEntriesCompanion Function({
  required String resourceKey,
  Value<String> status,
  Value<int> cursor,
  Value<DateTime?> lastSuccessAt,
  Value<String?> lastError,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$SyncMetadataEntriesTableUpdateCompanionBuilder
    = SyncMetadataEntriesCompanion Function({
  Value<String> resourceKey,
  Value<String> status,
  Value<int> cursor,
  Value<DateTime?> lastSuccessAt,
  Value<String?> lastError,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$SyncMetadataEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $SyncMetadataEntriesTable> {
  $$SyncMetadataEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get resourceKey => $composableBuilder(
      column: $table.resourceKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get cursor => $composableBuilder(
      column: $table.cursor, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastSuccessAt => $composableBuilder(
      column: $table.lastSuccessAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastError => $composableBuilder(
      column: $table.lastError, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$SyncMetadataEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncMetadataEntriesTable> {
  $$SyncMetadataEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get resourceKey => $composableBuilder(
      column: $table.resourceKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get cursor => $composableBuilder(
      column: $table.cursor, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastSuccessAt => $composableBuilder(
      column: $table.lastSuccessAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastError => $composableBuilder(
      column: $table.lastError, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$SyncMetadataEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncMetadataEntriesTable> {
  $$SyncMetadataEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get resourceKey => $composableBuilder(
      column: $table.resourceKey, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get cursor =>
      $composableBuilder(column: $table.cursor, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSuccessAt => $composableBuilder(
      column: $table.lastSuccessAt, builder: (column) => column);

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$SyncMetadataEntriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SyncMetadataEntriesTable,
    SyncMetadataRow,
    $$SyncMetadataEntriesTableFilterComposer,
    $$SyncMetadataEntriesTableOrderingComposer,
    $$SyncMetadataEntriesTableAnnotationComposer,
    $$SyncMetadataEntriesTableCreateCompanionBuilder,
    $$SyncMetadataEntriesTableUpdateCompanionBuilder,
    (
      SyncMetadataRow,
      BaseReferences<_$AppDatabase, $SyncMetadataEntriesTable, SyncMetadataRow>
    ),
    SyncMetadataRow,
    PrefetchHooks Function()> {
  $$SyncMetadataEntriesTableTableManager(
      _$AppDatabase db, $SyncMetadataEntriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncMetadataEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncMetadataEntriesTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncMetadataEntriesTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> resourceKey = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int> cursor = const Value.absent(),
            Value<DateTime?> lastSuccessAt = const Value.absent(),
            Value<String?> lastError = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              SyncMetadataEntriesCompanion(
            resourceKey: resourceKey,
            status: status,
            cursor: cursor,
            lastSuccessAt: lastSuccessAt,
            lastError: lastError,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String resourceKey,
            Value<String> status = const Value.absent(),
            Value<int> cursor = const Value.absent(),
            Value<DateTime?> lastSuccessAt = const Value.absent(),
            Value<String?> lastError = const Value.absent(),
            required DateTime updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              SyncMetadataEntriesCompanion.insert(
            resourceKey: resourceKey,
            status: status,
            cursor: cursor,
            lastSuccessAt: lastSuccessAt,
            lastError: lastError,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SyncMetadataEntriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SyncMetadataEntriesTable,
    SyncMetadataRow,
    $$SyncMetadataEntriesTableFilterComposer,
    $$SyncMetadataEntriesTableOrderingComposer,
    $$SyncMetadataEntriesTableAnnotationComposer,
    $$SyncMetadataEntriesTableCreateCompanionBuilder,
    $$SyncMetadataEntriesTableUpdateCompanionBuilder,
    (
      SyncMetadataRow,
      BaseReferences<_$AppDatabase, $SyncMetadataEntriesTable, SyncMetadataRow>
    ),
    SyncMetadataRow,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$PokemonsTableTableManager get pokemons =>
      $$PokemonsTableTableManager(_db, _db.pokemons);
  $$ElementTypesTableTableManager get elementTypes =>
      $$ElementTypesTableTableManager(_db, _db.elementTypes);
  $$PokemonTypeLinksTableTableManager get pokemonTypeLinks =>
      $$PokemonTypeLinksTableTableManager(_db, _db.pokemonTypeLinks);
  $$PokemonStatsTableTableManager get pokemonStats =>
      $$PokemonStatsTableTableManager(_db, _db.pokemonStats);
  $$AbilitiesTableTableManager get abilities =>
      $$AbilitiesTableTableManager(_db, _db.abilities);
  $$PokemonAbilitiesTableTableManager get pokemonAbilities =>
      $$PokemonAbilitiesTableTableManager(_db, _db.pokemonAbilities);
  $$MovesTableTableManager get moves =>
      $$MovesTableTableManager(_db, _db.moves);
  $$PokemonMovesTableTableManager get pokemonMoves =>
      $$PokemonMovesTableTableManager(_db, _db.pokemonMoves);
  $$EvolutionsTableTableManager get evolutions =>
      $$EvolutionsTableTableManager(_db, _db.evolutions);
  $$TypeEfficaciesTableTableManager get typeEfficacies =>
      $$TypeEfficaciesTableTableManager(_db, _db.typeEfficacies);
  $$FavoritesTableTableManager get favorites =>
      $$FavoritesTableTableManager(_db, _db.favorites);
  $$TriviaResultsTableTableManager get triviaResults =>
      $$TriviaResultsTableTableManager(_db, _db.triviaResults);
  $$TriviaAnswersTableTableManager get triviaAnswers =>
      $$TriviaAnswersTableTableManager(_db, _db.triviaAnswers);
  $$AchievementsTableTableManager get achievements =>
      $$AchievementsTableTableManager(_db, _db.achievements);
  $$UserPreferencesTableTableManager get userPreferences =>
      $$UserPreferencesTableTableManager(_db, _db.userPreferences);
  $$SyncMetadataEntriesTableTableManager get syncMetadataEntries =>
      $$SyncMetadataEntriesTableTableManager(_db, _db.syncMetadataEntries);
}
