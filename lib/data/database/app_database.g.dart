// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $PerfilTable extends Perfil with TableInfo<$PerfilTable, PerfilData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PerfilTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cicloActualMeta = const VerificationMeta(
    'cicloActual',
  );
  @override
  late final GeneratedColumn<String> cicloActual = GeneratedColumn<String>(
    'ciclo_actual',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _metaDiariaMinutosMeta = const VerificationMeta(
    'metaDiariaMinutos',
  );
  @override
  late final GeneratedColumn<int> metaDiariaMinutos = GeneratedColumn<int>(
    'meta_diaria_minutos',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(30),
  );
  static const VerificationMeta _rachaDiasMeta = const VerificationMeta(
    'rachaDias',
  );
  @override
  late final GeneratedColumn<int> rachaDias = GeneratedColumn<int>(
    'racha_dias',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _minutosHoyMeta = const VerificationMeta(
    'minutosHoy',
  );
  @override
  late final GeneratedColumn<int> minutosHoy = GeneratedColumn<int>(
    'minutos_hoy',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _ultimoEstudioMeta = const VerificationMeta(
    'ultimoEstudio',
  );
  @override
  late final GeneratedColumn<DateTime> ultimoEstudio =
      GeneratedColumn<DateTime>(
        'ultimo_estudio',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _ultimoDiaRachaMeta = const VerificationMeta(
    'ultimoDiaRacha',
  );
  @override
  late final GeneratedColumn<DateTime> ultimoDiaRacha =
      GeneratedColumn<DateTime>(
        'ultimo_dia_racha',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _temaOscuroMeta = const VerificationMeta(
    'temaOscuro',
  );
  @override
  late final GeneratedColumn<bool> temaOscuro = GeneratedColumn<bool>(
    'tema_oscuro',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("tema_oscuro" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nombre,
    cicloActual,
    metaDiariaMinutos,
    rachaDias,
    minutosHoy,
    ultimoEstudio,
    ultimoDiaRacha,
    temaOscuro,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'perfil';
  @override
  VerificationContext validateIntegrity(
    Insertable<PerfilData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('ciclo_actual')) {
      context.handle(
        _cicloActualMeta,
        cicloActual.isAcceptableOrUnknown(
          data['ciclo_actual']!,
          _cicloActualMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_cicloActualMeta);
    }
    if (data.containsKey('meta_diaria_minutos')) {
      context.handle(
        _metaDiariaMinutosMeta,
        metaDiariaMinutos.isAcceptableOrUnknown(
          data['meta_diaria_minutos']!,
          _metaDiariaMinutosMeta,
        ),
      );
    }
    if (data.containsKey('racha_dias')) {
      context.handle(
        _rachaDiasMeta,
        rachaDias.isAcceptableOrUnknown(data['racha_dias']!, _rachaDiasMeta),
      );
    }
    if (data.containsKey('minutos_hoy')) {
      context.handle(
        _minutosHoyMeta,
        minutosHoy.isAcceptableOrUnknown(data['minutos_hoy']!, _minutosHoyMeta),
      );
    }
    if (data.containsKey('ultimo_estudio')) {
      context.handle(
        _ultimoEstudioMeta,
        ultimoEstudio.isAcceptableOrUnknown(
          data['ultimo_estudio']!,
          _ultimoEstudioMeta,
        ),
      );
    }
    if (data.containsKey('ultimo_dia_racha')) {
      context.handle(
        _ultimoDiaRachaMeta,
        ultimoDiaRacha.isAcceptableOrUnknown(
          data['ultimo_dia_racha']!,
          _ultimoDiaRachaMeta,
        ),
      );
    }
    if (data.containsKey('tema_oscuro')) {
      context.handle(
        _temaOscuroMeta,
        temaOscuro.isAcceptableOrUnknown(data['tema_oscuro']!, _temaOscuroMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PerfilData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PerfilData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      cicloActual: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ciclo_actual'],
      )!,
      metaDiariaMinutos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}meta_diaria_minutos'],
      )!,
      rachaDias: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}racha_dias'],
      )!,
      minutosHoy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}minutos_hoy'],
      )!,
      ultimoEstudio: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ultimo_estudio'],
      ),
      ultimoDiaRacha: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ultimo_dia_racha'],
      ),
      temaOscuro: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}tema_oscuro'],
      )!,
    );
  }

  @override
  $PerfilTable createAlias(String alias) {
    return $PerfilTable(attachedDatabase, alias);
  }
}

class PerfilData extends DataClass implements Insertable<PerfilData> {
  final int id;
  final String nombre;
  final String cicloActual;
  final int metaDiariaMinutos;
  final int rachaDias;
  final int minutosHoy;
  final DateTime? ultimoEstudio;
  final DateTime? ultimoDiaRacha;
  final bool temaOscuro;
  const PerfilData({
    required this.id,
    required this.nombre,
    required this.cicloActual,
    required this.metaDiariaMinutos,
    required this.rachaDias,
    required this.minutosHoy,
    this.ultimoEstudio,
    this.ultimoDiaRacha,
    required this.temaOscuro,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nombre'] = Variable<String>(nombre);
    map['ciclo_actual'] = Variable<String>(cicloActual);
    map['meta_diaria_minutos'] = Variable<int>(metaDiariaMinutos);
    map['racha_dias'] = Variable<int>(rachaDias);
    map['minutos_hoy'] = Variable<int>(minutosHoy);
    if (!nullToAbsent || ultimoEstudio != null) {
      map['ultimo_estudio'] = Variable<DateTime>(ultimoEstudio);
    }
    if (!nullToAbsent || ultimoDiaRacha != null) {
      map['ultimo_dia_racha'] = Variable<DateTime>(ultimoDiaRacha);
    }
    map['tema_oscuro'] = Variable<bool>(temaOscuro);
    return map;
  }

  PerfilCompanion toCompanion(bool nullToAbsent) {
    return PerfilCompanion(
      id: Value(id),
      nombre: Value(nombre),
      cicloActual: Value(cicloActual),
      metaDiariaMinutos: Value(metaDiariaMinutos),
      rachaDias: Value(rachaDias),
      minutosHoy: Value(minutosHoy),
      ultimoEstudio: ultimoEstudio == null && nullToAbsent
          ? const Value.absent()
          : Value(ultimoEstudio),
      ultimoDiaRacha: ultimoDiaRacha == null && nullToAbsent
          ? const Value.absent()
          : Value(ultimoDiaRacha),
      temaOscuro: Value(temaOscuro),
    );
  }

  factory PerfilData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PerfilData(
      id: serializer.fromJson<int>(json['id']),
      nombre: serializer.fromJson<String>(json['nombre']),
      cicloActual: serializer.fromJson<String>(json['cicloActual']),
      metaDiariaMinutos: serializer.fromJson<int>(json['metaDiariaMinutos']),
      rachaDias: serializer.fromJson<int>(json['rachaDias']),
      minutosHoy: serializer.fromJson<int>(json['minutosHoy']),
      ultimoEstudio: serializer.fromJson<DateTime?>(json['ultimoEstudio']),
      ultimoDiaRacha: serializer.fromJson<DateTime?>(json['ultimoDiaRacha']),
      temaOscuro: serializer.fromJson<bool>(json['temaOscuro']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nombre': serializer.toJson<String>(nombre),
      'cicloActual': serializer.toJson<String>(cicloActual),
      'metaDiariaMinutos': serializer.toJson<int>(metaDiariaMinutos),
      'rachaDias': serializer.toJson<int>(rachaDias),
      'minutosHoy': serializer.toJson<int>(minutosHoy),
      'ultimoEstudio': serializer.toJson<DateTime?>(ultimoEstudio),
      'ultimoDiaRacha': serializer.toJson<DateTime?>(ultimoDiaRacha),
      'temaOscuro': serializer.toJson<bool>(temaOscuro),
    };
  }

  PerfilData copyWith({
    int? id,
    String? nombre,
    String? cicloActual,
    int? metaDiariaMinutos,
    int? rachaDias,
    int? minutosHoy,
    Value<DateTime?> ultimoEstudio = const Value.absent(),
    Value<DateTime?> ultimoDiaRacha = const Value.absent(),
    bool? temaOscuro,
  }) => PerfilData(
    id: id ?? this.id,
    nombre: nombre ?? this.nombre,
    cicloActual: cicloActual ?? this.cicloActual,
    metaDiariaMinutos: metaDiariaMinutos ?? this.metaDiariaMinutos,
    rachaDias: rachaDias ?? this.rachaDias,
    minutosHoy: minutosHoy ?? this.minutosHoy,
    ultimoEstudio: ultimoEstudio.present
        ? ultimoEstudio.value
        : this.ultimoEstudio,
    ultimoDiaRacha: ultimoDiaRacha.present
        ? ultimoDiaRacha.value
        : this.ultimoDiaRacha,
    temaOscuro: temaOscuro ?? this.temaOscuro,
  );
  PerfilData copyWithCompanion(PerfilCompanion data) {
    return PerfilData(
      id: data.id.present ? data.id.value : this.id,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      cicloActual: data.cicloActual.present
          ? data.cicloActual.value
          : this.cicloActual,
      metaDiariaMinutos: data.metaDiariaMinutos.present
          ? data.metaDiariaMinutos.value
          : this.metaDiariaMinutos,
      rachaDias: data.rachaDias.present ? data.rachaDias.value : this.rachaDias,
      minutosHoy: data.minutosHoy.present
          ? data.minutosHoy.value
          : this.minutosHoy,
      ultimoEstudio: data.ultimoEstudio.present
          ? data.ultimoEstudio.value
          : this.ultimoEstudio,
      ultimoDiaRacha: data.ultimoDiaRacha.present
          ? data.ultimoDiaRacha.value
          : this.ultimoDiaRacha,
      temaOscuro: data.temaOscuro.present
          ? data.temaOscuro.value
          : this.temaOscuro,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PerfilData(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('cicloActual: $cicloActual, ')
          ..write('metaDiariaMinutos: $metaDiariaMinutos, ')
          ..write('rachaDias: $rachaDias, ')
          ..write('minutosHoy: $minutosHoy, ')
          ..write('ultimoEstudio: $ultimoEstudio, ')
          ..write('ultimoDiaRacha: $ultimoDiaRacha, ')
          ..write('temaOscuro: $temaOscuro')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nombre,
    cicloActual,
    metaDiariaMinutos,
    rachaDias,
    minutosHoy,
    ultimoEstudio,
    ultimoDiaRacha,
    temaOscuro,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PerfilData &&
          other.id == this.id &&
          other.nombre == this.nombre &&
          other.cicloActual == this.cicloActual &&
          other.metaDiariaMinutos == this.metaDiariaMinutos &&
          other.rachaDias == this.rachaDias &&
          other.minutosHoy == this.minutosHoy &&
          other.ultimoEstudio == this.ultimoEstudio &&
          other.ultimoDiaRacha == this.ultimoDiaRacha &&
          other.temaOscuro == this.temaOscuro);
}

class PerfilCompanion extends UpdateCompanion<PerfilData> {
  final Value<int> id;
  final Value<String> nombre;
  final Value<String> cicloActual;
  final Value<int> metaDiariaMinutos;
  final Value<int> rachaDias;
  final Value<int> minutosHoy;
  final Value<DateTime?> ultimoEstudio;
  final Value<DateTime?> ultimoDiaRacha;
  final Value<bool> temaOscuro;
  const PerfilCompanion({
    this.id = const Value.absent(),
    this.nombre = const Value.absent(),
    this.cicloActual = const Value.absent(),
    this.metaDiariaMinutos = const Value.absent(),
    this.rachaDias = const Value.absent(),
    this.minutosHoy = const Value.absent(),
    this.ultimoEstudio = const Value.absent(),
    this.ultimoDiaRacha = const Value.absent(),
    this.temaOscuro = const Value.absent(),
  });
  PerfilCompanion.insert({
    this.id = const Value.absent(),
    required String nombre,
    required String cicloActual,
    this.metaDiariaMinutos = const Value.absent(),
    this.rachaDias = const Value.absent(),
    this.minutosHoy = const Value.absent(),
    this.ultimoEstudio = const Value.absent(),
    this.ultimoDiaRacha = const Value.absent(),
    this.temaOscuro = const Value.absent(),
  }) : nombre = Value(nombre),
       cicloActual = Value(cicloActual);
  static Insertable<PerfilData> custom({
    Expression<int>? id,
    Expression<String>? nombre,
    Expression<String>? cicloActual,
    Expression<int>? metaDiariaMinutos,
    Expression<int>? rachaDias,
    Expression<int>? minutosHoy,
    Expression<DateTime>? ultimoEstudio,
    Expression<DateTime>? ultimoDiaRacha,
    Expression<bool>? temaOscuro,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nombre != null) 'nombre': nombre,
      if (cicloActual != null) 'ciclo_actual': cicloActual,
      if (metaDiariaMinutos != null) 'meta_diaria_minutos': metaDiariaMinutos,
      if (rachaDias != null) 'racha_dias': rachaDias,
      if (minutosHoy != null) 'minutos_hoy': minutosHoy,
      if (ultimoEstudio != null) 'ultimo_estudio': ultimoEstudio,
      if (ultimoDiaRacha != null) 'ultimo_dia_racha': ultimoDiaRacha,
      if (temaOscuro != null) 'tema_oscuro': temaOscuro,
    });
  }

  PerfilCompanion copyWith({
    Value<int>? id,
    Value<String>? nombre,
    Value<String>? cicloActual,
    Value<int>? metaDiariaMinutos,
    Value<int>? rachaDias,
    Value<int>? minutosHoy,
    Value<DateTime?>? ultimoEstudio,
    Value<DateTime?>? ultimoDiaRacha,
    Value<bool>? temaOscuro,
  }) {
    return PerfilCompanion(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      cicloActual: cicloActual ?? this.cicloActual,
      metaDiariaMinutos: metaDiariaMinutos ?? this.metaDiariaMinutos,
      rachaDias: rachaDias ?? this.rachaDias,
      minutosHoy: minutosHoy ?? this.minutosHoy,
      ultimoEstudio: ultimoEstudio ?? this.ultimoEstudio,
      ultimoDiaRacha: ultimoDiaRacha ?? this.ultimoDiaRacha,
      temaOscuro: temaOscuro ?? this.temaOscuro,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (cicloActual.present) {
      map['ciclo_actual'] = Variable<String>(cicloActual.value);
    }
    if (metaDiariaMinutos.present) {
      map['meta_diaria_minutos'] = Variable<int>(metaDiariaMinutos.value);
    }
    if (rachaDias.present) {
      map['racha_dias'] = Variable<int>(rachaDias.value);
    }
    if (minutosHoy.present) {
      map['minutos_hoy'] = Variable<int>(minutosHoy.value);
    }
    if (ultimoEstudio.present) {
      map['ultimo_estudio'] = Variable<DateTime>(ultimoEstudio.value);
    }
    if (ultimoDiaRacha.present) {
      map['ultimo_dia_racha'] = Variable<DateTime>(ultimoDiaRacha.value);
    }
    if (temaOscuro.present) {
      map['tema_oscuro'] = Variable<bool>(temaOscuro.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PerfilCompanion(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('cicloActual: $cicloActual, ')
          ..write('metaDiariaMinutos: $metaDiariaMinutos, ')
          ..write('rachaDias: $rachaDias, ')
          ..write('minutosHoy: $minutosHoy, ')
          ..write('ultimoEstudio: $ultimoEstudio, ')
          ..write('ultimoDiaRacha: $ultimoDiaRacha, ')
          ..write('temaOscuro: $temaOscuro')
          ..write(')'))
        .toString();
  }
}

class $CiclosTable extends Ciclos with TableInfo<$CiclosTable, Ciclo> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CiclosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _numeroMeta = const VerificationMeta('numero');
  @override
  late final GeneratedColumn<String> numero = GeneratedColumn<String>(
    'numero',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creditosMeta = const VerificationMeta(
    'creditos',
  );
  @override
  late final GeneratedColumn<int> creditos = GeneratedColumn<int>(
    'creditos',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, numero, creditos];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ciclos';
  @override
  VerificationContext validateIntegrity(
    Insertable<Ciclo> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('numero')) {
      context.handle(
        _numeroMeta,
        numero.isAcceptableOrUnknown(data['numero']!, _numeroMeta),
      );
    } else if (isInserting) {
      context.missing(_numeroMeta);
    }
    if (data.containsKey('creditos')) {
      context.handle(
        _creditosMeta,
        creditos.isAcceptableOrUnknown(data['creditos']!, _creditosMeta),
      );
    } else if (isInserting) {
      context.missing(_creditosMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Ciclo map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Ciclo(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      numero: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}numero'],
      )!,
      creditos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}creditos'],
      )!,
    );
  }

  @override
  $CiclosTable createAlias(String alias) {
    return $CiclosTable(attachedDatabase, alias);
  }
}

class Ciclo extends DataClass implements Insertable<Ciclo> {
  final int id;
  final String numero;
  final int creditos;
  const Ciclo({required this.id, required this.numero, required this.creditos});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['numero'] = Variable<String>(numero);
    map['creditos'] = Variable<int>(creditos);
    return map;
  }

  CiclosCompanion toCompanion(bool nullToAbsent) {
    return CiclosCompanion(
      id: Value(id),
      numero: Value(numero),
      creditos: Value(creditos),
    );
  }

  factory Ciclo.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Ciclo(
      id: serializer.fromJson<int>(json['id']),
      numero: serializer.fromJson<String>(json['numero']),
      creditos: serializer.fromJson<int>(json['creditos']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'numero': serializer.toJson<String>(numero),
      'creditos': serializer.toJson<int>(creditos),
    };
  }

  Ciclo copyWith({int? id, String? numero, int? creditos}) => Ciclo(
    id: id ?? this.id,
    numero: numero ?? this.numero,
    creditos: creditos ?? this.creditos,
  );
  Ciclo copyWithCompanion(CiclosCompanion data) {
    return Ciclo(
      id: data.id.present ? data.id.value : this.id,
      numero: data.numero.present ? data.numero.value : this.numero,
      creditos: data.creditos.present ? data.creditos.value : this.creditos,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Ciclo(')
          ..write('id: $id, ')
          ..write('numero: $numero, ')
          ..write('creditos: $creditos')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, numero, creditos);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Ciclo &&
          other.id == this.id &&
          other.numero == this.numero &&
          other.creditos == this.creditos);
}

class CiclosCompanion extends UpdateCompanion<Ciclo> {
  final Value<int> id;
  final Value<String> numero;
  final Value<int> creditos;
  const CiclosCompanion({
    this.id = const Value.absent(),
    this.numero = const Value.absent(),
    this.creditos = const Value.absent(),
  });
  CiclosCompanion.insert({
    this.id = const Value.absent(),
    required String numero,
    required int creditos,
  }) : numero = Value(numero),
       creditos = Value(creditos);
  static Insertable<Ciclo> custom({
    Expression<int>? id,
    Expression<String>? numero,
    Expression<int>? creditos,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (numero != null) 'numero': numero,
      if (creditos != null) 'creditos': creditos,
    });
  }

  CiclosCompanion copyWith({
    Value<int>? id,
    Value<String>? numero,
    Value<int>? creditos,
  }) {
    return CiclosCompanion(
      id: id ?? this.id,
      numero: numero ?? this.numero,
      creditos: creditos ?? this.creditos,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (numero.present) {
      map['numero'] = Variable<String>(numero.value);
    }
    if (creditos.present) {
      map['creditos'] = Variable<int>(creditos.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CiclosCompanion(')
          ..write('id: $id, ')
          ..write('numero: $numero, ')
          ..write('creditos: $creditos')
          ..write(')'))
        .toString();
  }
}

class $CursosTable extends Cursos with TableInfo<$CursosTable, Curso> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CursosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _cicloIdMeta = const VerificationMeta(
    'cicloId',
  );
  @override
  late final GeneratedColumn<int> cicloId = GeneratedColumn<int>(
    'ciclo_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES ciclos (id)',
    ),
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creditosMeta = const VerificationMeta(
    'creditos',
  );
  @override
  late final GeneratedColumn<int> creditos = GeneratedColumn<int>(
    'creditos',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoriaMeta = const VerificationMeta(
    'categoria',
  );
  @override
  late final GeneratedColumn<String> categoria = GeneratedColumn<String>(
    'categoria',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _prioridadMeta = const VerificationMeta(
    'prioridad',
  );
  @override
  late final GeneratedColumn<String> prioridad = GeneratedColumn<String>(
    'prioridad',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    cicloId,
    nombre,
    creditos,
    categoria,
    prioridad,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cursos';
  @override
  VerificationContext validateIntegrity(
    Insertable<Curso> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('ciclo_id')) {
      context.handle(
        _cicloIdMeta,
        cicloId.isAcceptableOrUnknown(data['ciclo_id']!, _cicloIdMeta),
      );
    } else if (isInserting) {
      context.missing(_cicloIdMeta);
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('creditos')) {
      context.handle(
        _creditosMeta,
        creditos.isAcceptableOrUnknown(data['creditos']!, _creditosMeta),
      );
    } else if (isInserting) {
      context.missing(_creditosMeta);
    }
    if (data.containsKey('categoria')) {
      context.handle(
        _categoriaMeta,
        categoria.isAcceptableOrUnknown(data['categoria']!, _categoriaMeta),
      );
    } else if (isInserting) {
      context.missing(_categoriaMeta);
    }
    if (data.containsKey('prioridad')) {
      context.handle(
        _prioridadMeta,
        prioridad.isAcceptableOrUnknown(data['prioridad']!, _prioridadMeta),
      );
    } else if (isInserting) {
      context.missing(_prioridadMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Curso map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Curso(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      cicloId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ciclo_id'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      creditos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}creditos'],
      )!,
      categoria: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}categoria'],
      )!,
      prioridad: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prioridad'],
      )!,
    );
  }

  @override
  $CursosTable createAlias(String alias) {
    return $CursosTable(attachedDatabase, alias);
  }
}

class Curso extends DataClass implements Insertable<Curso> {
  final int id;
  final int cicloId;
  final String nombre;
  final int creditos;
  final String categoria;
  final String prioridad;
  const Curso({
    required this.id,
    required this.cicloId,
    required this.nombre,
    required this.creditos,
    required this.categoria,
    required this.prioridad,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['ciclo_id'] = Variable<int>(cicloId);
    map['nombre'] = Variable<String>(nombre);
    map['creditos'] = Variable<int>(creditos);
    map['categoria'] = Variable<String>(categoria);
    map['prioridad'] = Variable<String>(prioridad);
    return map;
  }

  CursosCompanion toCompanion(bool nullToAbsent) {
    return CursosCompanion(
      id: Value(id),
      cicloId: Value(cicloId),
      nombre: Value(nombre),
      creditos: Value(creditos),
      categoria: Value(categoria),
      prioridad: Value(prioridad),
    );
  }

  factory Curso.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Curso(
      id: serializer.fromJson<int>(json['id']),
      cicloId: serializer.fromJson<int>(json['cicloId']),
      nombre: serializer.fromJson<String>(json['nombre']),
      creditos: serializer.fromJson<int>(json['creditos']),
      categoria: serializer.fromJson<String>(json['categoria']),
      prioridad: serializer.fromJson<String>(json['prioridad']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'cicloId': serializer.toJson<int>(cicloId),
      'nombre': serializer.toJson<String>(nombre),
      'creditos': serializer.toJson<int>(creditos),
      'categoria': serializer.toJson<String>(categoria),
      'prioridad': serializer.toJson<String>(prioridad),
    };
  }

  Curso copyWith({
    int? id,
    int? cicloId,
    String? nombre,
    int? creditos,
    String? categoria,
    String? prioridad,
  }) => Curso(
    id: id ?? this.id,
    cicloId: cicloId ?? this.cicloId,
    nombre: nombre ?? this.nombre,
    creditos: creditos ?? this.creditos,
    categoria: categoria ?? this.categoria,
    prioridad: prioridad ?? this.prioridad,
  );
  Curso copyWithCompanion(CursosCompanion data) {
    return Curso(
      id: data.id.present ? data.id.value : this.id,
      cicloId: data.cicloId.present ? data.cicloId.value : this.cicloId,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      creditos: data.creditos.present ? data.creditos.value : this.creditos,
      categoria: data.categoria.present ? data.categoria.value : this.categoria,
      prioridad: data.prioridad.present ? data.prioridad.value : this.prioridad,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Curso(')
          ..write('id: $id, ')
          ..write('cicloId: $cicloId, ')
          ..write('nombre: $nombre, ')
          ..write('creditos: $creditos, ')
          ..write('categoria: $categoria, ')
          ..write('prioridad: $prioridad')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, cicloId, nombre, creditos, categoria, prioridad);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Curso &&
          other.id == this.id &&
          other.cicloId == this.cicloId &&
          other.nombre == this.nombre &&
          other.creditos == this.creditos &&
          other.categoria == this.categoria &&
          other.prioridad == this.prioridad);
}

class CursosCompanion extends UpdateCompanion<Curso> {
  final Value<int> id;
  final Value<int> cicloId;
  final Value<String> nombre;
  final Value<int> creditos;
  final Value<String> categoria;
  final Value<String> prioridad;
  const CursosCompanion({
    this.id = const Value.absent(),
    this.cicloId = const Value.absent(),
    this.nombre = const Value.absent(),
    this.creditos = const Value.absent(),
    this.categoria = const Value.absent(),
    this.prioridad = const Value.absent(),
  });
  CursosCompanion.insert({
    this.id = const Value.absent(),
    required int cicloId,
    required String nombre,
    required int creditos,
    required String categoria,
    required String prioridad,
  }) : cicloId = Value(cicloId),
       nombre = Value(nombre),
       creditos = Value(creditos),
       categoria = Value(categoria),
       prioridad = Value(prioridad);
  static Insertable<Curso> custom({
    Expression<int>? id,
    Expression<int>? cicloId,
    Expression<String>? nombre,
    Expression<int>? creditos,
    Expression<String>? categoria,
    Expression<String>? prioridad,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cicloId != null) 'ciclo_id': cicloId,
      if (nombre != null) 'nombre': nombre,
      if (creditos != null) 'creditos': creditos,
      if (categoria != null) 'categoria': categoria,
      if (prioridad != null) 'prioridad': prioridad,
    });
  }

  CursosCompanion copyWith({
    Value<int>? id,
    Value<int>? cicloId,
    Value<String>? nombre,
    Value<int>? creditos,
    Value<String>? categoria,
    Value<String>? prioridad,
  }) {
    return CursosCompanion(
      id: id ?? this.id,
      cicloId: cicloId ?? this.cicloId,
      nombre: nombre ?? this.nombre,
      creditos: creditos ?? this.creditos,
      categoria: categoria ?? this.categoria,
      prioridad: prioridad ?? this.prioridad,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (cicloId.present) {
      map['ciclo_id'] = Variable<int>(cicloId.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (creditos.present) {
      map['creditos'] = Variable<int>(creditos.value);
    }
    if (categoria.present) {
      map['categoria'] = Variable<String>(categoria.value);
    }
    if (prioridad.present) {
      map['prioridad'] = Variable<String>(prioridad.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CursosCompanion(')
          ..write('id: $id, ')
          ..write('cicloId: $cicloId, ')
          ..write('nombre: $nombre, ')
          ..write('creditos: $creditos, ')
          ..write('categoria: $categoria, ')
          ..write('prioridad: $prioridad')
          ..write(')'))
        .toString();
  }
}

class $UnidadesTable extends Unidades with TableInfo<$UnidadesTable, Unidade> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UnidadesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _cursoIdMeta = const VerificationMeta(
    'cursoId',
  );
  @override
  late final GeneratedColumn<int> cursoId = GeneratedColumn<int>(
    'curso_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES cursos (id)',
    ),
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ordenMeta = const VerificationMeta('orden');
  @override
  late final GeneratedColumn<int> orden = GeneratedColumn<int>(
    'orden',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [id, cursoId, nombre, orden];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'unidades';
  @override
  VerificationContext validateIntegrity(
    Insertable<Unidade> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('curso_id')) {
      context.handle(
        _cursoIdMeta,
        cursoId.isAcceptableOrUnknown(data['curso_id']!, _cursoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_cursoIdMeta);
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('orden')) {
      context.handle(
        _ordenMeta,
        orden.isAcceptableOrUnknown(data['orden']!, _ordenMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Unidade map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Unidade(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      cursoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}curso_id'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      orden: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}orden'],
      )!,
    );
  }

  @override
  $UnidadesTable createAlias(String alias) {
    return $UnidadesTable(attachedDatabase, alias);
  }
}

class Unidade extends DataClass implements Insertable<Unidade> {
  final int id;
  final int cursoId;
  final String nombre;
  final int orden;
  const Unidade({
    required this.id,
    required this.cursoId,
    required this.nombre,
    required this.orden,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['curso_id'] = Variable<int>(cursoId);
    map['nombre'] = Variable<String>(nombre);
    map['orden'] = Variable<int>(orden);
    return map;
  }

  UnidadesCompanion toCompanion(bool nullToAbsent) {
    return UnidadesCompanion(
      id: Value(id),
      cursoId: Value(cursoId),
      nombre: Value(nombre),
      orden: Value(orden),
    );
  }

  factory Unidade.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Unidade(
      id: serializer.fromJson<int>(json['id']),
      cursoId: serializer.fromJson<int>(json['cursoId']),
      nombre: serializer.fromJson<String>(json['nombre']),
      orden: serializer.fromJson<int>(json['orden']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'cursoId': serializer.toJson<int>(cursoId),
      'nombre': serializer.toJson<String>(nombre),
      'orden': serializer.toJson<int>(orden),
    };
  }

  Unidade copyWith({int? id, int? cursoId, String? nombre, int? orden}) =>
      Unidade(
        id: id ?? this.id,
        cursoId: cursoId ?? this.cursoId,
        nombre: nombre ?? this.nombre,
        orden: orden ?? this.orden,
      );
  Unidade copyWithCompanion(UnidadesCompanion data) {
    return Unidade(
      id: data.id.present ? data.id.value : this.id,
      cursoId: data.cursoId.present ? data.cursoId.value : this.cursoId,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      orden: data.orden.present ? data.orden.value : this.orden,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Unidade(')
          ..write('id: $id, ')
          ..write('cursoId: $cursoId, ')
          ..write('nombre: $nombre, ')
          ..write('orden: $orden')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, cursoId, nombre, orden);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Unidade &&
          other.id == this.id &&
          other.cursoId == this.cursoId &&
          other.nombre == this.nombre &&
          other.orden == this.orden);
}

class UnidadesCompanion extends UpdateCompanion<Unidade> {
  final Value<int> id;
  final Value<int> cursoId;
  final Value<String> nombre;
  final Value<int> orden;
  const UnidadesCompanion({
    this.id = const Value.absent(),
    this.cursoId = const Value.absent(),
    this.nombre = const Value.absent(),
    this.orden = const Value.absent(),
  });
  UnidadesCompanion.insert({
    this.id = const Value.absent(),
    required int cursoId,
    required String nombre,
    this.orden = const Value.absent(),
  }) : cursoId = Value(cursoId),
       nombre = Value(nombre);
  static Insertable<Unidade> custom({
    Expression<int>? id,
    Expression<int>? cursoId,
    Expression<String>? nombre,
    Expression<int>? orden,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cursoId != null) 'curso_id': cursoId,
      if (nombre != null) 'nombre': nombre,
      if (orden != null) 'orden': orden,
    });
  }

  UnidadesCompanion copyWith({
    Value<int>? id,
    Value<int>? cursoId,
    Value<String>? nombre,
    Value<int>? orden,
  }) {
    return UnidadesCompanion(
      id: id ?? this.id,
      cursoId: cursoId ?? this.cursoId,
      nombre: nombre ?? this.nombre,
      orden: orden ?? this.orden,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (cursoId.present) {
      map['curso_id'] = Variable<int>(cursoId.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (orden.present) {
      map['orden'] = Variable<int>(orden.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UnidadesCompanion(')
          ..write('id: $id, ')
          ..write('cursoId: $cursoId, ')
          ..write('nombre: $nombre, ')
          ..write('orden: $orden')
          ..write(')'))
        .toString();
  }
}

class $MaterialesTable extends Materiales
    with TableInfo<$MaterialesTable, Materiale> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MaterialesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _unidadIdMeta = const VerificationMeta(
    'unidadId',
  );
  @override
  late final GeneratedColumn<int> unidadId = GeneratedColumn<int>(
    'unidad_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES unidades (id)',
    ),
  );
  static const VerificationMeta _tituloMeta = const VerificationMeta('titulo');
  @override
  late final GeneratedColumn<String> titulo = GeneratedColumn<String>(
    'titulo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rutaLocalMeta = const VerificationMeta(
    'rutaLocal',
  );
  @override
  late final GeneratedColumn<String> rutaLocal = GeneratedColumn<String>(
    'ruta_local',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tipoMeta = const VerificationMeta('tipo');
  @override
  late final GeneratedColumn<String> tipo = GeneratedColumn<String>(
    'tipo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _textoExtraidoMeta = const VerificationMeta(
    'textoExtraido',
  );
  @override
  late final GeneratedColumn<String> textoExtraido = GeneratedColumn<String>(
    'texto_extraido',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fechaSubidaMeta = const VerificationMeta(
    'fechaSubida',
  );
  @override
  late final GeneratedColumn<DateTime> fechaSubida = GeneratedColumn<DateTime>(
    'fecha_subida',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    unidadId,
    titulo,
    rutaLocal,
    tipo,
    textoExtraido,
    fechaSubida,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'materiales';
  @override
  VerificationContext validateIntegrity(
    Insertable<Materiale> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('unidad_id')) {
      context.handle(
        _unidadIdMeta,
        unidadId.isAcceptableOrUnknown(data['unidad_id']!, _unidadIdMeta),
      );
    } else if (isInserting) {
      context.missing(_unidadIdMeta);
    }
    if (data.containsKey('titulo')) {
      context.handle(
        _tituloMeta,
        titulo.isAcceptableOrUnknown(data['titulo']!, _tituloMeta),
      );
    } else if (isInserting) {
      context.missing(_tituloMeta);
    }
    if (data.containsKey('ruta_local')) {
      context.handle(
        _rutaLocalMeta,
        rutaLocal.isAcceptableOrUnknown(data['ruta_local']!, _rutaLocalMeta),
      );
    } else if (isInserting) {
      context.missing(_rutaLocalMeta);
    }
    if (data.containsKey('tipo')) {
      context.handle(
        _tipoMeta,
        tipo.isAcceptableOrUnknown(data['tipo']!, _tipoMeta),
      );
    } else if (isInserting) {
      context.missing(_tipoMeta);
    }
    if (data.containsKey('texto_extraido')) {
      context.handle(
        _textoExtraidoMeta,
        textoExtraido.isAcceptableOrUnknown(
          data['texto_extraido']!,
          _textoExtraidoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_textoExtraidoMeta);
    }
    if (data.containsKey('fecha_subida')) {
      context.handle(
        _fechaSubidaMeta,
        fechaSubida.isAcceptableOrUnknown(
          data['fecha_subida']!,
          _fechaSubidaMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Materiale map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Materiale(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      unidadId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unidad_id'],
      )!,
      titulo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}titulo'],
      )!,
      rutaLocal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ruta_local'],
      )!,
      tipo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo'],
      )!,
      textoExtraido: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}texto_extraido'],
      )!,
      fechaSubida: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_subida'],
      )!,
    );
  }

  @override
  $MaterialesTable createAlias(String alias) {
    return $MaterialesTable(attachedDatabase, alias);
  }
}

class Materiale extends DataClass implements Insertable<Materiale> {
  final int id;
  final int unidadId;
  final String titulo;
  final String rutaLocal;
  final String tipo;
  final String textoExtraido;
  final DateTime fechaSubida;
  const Materiale({
    required this.id,
    required this.unidadId,
    required this.titulo,
    required this.rutaLocal,
    required this.tipo,
    required this.textoExtraido,
    required this.fechaSubida,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['unidad_id'] = Variable<int>(unidadId);
    map['titulo'] = Variable<String>(titulo);
    map['ruta_local'] = Variable<String>(rutaLocal);
    map['tipo'] = Variable<String>(tipo);
    map['texto_extraido'] = Variable<String>(textoExtraido);
    map['fecha_subida'] = Variable<DateTime>(fechaSubida);
    return map;
  }

  MaterialesCompanion toCompanion(bool nullToAbsent) {
    return MaterialesCompanion(
      id: Value(id),
      unidadId: Value(unidadId),
      titulo: Value(titulo),
      rutaLocal: Value(rutaLocal),
      tipo: Value(tipo),
      textoExtraido: Value(textoExtraido),
      fechaSubida: Value(fechaSubida),
    );
  }

  factory Materiale.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Materiale(
      id: serializer.fromJson<int>(json['id']),
      unidadId: serializer.fromJson<int>(json['unidadId']),
      titulo: serializer.fromJson<String>(json['titulo']),
      rutaLocal: serializer.fromJson<String>(json['rutaLocal']),
      tipo: serializer.fromJson<String>(json['tipo']),
      textoExtraido: serializer.fromJson<String>(json['textoExtraido']),
      fechaSubida: serializer.fromJson<DateTime>(json['fechaSubida']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'unidadId': serializer.toJson<int>(unidadId),
      'titulo': serializer.toJson<String>(titulo),
      'rutaLocal': serializer.toJson<String>(rutaLocal),
      'tipo': serializer.toJson<String>(tipo),
      'textoExtraido': serializer.toJson<String>(textoExtraido),
      'fechaSubida': serializer.toJson<DateTime>(fechaSubida),
    };
  }

  Materiale copyWith({
    int? id,
    int? unidadId,
    String? titulo,
    String? rutaLocal,
    String? tipo,
    String? textoExtraido,
    DateTime? fechaSubida,
  }) => Materiale(
    id: id ?? this.id,
    unidadId: unidadId ?? this.unidadId,
    titulo: titulo ?? this.titulo,
    rutaLocal: rutaLocal ?? this.rutaLocal,
    tipo: tipo ?? this.tipo,
    textoExtraido: textoExtraido ?? this.textoExtraido,
    fechaSubida: fechaSubida ?? this.fechaSubida,
  );
  Materiale copyWithCompanion(MaterialesCompanion data) {
    return Materiale(
      id: data.id.present ? data.id.value : this.id,
      unidadId: data.unidadId.present ? data.unidadId.value : this.unidadId,
      titulo: data.titulo.present ? data.titulo.value : this.titulo,
      rutaLocal: data.rutaLocal.present ? data.rutaLocal.value : this.rutaLocal,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      textoExtraido: data.textoExtraido.present
          ? data.textoExtraido.value
          : this.textoExtraido,
      fechaSubida: data.fechaSubida.present
          ? data.fechaSubida.value
          : this.fechaSubida,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Materiale(')
          ..write('id: $id, ')
          ..write('unidadId: $unidadId, ')
          ..write('titulo: $titulo, ')
          ..write('rutaLocal: $rutaLocal, ')
          ..write('tipo: $tipo, ')
          ..write('textoExtraido: $textoExtraido, ')
          ..write('fechaSubida: $fechaSubida')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    unidadId,
    titulo,
    rutaLocal,
    tipo,
    textoExtraido,
    fechaSubida,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Materiale &&
          other.id == this.id &&
          other.unidadId == this.unidadId &&
          other.titulo == this.titulo &&
          other.rutaLocal == this.rutaLocal &&
          other.tipo == this.tipo &&
          other.textoExtraido == this.textoExtraido &&
          other.fechaSubida == this.fechaSubida);
}

class MaterialesCompanion extends UpdateCompanion<Materiale> {
  final Value<int> id;
  final Value<int> unidadId;
  final Value<String> titulo;
  final Value<String> rutaLocal;
  final Value<String> tipo;
  final Value<String> textoExtraido;
  final Value<DateTime> fechaSubida;
  const MaterialesCompanion({
    this.id = const Value.absent(),
    this.unidadId = const Value.absent(),
    this.titulo = const Value.absent(),
    this.rutaLocal = const Value.absent(),
    this.tipo = const Value.absent(),
    this.textoExtraido = const Value.absent(),
    this.fechaSubida = const Value.absent(),
  });
  MaterialesCompanion.insert({
    this.id = const Value.absent(),
    required int unidadId,
    required String titulo,
    required String rutaLocal,
    required String tipo,
    required String textoExtraido,
    this.fechaSubida = const Value.absent(),
  }) : unidadId = Value(unidadId),
       titulo = Value(titulo),
       rutaLocal = Value(rutaLocal),
       tipo = Value(tipo),
       textoExtraido = Value(textoExtraido);
  static Insertable<Materiale> custom({
    Expression<int>? id,
    Expression<int>? unidadId,
    Expression<String>? titulo,
    Expression<String>? rutaLocal,
    Expression<String>? tipo,
    Expression<String>? textoExtraido,
    Expression<DateTime>? fechaSubida,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (unidadId != null) 'unidad_id': unidadId,
      if (titulo != null) 'titulo': titulo,
      if (rutaLocal != null) 'ruta_local': rutaLocal,
      if (tipo != null) 'tipo': tipo,
      if (textoExtraido != null) 'texto_extraido': textoExtraido,
      if (fechaSubida != null) 'fecha_subida': fechaSubida,
    });
  }

  MaterialesCompanion copyWith({
    Value<int>? id,
    Value<int>? unidadId,
    Value<String>? titulo,
    Value<String>? rutaLocal,
    Value<String>? tipo,
    Value<String>? textoExtraido,
    Value<DateTime>? fechaSubida,
  }) {
    return MaterialesCompanion(
      id: id ?? this.id,
      unidadId: unidadId ?? this.unidadId,
      titulo: titulo ?? this.titulo,
      rutaLocal: rutaLocal ?? this.rutaLocal,
      tipo: tipo ?? this.tipo,
      textoExtraido: textoExtraido ?? this.textoExtraido,
      fechaSubida: fechaSubida ?? this.fechaSubida,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (unidadId.present) {
      map['unidad_id'] = Variable<int>(unidadId.value);
    }
    if (titulo.present) {
      map['titulo'] = Variable<String>(titulo.value);
    }
    if (rutaLocal.present) {
      map['ruta_local'] = Variable<String>(rutaLocal.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(tipo.value);
    }
    if (textoExtraido.present) {
      map['texto_extraido'] = Variable<String>(textoExtraido.value);
    }
    if (fechaSubida.present) {
      map['fecha_subida'] = Variable<DateTime>(fechaSubida.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MaterialesCompanion(')
          ..write('id: $id, ')
          ..write('unidadId: $unidadId, ')
          ..write('titulo: $titulo, ')
          ..write('rutaLocal: $rutaLocal, ')
          ..write('tipo: $tipo, ')
          ..write('textoExtraido: $textoExtraido, ')
          ..write('fechaSubida: $fechaSubida')
          ..write(')'))
        .toString();
  }
}

class $PreguntasTable extends Preguntas
    with TableInfo<$PreguntasTable, Pregunta> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PreguntasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _materialIdMeta = const VerificationMeta(
    'materialId',
  );
  @override
  late final GeneratedColumn<int> materialId = GeneratedColumn<int>(
    'material_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES materiales (id)',
    ),
  );
  static const VerificationMeta _unidadIdMeta = const VerificationMeta(
    'unidadId',
  );
  @override
  late final GeneratedColumn<int> unidadId = GeneratedColumn<int>(
    'unidad_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES unidades (id)',
    ),
  );
  static const VerificationMeta _tipoMeta = const VerificationMeta('tipo');
  @override
  late final GeneratedColumn<String> tipo = GeneratedColumn<String>(
    'tipo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _preguntaMeta = const VerificationMeta(
    'pregunta',
  );
  @override
  late final GeneratedColumn<String> pregunta = GeneratedColumn<String>(
    'pregunta',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _opcionesJsonMeta = const VerificationMeta(
    'opcionesJson',
  );
  @override
  late final GeneratedColumn<String> opcionesJson = GeneratedColumn<String>(
    'opciones_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _respuestaCorrectaMeta = const VerificationMeta(
    'respuestaCorrecta',
  );
  @override
  late final GeneratedColumn<String> respuestaCorrecta =
      GeneratedColumn<String>(
        'respuesta_correcta',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _explicacionMeta = const VerificationMeta(
    'explicacion',
  );
  @override
  late final GeneratedColumn<String> explicacion = GeneratedColumn<String>(
    'explicacion',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _conceptoClaveMeta = const VerificationMeta(
    'conceptoClave',
  );
  @override
  late final GeneratedColumn<String> conceptoClave = GeneratedColumn<String>(
    'concepto_clave',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('general'),
  );
  static const VerificationMeta _dificultadMeta = const VerificationMeta(
    'dificultad',
  );
  @override
  late final GeneratedColumn<String> dificultad = GeneratedColumn<String>(
    'dificultad',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('media'),
  );
  static const VerificationMeta _activaMeta = const VerificationMeta('activa');
  @override
  late final GeneratedColumn<bool> activa = GeneratedColumn<bool>(
    'activa',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("activa" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _editadaPorUsuarioMeta = const VerificationMeta(
    'editadaPorUsuario',
  );
  @override
  late final GeneratedColumn<bool> editadaPorUsuario = GeneratedColumn<bool>(
    'editada_por_usuario',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("editada_por_usuario" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    materialId,
    unidadId,
    tipo,
    pregunta,
    opcionesJson,
    respuestaCorrecta,
    explicacion,
    conceptoClave,
    dificultad,
    activa,
    editadaPorUsuario,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'preguntas';
  @override
  VerificationContext validateIntegrity(
    Insertable<Pregunta> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('material_id')) {
      context.handle(
        _materialIdMeta,
        materialId.isAcceptableOrUnknown(data['material_id']!, _materialIdMeta),
      );
    } else if (isInserting) {
      context.missing(_materialIdMeta);
    }
    if (data.containsKey('unidad_id')) {
      context.handle(
        _unidadIdMeta,
        unidadId.isAcceptableOrUnknown(data['unidad_id']!, _unidadIdMeta),
      );
    } else if (isInserting) {
      context.missing(_unidadIdMeta);
    }
    if (data.containsKey('tipo')) {
      context.handle(
        _tipoMeta,
        tipo.isAcceptableOrUnknown(data['tipo']!, _tipoMeta),
      );
    } else if (isInserting) {
      context.missing(_tipoMeta);
    }
    if (data.containsKey('pregunta')) {
      context.handle(
        _preguntaMeta,
        pregunta.isAcceptableOrUnknown(data['pregunta']!, _preguntaMeta),
      );
    } else if (isInserting) {
      context.missing(_preguntaMeta);
    }
    if (data.containsKey('opciones_json')) {
      context.handle(
        _opcionesJsonMeta,
        opcionesJson.isAcceptableOrUnknown(
          data['opciones_json']!,
          _opcionesJsonMeta,
        ),
      );
    }
    if (data.containsKey('respuesta_correcta')) {
      context.handle(
        _respuestaCorrectaMeta,
        respuestaCorrecta.isAcceptableOrUnknown(
          data['respuesta_correcta']!,
          _respuestaCorrectaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_respuestaCorrectaMeta);
    }
    if (data.containsKey('explicacion')) {
      context.handle(
        _explicacionMeta,
        explicacion.isAcceptableOrUnknown(
          data['explicacion']!,
          _explicacionMeta,
        ),
      );
    }
    if (data.containsKey('concepto_clave')) {
      context.handle(
        _conceptoClaveMeta,
        conceptoClave.isAcceptableOrUnknown(
          data['concepto_clave']!,
          _conceptoClaveMeta,
        ),
      );
    }
    if (data.containsKey('dificultad')) {
      context.handle(
        _dificultadMeta,
        dificultad.isAcceptableOrUnknown(data['dificultad']!, _dificultadMeta),
      );
    }
    if (data.containsKey('activa')) {
      context.handle(
        _activaMeta,
        activa.isAcceptableOrUnknown(data['activa']!, _activaMeta),
      );
    }
    if (data.containsKey('editada_por_usuario')) {
      context.handle(
        _editadaPorUsuarioMeta,
        editadaPorUsuario.isAcceptableOrUnknown(
          data['editada_por_usuario']!,
          _editadaPorUsuarioMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Pregunta map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Pregunta(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      materialId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}material_id'],
      )!,
      unidadId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unidad_id'],
      )!,
      tipo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo'],
      )!,
      pregunta: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pregunta'],
      )!,
      opcionesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}opciones_json'],
      ),
      respuestaCorrecta: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}respuesta_correcta'],
      )!,
      explicacion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}explicacion'],
      ),
      conceptoClave: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}concepto_clave'],
      )!,
      dificultad: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dificultad'],
      )!,
      activa: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}activa'],
      )!,
      editadaPorUsuario: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}editada_por_usuario'],
      )!,
    );
  }

  @override
  $PreguntasTable createAlias(String alias) {
    return $PreguntasTable(attachedDatabase, alias);
  }
}

class Pregunta extends DataClass implements Insertable<Pregunta> {
  final int id;
  final int materialId;
  final int unidadId;
  final String tipo;
  final String pregunta;
  final String? opcionesJson;
  final String respuestaCorrecta;
  final String? explicacion;
  final String conceptoClave;
  final String dificultad;
  final bool activa;
  final bool editadaPorUsuario;
  const Pregunta({
    required this.id,
    required this.materialId,
    required this.unidadId,
    required this.tipo,
    required this.pregunta,
    this.opcionesJson,
    required this.respuestaCorrecta,
    this.explicacion,
    required this.conceptoClave,
    required this.dificultad,
    required this.activa,
    required this.editadaPorUsuario,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['material_id'] = Variable<int>(materialId);
    map['unidad_id'] = Variable<int>(unidadId);
    map['tipo'] = Variable<String>(tipo);
    map['pregunta'] = Variable<String>(pregunta);
    if (!nullToAbsent || opcionesJson != null) {
      map['opciones_json'] = Variable<String>(opcionesJson);
    }
    map['respuesta_correcta'] = Variable<String>(respuestaCorrecta);
    if (!nullToAbsent || explicacion != null) {
      map['explicacion'] = Variable<String>(explicacion);
    }
    map['concepto_clave'] = Variable<String>(conceptoClave);
    map['dificultad'] = Variable<String>(dificultad);
    map['activa'] = Variable<bool>(activa);
    map['editada_por_usuario'] = Variable<bool>(editadaPorUsuario);
    return map;
  }

  PreguntasCompanion toCompanion(bool nullToAbsent) {
    return PreguntasCompanion(
      id: Value(id),
      materialId: Value(materialId),
      unidadId: Value(unidadId),
      tipo: Value(tipo),
      pregunta: Value(pregunta),
      opcionesJson: opcionesJson == null && nullToAbsent
          ? const Value.absent()
          : Value(opcionesJson),
      respuestaCorrecta: Value(respuestaCorrecta),
      explicacion: explicacion == null && nullToAbsent
          ? const Value.absent()
          : Value(explicacion),
      conceptoClave: Value(conceptoClave),
      dificultad: Value(dificultad),
      activa: Value(activa),
      editadaPorUsuario: Value(editadaPorUsuario),
    );
  }

  factory Pregunta.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Pregunta(
      id: serializer.fromJson<int>(json['id']),
      materialId: serializer.fromJson<int>(json['materialId']),
      unidadId: serializer.fromJson<int>(json['unidadId']),
      tipo: serializer.fromJson<String>(json['tipo']),
      pregunta: serializer.fromJson<String>(json['pregunta']),
      opcionesJson: serializer.fromJson<String?>(json['opcionesJson']),
      respuestaCorrecta: serializer.fromJson<String>(json['respuestaCorrecta']),
      explicacion: serializer.fromJson<String?>(json['explicacion']),
      conceptoClave: serializer.fromJson<String>(json['conceptoClave']),
      dificultad: serializer.fromJson<String>(json['dificultad']),
      activa: serializer.fromJson<bool>(json['activa']),
      editadaPorUsuario: serializer.fromJson<bool>(json['editadaPorUsuario']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'materialId': serializer.toJson<int>(materialId),
      'unidadId': serializer.toJson<int>(unidadId),
      'tipo': serializer.toJson<String>(tipo),
      'pregunta': serializer.toJson<String>(pregunta),
      'opcionesJson': serializer.toJson<String?>(opcionesJson),
      'respuestaCorrecta': serializer.toJson<String>(respuestaCorrecta),
      'explicacion': serializer.toJson<String?>(explicacion),
      'conceptoClave': serializer.toJson<String>(conceptoClave),
      'dificultad': serializer.toJson<String>(dificultad),
      'activa': serializer.toJson<bool>(activa),
      'editadaPorUsuario': serializer.toJson<bool>(editadaPorUsuario),
    };
  }

  Pregunta copyWith({
    int? id,
    int? materialId,
    int? unidadId,
    String? tipo,
    String? pregunta,
    Value<String?> opcionesJson = const Value.absent(),
    String? respuestaCorrecta,
    Value<String?> explicacion = const Value.absent(),
    String? conceptoClave,
    String? dificultad,
    bool? activa,
    bool? editadaPorUsuario,
  }) => Pregunta(
    id: id ?? this.id,
    materialId: materialId ?? this.materialId,
    unidadId: unidadId ?? this.unidadId,
    tipo: tipo ?? this.tipo,
    pregunta: pregunta ?? this.pregunta,
    opcionesJson: opcionesJson.present ? opcionesJson.value : this.opcionesJson,
    respuestaCorrecta: respuestaCorrecta ?? this.respuestaCorrecta,
    explicacion: explicacion.present ? explicacion.value : this.explicacion,
    conceptoClave: conceptoClave ?? this.conceptoClave,
    dificultad: dificultad ?? this.dificultad,
    activa: activa ?? this.activa,
    editadaPorUsuario: editadaPorUsuario ?? this.editadaPorUsuario,
  );
  Pregunta copyWithCompanion(PreguntasCompanion data) {
    return Pregunta(
      id: data.id.present ? data.id.value : this.id,
      materialId: data.materialId.present
          ? data.materialId.value
          : this.materialId,
      unidadId: data.unidadId.present ? data.unidadId.value : this.unidadId,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      pregunta: data.pregunta.present ? data.pregunta.value : this.pregunta,
      opcionesJson: data.opcionesJson.present
          ? data.opcionesJson.value
          : this.opcionesJson,
      respuestaCorrecta: data.respuestaCorrecta.present
          ? data.respuestaCorrecta.value
          : this.respuestaCorrecta,
      explicacion: data.explicacion.present
          ? data.explicacion.value
          : this.explicacion,
      conceptoClave: data.conceptoClave.present
          ? data.conceptoClave.value
          : this.conceptoClave,
      dificultad: data.dificultad.present
          ? data.dificultad.value
          : this.dificultad,
      activa: data.activa.present ? data.activa.value : this.activa,
      editadaPorUsuario: data.editadaPorUsuario.present
          ? data.editadaPorUsuario.value
          : this.editadaPorUsuario,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Pregunta(')
          ..write('id: $id, ')
          ..write('materialId: $materialId, ')
          ..write('unidadId: $unidadId, ')
          ..write('tipo: $tipo, ')
          ..write('pregunta: $pregunta, ')
          ..write('opcionesJson: $opcionesJson, ')
          ..write('respuestaCorrecta: $respuestaCorrecta, ')
          ..write('explicacion: $explicacion, ')
          ..write('conceptoClave: $conceptoClave, ')
          ..write('dificultad: $dificultad, ')
          ..write('activa: $activa, ')
          ..write('editadaPorUsuario: $editadaPorUsuario')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    materialId,
    unidadId,
    tipo,
    pregunta,
    opcionesJson,
    respuestaCorrecta,
    explicacion,
    conceptoClave,
    dificultad,
    activa,
    editadaPorUsuario,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Pregunta &&
          other.id == this.id &&
          other.materialId == this.materialId &&
          other.unidadId == this.unidadId &&
          other.tipo == this.tipo &&
          other.pregunta == this.pregunta &&
          other.opcionesJson == this.opcionesJson &&
          other.respuestaCorrecta == this.respuestaCorrecta &&
          other.explicacion == this.explicacion &&
          other.conceptoClave == this.conceptoClave &&
          other.dificultad == this.dificultad &&
          other.activa == this.activa &&
          other.editadaPorUsuario == this.editadaPorUsuario);
}

class PreguntasCompanion extends UpdateCompanion<Pregunta> {
  final Value<int> id;
  final Value<int> materialId;
  final Value<int> unidadId;
  final Value<String> tipo;
  final Value<String> pregunta;
  final Value<String?> opcionesJson;
  final Value<String> respuestaCorrecta;
  final Value<String?> explicacion;
  final Value<String> conceptoClave;
  final Value<String> dificultad;
  final Value<bool> activa;
  final Value<bool> editadaPorUsuario;
  const PreguntasCompanion({
    this.id = const Value.absent(),
    this.materialId = const Value.absent(),
    this.unidadId = const Value.absent(),
    this.tipo = const Value.absent(),
    this.pregunta = const Value.absent(),
    this.opcionesJson = const Value.absent(),
    this.respuestaCorrecta = const Value.absent(),
    this.explicacion = const Value.absent(),
    this.conceptoClave = const Value.absent(),
    this.dificultad = const Value.absent(),
    this.activa = const Value.absent(),
    this.editadaPorUsuario = const Value.absent(),
  });
  PreguntasCompanion.insert({
    this.id = const Value.absent(),
    required int materialId,
    required int unidadId,
    required String tipo,
    required String pregunta,
    this.opcionesJson = const Value.absent(),
    required String respuestaCorrecta,
    this.explicacion = const Value.absent(),
    this.conceptoClave = const Value.absent(),
    this.dificultad = const Value.absent(),
    this.activa = const Value.absent(),
    this.editadaPorUsuario = const Value.absent(),
  }) : materialId = Value(materialId),
       unidadId = Value(unidadId),
       tipo = Value(tipo),
       pregunta = Value(pregunta),
       respuestaCorrecta = Value(respuestaCorrecta);
  static Insertable<Pregunta> custom({
    Expression<int>? id,
    Expression<int>? materialId,
    Expression<int>? unidadId,
    Expression<String>? tipo,
    Expression<String>? pregunta,
    Expression<String>? opcionesJson,
    Expression<String>? respuestaCorrecta,
    Expression<String>? explicacion,
    Expression<String>? conceptoClave,
    Expression<String>? dificultad,
    Expression<bool>? activa,
    Expression<bool>? editadaPorUsuario,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (materialId != null) 'material_id': materialId,
      if (unidadId != null) 'unidad_id': unidadId,
      if (tipo != null) 'tipo': tipo,
      if (pregunta != null) 'pregunta': pregunta,
      if (opcionesJson != null) 'opciones_json': opcionesJson,
      if (respuestaCorrecta != null) 'respuesta_correcta': respuestaCorrecta,
      if (explicacion != null) 'explicacion': explicacion,
      if (conceptoClave != null) 'concepto_clave': conceptoClave,
      if (dificultad != null) 'dificultad': dificultad,
      if (activa != null) 'activa': activa,
      if (editadaPorUsuario != null) 'editada_por_usuario': editadaPorUsuario,
    });
  }

  PreguntasCompanion copyWith({
    Value<int>? id,
    Value<int>? materialId,
    Value<int>? unidadId,
    Value<String>? tipo,
    Value<String>? pregunta,
    Value<String?>? opcionesJson,
    Value<String>? respuestaCorrecta,
    Value<String?>? explicacion,
    Value<String>? conceptoClave,
    Value<String>? dificultad,
    Value<bool>? activa,
    Value<bool>? editadaPorUsuario,
  }) {
    return PreguntasCompanion(
      id: id ?? this.id,
      materialId: materialId ?? this.materialId,
      unidadId: unidadId ?? this.unidadId,
      tipo: tipo ?? this.tipo,
      pregunta: pregunta ?? this.pregunta,
      opcionesJson: opcionesJson ?? this.opcionesJson,
      respuestaCorrecta: respuestaCorrecta ?? this.respuestaCorrecta,
      explicacion: explicacion ?? this.explicacion,
      conceptoClave: conceptoClave ?? this.conceptoClave,
      dificultad: dificultad ?? this.dificultad,
      activa: activa ?? this.activa,
      editadaPorUsuario: editadaPorUsuario ?? this.editadaPorUsuario,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (materialId.present) {
      map['material_id'] = Variable<int>(materialId.value);
    }
    if (unidadId.present) {
      map['unidad_id'] = Variable<int>(unidadId.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(tipo.value);
    }
    if (pregunta.present) {
      map['pregunta'] = Variable<String>(pregunta.value);
    }
    if (opcionesJson.present) {
      map['opciones_json'] = Variable<String>(opcionesJson.value);
    }
    if (respuestaCorrecta.present) {
      map['respuesta_correcta'] = Variable<String>(respuestaCorrecta.value);
    }
    if (explicacion.present) {
      map['explicacion'] = Variable<String>(explicacion.value);
    }
    if (conceptoClave.present) {
      map['concepto_clave'] = Variable<String>(conceptoClave.value);
    }
    if (dificultad.present) {
      map['dificultad'] = Variable<String>(dificultad.value);
    }
    if (activa.present) {
      map['activa'] = Variable<bool>(activa.value);
    }
    if (editadaPorUsuario.present) {
      map['editada_por_usuario'] = Variable<bool>(editadaPorUsuario.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PreguntasCompanion(')
          ..write('id: $id, ')
          ..write('materialId: $materialId, ')
          ..write('unidadId: $unidadId, ')
          ..write('tipo: $tipo, ')
          ..write('pregunta: $pregunta, ')
          ..write('opcionesJson: $opcionesJson, ')
          ..write('respuestaCorrecta: $respuestaCorrecta, ')
          ..write('explicacion: $explicacion, ')
          ..write('conceptoClave: $conceptoClave, ')
          ..write('dificultad: $dificultad, ')
          ..write('activa: $activa, ')
          ..write('editadaPorUsuario: $editadaPorUsuario')
          ..write(')'))
        .toString();
  }
}

class $FlashcardsTable extends Flashcards
    with TableInfo<$FlashcardsTable, Flashcard> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FlashcardsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _materialIdMeta = const VerificationMeta(
    'materialId',
  );
  @override
  late final GeneratedColumn<int> materialId = GeneratedColumn<int>(
    'material_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES materiales (id)',
    ),
  );
  static const VerificationMeta _unidadIdMeta = const VerificationMeta(
    'unidadId',
  );
  @override
  late final GeneratedColumn<int> unidadId = GeneratedColumn<int>(
    'unidad_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES unidades (id)',
    ),
  );
  static const VerificationMeta _frenteMeta = const VerificationMeta('frente');
  @override
  late final GeneratedColumn<String> frente = GeneratedColumn<String>(
    'frente',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reversoMeta = const VerificationMeta(
    'reverso',
  );
  @override
  late final GeneratedColumn<String> reverso = GeneratedColumn<String>(
    'reverso',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _conceptoClaveMeta = const VerificationMeta(
    'conceptoClave',
  );
  @override
  late final GeneratedColumn<String> conceptoClave = GeneratedColumn<String>(
    'concepto_clave',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('general'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    materialId,
    unidadId,
    frente,
    reverso,
    conceptoClave,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'flashcards';
  @override
  VerificationContext validateIntegrity(
    Insertable<Flashcard> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('material_id')) {
      context.handle(
        _materialIdMeta,
        materialId.isAcceptableOrUnknown(data['material_id']!, _materialIdMeta),
      );
    }
    if (data.containsKey('unidad_id')) {
      context.handle(
        _unidadIdMeta,
        unidadId.isAcceptableOrUnknown(data['unidad_id']!, _unidadIdMeta),
      );
    } else if (isInserting) {
      context.missing(_unidadIdMeta);
    }
    if (data.containsKey('frente')) {
      context.handle(
        _frenteMeta,
        frente.isAcceptableOrUnknown(data['frente']!, _frenteMeta),
      );
    } else if (isInserting) {
      context.missing(_frenteMeta);
    }
    if (data.containsKey('reverso')) {
      context.handle(
        _reversoMeta,
        reverso.isAcceptableOrUnknown(data['reverso']!, _reversoMeta),
      );
    } else if (isInserting) {
      context.missing(_reversoMeta);
    }
    if (data.containsKey('concepto_clave')) {
      context.handle(
        _conceptoClaveMeta,
        conceptoClave.isAcceptableOrUnknown(
          data['concepto_clave']!,
          _conceptoClaveMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Flashcard map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Flashcard(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      materialId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}material_id'],
      ),
      unidadId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unidad_id'],
      )!,
      frente: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}frente'],
      )!,
      reverso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reverso'],
      )!,
      conceptoClave: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}concepto_clave'],
      )!,
    );
  }

  @override
  $FlashcardsTable createAlias(String alias) {
    return $FlashcardsTable(attachedDatabase, alias);
  }
}

class Flashcard extends DataClass implements Insertable<Flashcard> {
  final int id;
  final int? materialId;
  final int unidadId;
  final String frente;
  final String reverso;
  final String conceptoClave;
  const Flashcard({
    required this.id,
    this.materialId,
    required this.unidadId,
    required this.frente,
    required this.reverso,
    required this.conceptoClave,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || materialId != null) {
      map['material_id'] = Variable<int>(materialId);
    }
    map['unidad_id'] = Variable<int>(unidadId);
    map['frente'] = Variable<String>(frente);
    map['reverso'] = Variable<String>(reverso);
    map['concepto_clave'] = Variable<String>(conceptoClave);
    return map;
  }

  FlashcardsCompanion toCompanion(bool nullToAbsent) {
    return FlashcardsCompanion(
      id: Value(id),
      materialId: materialId == null && nullToAbsent
          ? const Value.absent()
          : Value(materialId),
      unidadId: Value(unidadId),
      frente: Value(frente),
      reverso: Value(reverso),
      conceptoClave: Value(conceptoClave),
    );
  }

  factory Flashcard.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Flashcard(
      id: serializer.fromJson<int>(json['id']),
      materialId: serializer.fromJson<int?>(json['materialId']),
      unidadId: serializer.fromJson<int>(json['unidadId']),
      frente: serializer.fromJson<String>(json['frente']),
      reverso: serializer.fromJson<String>(json['reverso']),
      conceptoClave: serializer.fromJson<String>(json['conceptoClave']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'materialId': serializer.toJson<int?>(materialId),
      'unidadId': serializer.toJson<int>(unidadId),
      'frente': serializer.toJson<String>(frente),
      'reverso': serializer.toJson<String>(reverso),
      'conceptoClave': serializer.toJson<String>(conceptoClave),
    };
  }

  Flashcard copyWith({
    int? id,
    Value<int?> materialId = const Value.absent(),
    int? unidadId,
    String? frente,
    String? reverso,
    String? conceptoClave,
  }) => Flashcard(
    id: id ?? this.id,
    materialId: materialId.present ? materialId.value : this.materialId,
    unidadId: unidadId ?? this.unidadId,
    frente: frente ?? this.frente,
    reverso: reverso ?? this.reverso,
    conceptoClave: conceptoClave ?? this.conceptoClave,
  );
  Flashcard copyWithCompanion(FlashcardsCompanion data) {
    return Flashcard(
      id: data.id.present ? data.id.value : this.id,
      materialId: data.materialId.present
          ? data.materialId.value
          : this.materialId,
      unidadId: data.unidadId.present ? data.unidadId.value : this.unidadId,
      frente: data.frente.present ? data.frente.value : this.frente,
      reverso: data.reverso.present ? data.reverso.value : this.reverso,
      conceptoClave: data.conceptoClave.present
          ? data.conceptoClave.value
          : this.conceptoClave,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Flashcard(')
          ..write('id: $id, ')
          ..write('materialId: $materialId, ')
          ..write('unidadId: $unidadId, ')
          ..write('frente: $frente, ')
          ..write('reverso: $reverso, ')
          ..write('conceptoClave: $conceptoClave')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, materialId, unidadId, frente, reverso, conceptoClave);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Flashcard &&
          other.id == this.id &&
          other.materialId == this.materialId &&
          other.unidadId == this.unidadId &&
          other.frente == this.frente &&
          other.reverso == this.reverso &&
          other.conceptoClave == this.conceptoClave);
}

class FlashcardsCompanion extends UpdateCompanion<Flashcard> {
  final Value<int> id;
  final Value<int?> materialId;
  final Value<int> unidadId;
  final Value<String> frente;
  final Value<String> reverso;
  final Value<String> conceptoClave;
  const FlashcardsCompanion({
    this.id = const Value.absent(),
    this.materialId = const Value.absent(),
    this.unidadId = const Value.absent(),
    this.frente = const Value.absent(),
    this.reverso = const Value.absent(),
    this.conceptoClave = const Value.absent(),
  });
  FlashcardsCompanion.insert({
    this.id = const Value.absent(),
    this.materialId = const Value.absent(),
    required int unidadId,
    required String frente,
    required String reverso,
    this.conceptoClave = const Value.absent(),
  }) : unidadId = Value(unidadId),
       frente = Value(frente),
       reverso = Value(reverso);
  static Insertable<Flashcard> custom({
    Expression<int>? id,
    Expression<int>? materialId,
    Expression<int>? unidadId,
    Expression<String>? frente,
    Expression<String>? reverso,
    Expression<String>? conceptoClave,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (materialId != null) 'material_id': materialId,
      if (unidadId != null) 'unidad_id': unidadId,
      if (frente != null) 'frente': frente,
      if (reverso != null) 'reverso': reverso,
      if (conceptoClave != null) 'concepto_clave': conceptoClave,
    });
  }

  FlashcardsCompanion copyWith({
    Value<int>? id,
    Value<int?>? materialId,
    Value<int>? unidadId,
    Value<String>? frente,
    Value<String>? reverso,
    Value<String>? conceptoClave,
  }) {
    return FlashcardsCompanion(
      id: id ?? this.id,
      materialId: materialId ?? this.materialId,
      unidadId: unidadId ?? this.unidadId,
      frente: frente ?? this.frente,
      reverso: reverso ?? this.reverso,
      conceptoClave: conceptoClave ?? this.conceptoClave,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (materialId.present) {
      map['material_id'] = Variable<int>(materialId.value);
    }
    if (unidadId.present) {
      map['unidad_id'] = Variable<int>(unidadId.value);
    }
    if (frente.present) {
      map['frente'] = Variable<String>(frente.value);
    }
    if (reverso.present) {
      map['reverso'] = Variable<String>(reverso.value);
    }
    if (conceptoClave.present) {
      map['concepto_clave'] = Variable<String>(conceptoClave.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FlashcardsCompanion(')
          ..write('id: $id, ')
          ..write('materialId: $materialId, ')
          ..write('unidadId: $unidadId, ')
          ..write('frente: $frente, ')
          ..write('reverso: $reverso, ')
          ..write('conceptoClave: $conceptoClave')
          ..write(')'))
        .toString();
  }
}

class $IntentosTable extends Intentos with TableInfo<$IntentosTable, Intento> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IntentosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _preguntaIdMeta = const VerificationMeta(
    'preguntaId',
  );
  @override
  late final GeneratedColumn<int> preguntaId = GeneratedColumn<int>(
    'pregunta_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES preguntas (id)',
    ),
  );
  static const VerificationMeta _flashcardIdMeta = const VerificationMeta(
    'flashcardId',
  );
  @override
  late final GeneratedColumn<int> flashcardId = GeneratedColumn<int>(
    'flashcard_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES flashcards (id)',
    ),
  );
  static const VerificationMeta _acertoMeta = const VerificationMeta('acerto');
  @override
  late final GeneratedColumn<bool> acerto = GeneratedColumn<bool>(
    'acerto',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("acerto" IN (0, 1))',
    ),
  );
  static const VerificationMeta _respuestaDadaMeta = const VerificationMeta(
    'respuestaDada',
  );
  @override
  late final GeneratedColumn<String> respuestaDada = GeneratedColumn<String>(
    'respuesta_dada',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<DateTime> fecha = GeneratedColumn<DateTime>(
    'fecha',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    preguntaId,
    flashcardId,
    acerto,
    respuestaDada,
    fecha,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'intentos';
  @override
  VerificationContext validateIntegrity(
    Insertable<Intento> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('pregunta_id')) {
      context.handle(
        _preguntaIdMeta,
        preguntaId.isAcceptableOrUnknown(data['pregunta_id']!, _preguntaIdMeta),
      );
    }
    if (data.containsKey('flashcard_id')) {
      context.handle(
        _flashcardIdMeta,
        flashcardId.isAcceptableOrUnknown(
          data['flashcard_id']!,
          _flashcardIdMeta,
        ),
      );
    }
    if (data.containsKey('acerto')) {
      context.handle(
        _acertoMeta,
        acerto.isAcceptableOrUnknown(data['acerto']!, _acertoMeta),
      );
    } else if (isInserting) {
      context.missing(_acertoMeta);
    }
    if (data.containsKey('respuesta_dada')) {
      context.handle(
        _respuestaDadaMeta,
        respuestaDada.isAcceptableOrUnknown(
          data['respuesta_dada']!,
          _respuestaDadaMeta,
        ),
      );
    }
    if (data.containsKey('fecha')) {
      context.handle(
        _fechaMeta,
        fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Intento map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Intento(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      preguntaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pregunta_id'],
      ),
      flashcardId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}flashcard_id'],
      ),
      acerto: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}acerto'],
      )!,
      respuestaDada: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}respuesta_dada'],
      ),
      fecha: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha'],
      )!,
    );
  }

  @override
  $IntentosTable createAlias(String alias) {
    return $IntentosTable(attachedDatabase, alias);
  }
}

class Intento extends DataClass implements Insertable<Intento> {
  final int id;
  final int? preguntaId;
  final int? flashcardId;
  final bool acerto;
  final String? respuestaDada;
  final DateTime fecha;
  const Intento({
    required this.id,
    this.preguntaId,
    this.flashcardId,
    required this.acerto,
    this.respuestaDada,
    required this.fecha,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || preguntaId != null) {
      map['pregunta_id'] = Variable<int>(preguntaId);
    }
    if (!nullToAbsent || flashcardId != null) {
      map['flashcard_id'] = Variable<int>(flashcardId);
    }
    map['acerto'] = Variable<bool>(acerto);
    if (!nullToAbsent || respuestaDada != null) {
      map['respuesta_dada'] = Variable<String>(respuestaDada);
    }
    map['fecha'] = Variable<DateTime>(fecha);
    return map;
  }

  IntentosCompanion toCompanion(bool nullToAbsent) {
    return IntentosCompanion(
      id: Value(id),
      preguntaId: preguntaId == null && nullToAbsent
          ? const Value.absent()
          : Value(preguntaId),
      flashcardId: flashcardId == null && nullToAbsent
          ? const Value.absent()
          : Value(flashcardId),
      acerto: Value(acerto),
      respuestaDada: respuestaDada == null && nullToAbsent
          ? const Value.absent()
          : Value(respuestaDada),
      fecha: Value(fecha),
    );
  }

  factory Intento.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Intento(
      id: serializer.fromJson<int>(json['id']),
      preguntaId: serializer.fromJson<int?>(json['preguntaId']),
      flashcardId: serializer.fromJson<int?>(json['flashcardId']),
      acerto: serializer.fromJson<bool>(json['acerto']),
      respuestaDada: serializer.fromJson<String?>(json['respuestaDada']),
      fecha: serializer.fromJson<DateTime>(json['fecha']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'preguntaId': serializer.toJson<int?>(preguntaId),
      'flashcardId': serializer.toJson<int?>(flashcardId),
      'acerto': serializer.toJson<bool>(acerto),
      'respuestaDada': serializer.toJson<String?>(respuestaDada),
      'fecha': serializer.toJson<DateTime>(fecha),
    };
  }

  Intento copyWith({
    int? id,
    Value<int?> preguntaId = const Value.absent(),
    Value<int?> flashcardId = const Value.absent(),
    bool? acerto,
    Value<String?> respuestaDada = const Value.absent(),
    DateTime? fecha,
  }) => Intento(
    id: id ?? this.id,
    preguntaId: preguntaId.present ? preguntaId.value : this.preguntaId,
    flashcardId: flashcardId.present ? flashcardId.value : this.flashcardId,
    acerto: acerto ?? this.acerto,
    respuestaDada: respuestaDada.present
        ? respuestaDada.value
        : this.respuestaDada,
    fecha: fecha ?? this.fecha,
  );
  Intento copyWithCompanion(IntentosCompanion data) {
    return Intento(
      id: data.id.present ? data.id.value : this.id,
      preguntaId: data.preguntaId.present
          ? data.preguntaId.value
          : this.preguntaId,
      flashcardId: data.flashcardId.present
          ? data.flashcardId.value
          : this.flashcardId,
      acerto: data.acerto.present ? data.acerto.value : this.acerto,
      respuestaDada: data.respuestaDada.present
          ? data.respuestaDada.value
          : this.respuestaDada,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Intento(')
          ..write('id: $id, ')
          ..write('preguntaId: $preguntaId, ')
          ..write('flashcardId: $flashcardId, ')
          ..write('acerto: $acerto, ')
          ..write('respuestaDada: $respuestaDada, ')
          ..write('fecha: $fecha')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, preguntaId, flashcardId, acerto, respuestaDada, fecha);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Intento &&
          other.id == this.id &&
          other.preguntaId == this.preguntaId &&
          other.flashcardId == this.flashcardId &&
          other.acerto == this.acerto &&
          other.respuestaDada == this.respuestaDada &&
          other.fecha == this.fecha);
}

class IntentosCompanion extends UpdateCompanion<Intento> {
  final Value<int> id;
  final Value<int?> preguntaId;
  final Value<int?> flashcardId;
  final Value<bool> acerto;
  final Value<String?> respuestaDada;
  final Value<DateTime> fecha;
  const IntentosCompanion({
    this.id = const Value.absent(),
    this.preguntaId = const Value.absent(),
    this.flashcardId = const Value.absent(),
    this.acerto = const Value.absent(),
    this.respuestaDada = const Value.absent(),
    this.fecha = const Value.absent(),
  });
  IntentosCompanion.insert({
    this.id = const Value.absent(),
    this.preguntaId = const Value.absent(),
    this.flashcardId = const Value.absent(),
    required bool acerto,
    this.respuestaDada = const Value.absent(),
    this.fecha = const Value.absent(),
  }) : acerto = Value(acerto);
  static Insertable<Intento> custom({
    Expression<int>? id,
    Expression<int>? preguntaId,
    Expression<int>? flashcardId,
    Expression<bool>? acerto,
    Expression<String>? respuestaDada,
    Expression<DateTime>? fecha,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (preguntaId != null) 'pregunta_id': preguntaId,
      if (flashcardId != null) 'flashcard_id': flashcardId,
      if (acerto != null) 'acerto': acerto,
      if (respuestaDada != null) 'respuesta_dada': respuestaDada,
      if (fecha != null) 'fecha': fecha,
    });
  }

  IntentosCompanion copyWith({
    Value<int>? id,
    Value<int?>? preguntaId,
    Value<int?>? flashcardId,
    Value<bool>? acerto,
    Value<String?>? respuestaDada,
    Value<DateTime>? fecha,
  }) {
    return IntentosCompanion(
      id: id ?? this.id,
      preguntaId: preguntaId ?? this.preguntaId,
      flashcardId: flashcardId ?? this.flashcardId,
      acerto: acerto ?? this.acerto,
      respuestaDada: respuestaDada ?? this.respuestaDada,
      fecha: fecha ?? this.fecha,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (preguntaId.present) {
      map['pregunta_id'] = Variable<int>(preguntaId.value);
    }
    if (flashcardId.present) {
      map['flashcard_id'] = Variable<int>(flashcardId.value);
    }
    if (acerto.present) {
      map['acerto'] = Variable<bool>(acerto.value);
    }
    if (respuestaDada.present) {
      map['respuesta_dada'] = Variable<String>(respuestaDada.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<DateTime>(fecha.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IntentosCompanion(')
          ..write('id: $id, ')
          ..write('preguntaId: $preguntaId, ')
          ..write('flashcardId: $flashcardId, ')
          ..write('acerto: $acerto, ')
          ..write('respuestaDada: $respuestaDada, ')
          ..write('fecha: $fecha')
          ..write(')'))
        .toString();
  }
}

class $SrsTarjetasTable extends SrsTarjetas
    with TableInfo<$SrsTarjetasTable, SrsTarjeta> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SrsTarjetasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _preguntaIdMeta = const VerificationMeta(
    'preguntaId',
  );
  @override
  late final GeneratedColumn<int> preguntaId = GeneratedColumn<int>(
    'pregunta_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES preguntas (id)',
    ),
  );
  static const VerificationMeta _flashcardIdMeta = const VerificationMeta(
    'flashcardId',
  );
  @override
  late final GeneratedColumn<int> flashcardId = GeneratedColumn<int>(
    'flashcard_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES flashcards (id)',
    ),
  );
  static const VerificationMeta _intervaloDiasMeta = const VerificationMeta(
    'intervaloDias',
  );
  @override
  late final GeneratedColumn<double> intervaloDias = GeneratedColumn<double>(
    'intervalo_dias',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _easeFactorMeta = const VerificationMeta(
    'easeFactor',
  );
  @override
  late final GeneratedColumn<double> easeFactor = GeneratedColumn<double>(
    'ease_factor',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(2.5),
  );
  static const VerificationMeta _repeticionesMeta = const VerificationMeta(
    'repeticiones',
  );
  @override
  late final GeneratedColumn<int> repeticiones = GeneratedColumn<int>(
    'repeticiones',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _proximoRepasoMeta = const VerificationMeta(
    'proximoRepaso',
  );
  @override
  late final GeneratedColumn<DateTime> proximoRepaso =
      GeneratedColumn<DateTime>(
        'proximo_repaso',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    preguntaId,
    flashcardId,
    intervaloDias,
    easeFactor,
    repeticiones,
    proximoRepaso,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'srs_tarjetas';
  @override
  VerificationContext validateIntegrity(
    Insertable<SrsTarjeta> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('pregunta_id')) {
      context.handle(
        _preguntaIdMeta,
        preguntaId.isAcceptableOrUnknown(data['pregunta_id']!, _preguntaIdMeta),
      );
    }
    if (data.containsKey('flashcard_id')) {
      context.handle(
        _flashcardIdMeta,
        flashcardId.isAcceptableOrUnknown(
          data['flashcard_id']!,
          _flashcardIdMeta,
        ),
      );
    }
    if (data.containsKey('intervalo_dias')) {
      context.handle(
        _intervaloDiasMeta,
        intervaloDias.isAcceptableOrUnknown(
          data['intervalo_dias']!,
          _intervaloDiasMeta,
        ),
      );
    }
    if (data.containsKey('ease_factor')) {
      context.handle(
        _easeFactorMeta,
        easeFactor.isAcceptableOrUnknown(data['ease_factor']!, _easeFactorMeta),
      );
    }
    if (data.containsKey('repeticiones')) {
      context.handle(
        _repeticionesMeta,
        repeticiones.isAcceptableOrUnknown(
          data['repeticiones']!,
          _repeticionesMeta,
        ),
      );
    }
    if (data.containsKey('proximo_repaso')) {
      context.handle(
        _proximoRepasoMeta,
        proximoRepaso.isAcceptableOrUnknown(
          data['proximo_repaso']!,
          _proximoRepasoMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SrsTarjeta map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SrsTarjeta(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      preguntaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pregunta_id'],
      ),
      flashcardId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}flashcard_id'],
      ),
      intervaloDias: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}intervalo_dias'],
      )!,
      easeFactor: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ease_factor'],
      )!,
      repeticiones: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}repeticiones'],
      )!,
      proximoRepaso: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}proximo_repaso'],
      )!,
    );
  }

  @override
  $SrsTarjetasTable createAlias(String alias) {
    return $SrsTarjetasTable(attachedDatabase, alias);
  }
}

class SrsTarjeta extends DataClass implements Insertable<SrsTarjeta> {
  final int id;
  final int? preguntaId;
  final int? flashcardId;
  final double intervaloDias;
  final double easeFactor;
  final int repeticiones;
  final DateTime proximoRepaso;
  const SrsTarjeta({
    required this.id,
    this.preguntaId,
    this.flashcardId,
    required this.intervaloDias,
    required this.easeFactor,
    required this.repeticiones,
    required this.proximoRepaso,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || preguntaId != null) {
      map['pregunta_id'] = Variable<int>(preguntaId);
    }
    if (!nullToAbsent || flashcardId != null) {
      map['flashcard_id'] = Variable<int>(flashcardId);
    }
    map['intervalo_dias'] = Variable<double>(intervaloDias);
    map['ease_factor'] = Variable<double>(easeFactor);
    map['repeticiones'] = Variable<int>(repeticiones);
    map['proximo_repaso'] = Variable<DateTime>(proximoRepaso);
    return map;
  }

  SrsTarjetasCompanion toCompanion(bool nullToAbsent) {
    return SrsTarjetasCompanion(
      id: Value(id),
      preguntaId: preguntaId == null && nullToAbsent
          ? const Value.absent()
          : Value(preguntaId),
      flashcardId: flashcardId == null && nullToAbsent
          ? const Value.absent()
          : Value(flashcardId),
      intervaloDias: Value(intervaloDias),
      easeFactor: Value(easeFactor),
      repeticiones: Value(repeticiones),
      proximoRepaso: Value(proximoRepaso),
    );
  }

  factory SrsTarjeta.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SrsTarjeta(
      id: serializer.fromJson<int>(json['id']),
      preguntaId: serializer.fromJson<int?>(json['preguntaId']),
      flashcardId: serializer.fromJson<int?>(json['flashcardId']),
      intervaloDias: serializer.fromJson<double>(json['intervaloDias']),
      easeFactor: serializer.fromJson<double>(json['easeFactor']),
      repeticiones: serializer.fromJson<int>(json['repeticiones']),
      proximoRepaso: serializer.fromJson<DateTime>(json['proximoRepaso']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'preguntaId': serializer.toJson<int?>(preguntaId),
      'flashcardId': serializer.toJson<int?>(flashcardId),
      'intervaloDias': serializer.toJson<double>(intervaloDias),
      'easeFactor': serializer.toJson<double>(easeFactor),
      'repeticiones': serializer.toJson<int>(repeticiones),
      'proximoRepaso': serializer.toJson<DateTime>(proximoRepaso),
    };
  }

  SrsTarjeta copyWith({
    int? id,
    Value<int?> preguntaId = const Value.absent(),
    Value<int?> flashcardId = const Value.absent(),
    double? intervaloDias,
    double? easeFactor,
    int? repeticiones,
    DateTime? proximoRepaso,
  }) => SrsTarjeta(
    id: id ?? this.id,
    preguntaId: preguntaId.present ? preguntaId.value : this.preguntaId,
    flashcardId: flashcardId.present ? flashcardId.value : this.flashcardId,
    intervaloDias: intervaloDias ?? this.intervaloDias,
    easeFactor: easeFactor ?? this.easeFactor,
    repeticiones: repeticiones ?? this.repeticiones,
    proximoRepaso: proximoRepaso ?? this.proximoRepaso,
  );
  SrsTarjeta copyWithCompanion(SrsTarjetasCompanion data) {
    return SrsTarjeta(
      id: data.id.present ? data.id.value : this.id,
      preguntaId: data.preguntaId.present
          ? data.preguntaId.value
          : this.preguntaId,
      flashcardId: data.flashcardId.present
          ? data.flashcardId.value
          : this.flashcardId,
      intervaloDias: data.intervaloDias.present
          ? data.intervaloDias.value
          : this.intervaloDias,
      easeFactor: data.easeFactor.present
          ? data.easeFactor.value
          : this.easeFactor,
      repeticiones: data.repeticiones.present
          ? data.repeticiones.value
          : this.repeticiones,
      proximoRepaso: data.proximoRepaso.present
          ? data.proximoRepaso.value
          : this.proximoRepaso,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SrsTarjeta(')
          ..write('id: $id, ')
          ..write('preguntaId: $preguntaId, ')
          ..write('flashcardId: $flashcardId, ')
          ..write('intervaloDias: $intervaloDias, ')
          ..write('easeFactor: $easeFactor, ')
          ..write('repeticiones: $repeticiones, ')
          ..write('proximoRepaso: $proximoRepaso')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    preguntaId,
    flashcardId,
    intervaloDias,
    easeFactor,
    repeticiones,
    proximoRepaso,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SrsTarjeta &&
          other.id == this.id &&
          other.preguntaId == this.preguntaId &&
          other.flashcardId == this.flashcardId &&
          other.intervaloDias == this.intervaloDias &&
          other.easeFactor == this.easeFactor &&
          other.repeticiones == this.repeticiones &&
          other.proximoRepaso == this.proximoRepaso);
}

class SrsTarjetasCompanion extends UpdateCompanion<SrsTarjeta> {
  final Value<int> id;
  final Value<int?> preguntaId;
  final Value<int?> flashcardId;
  final Value<double> intervaloDias;
  final Value<double> easeFactor;
  final Value<int> repeticiones;
  final Value<DateTime> proximoRepaso;
  const SrsTarjetasCompanion({
    this.id = const Value.absent(),
    this.preguntaId = const Value.absent(),
    this.flashcardId = const Value.absent(),
    this.intervaloDias = const Value.absent(),
    this.easeFactor = const Value.absent(),
    this.repeticiones = const Value.absent(),
    this.proximoRepaso = const Value.absent(),
  });
  SrsTarjetasCompanion.insert({
    this.id = const Value.absent(),
    this.preguntaId = const Value.absent(),
    this.flashcardId = const Value.absent(),
    this.intervaloDias = const Value.absent(),
    this.easeFactor = const Value.absent(),
    this.repeticiones = const Value.absent(),
    this.proximoRepaso = const Value.absent(),
  });
  static Insertable<SrsTarjeta> custom({
    Expression<int>? id,
    Expression<int>? preguntaId,
    Expression<int>? flashcardId,
    Expression<double>? intervaloDias,
    Expression<double>? easeFactor,
    Expression<int>? repeticiones,
    Expression<DateTime>? proximoRepaso,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (preguntaId != null) 'pregunta_id': preguntaId,
      if (flashcardId != null) 'flashcard_id': flashcardId,
      if (intervaloDias != null) 'intervalo_dias': intervaloDias,
      if (easeFactor != null) 'ease_factor': easeFactor,
      if (repeticiones != null) 'repeticiones': repeticiones,
      if (proximoRepaso != null) 'proximo_repaso': proximoRepaso,
    });
  }

  SrsTarjetasCompanion copyWith({
    Value<int>? id,
    Value<int?>? preguntaId,
    Value<int?>? flashcardId,
    Value<double>? intervaloDias,
    Value<double>? easeFactor,
    Value<int>? repeticiones,
    Value<DateTime>? proximoRepaso,
  }) {
    return SrsTarjetasCompanion(
      id: id ?? this.id,
      preguntaId: preguntaId ?? this.preguntaId,
      flashcardId: flashcardId ?? this.flashcardId,
      intervaloDias: intervaloDias ?? this.intervaloDias,
      easeFactor: easeFactor ?? this.easeFactor,
      repeticiones: repeticiones ?? this.repeticiones,
      proximoRepaso: proximoRepaso ?? this.proximoRepaso,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (preguntaId.present) {
      map['pregunta_id'] = Variable<int>(preguntaId.value);
    }
    if (flashcardId.present) {
      map['flashcard_id'] = Variable<int>(flashcardId.value);
    }
    if (intervaloDias.present) {
      map['intervalo_dias'] = Variable<double>(intervaloDias.value);
    }
    if (easeFactor.present) {
      map['ease_factor'] = Variable<double>(easeFactor.value);
    }
    if (repeticiones.present) {
      map['repeticiones'] = Variable<int>(repeticiones.value);
    }
    if (proximoRepaso.present) {
      map['proximo_repaso'] = Variable<DateTime>(proximoRepaso.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SrsTarjetasCompanion(')
          ..write('id: $id, ')
          ..write('preguntaId: $preguntaId, ')
          ..write('flashcardId: $flashcardId, ')
          ..write('intervaloDias: $intervaloDias, ')
          ..write('easeFactor: $easeFactor, ')
          ..write('repeticiones: $repeticiones, ')
          ..write('proximoRepaso: $proximoRepaso')
          ..write(')'))
        .toString();
  }
}

class $LogrosTable extends Logros with TableInfo<$LogrosTable, Logro> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LogrosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _tipoMeta = const VerificationMeta('tipo');
  @override
  late final GeneratedColumn<String> tipo = GeneratedColumn<String>(
    'tipo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<DateTime> fecha = GeneratedColumn<DateTime>(
    'fecha',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _metadataJsonMeta = const VerificationMeta(
    'metadataJson',
  );
  @override
  late final GeneratedColumn<String> metadataJson = GeneratedColumn<String>(
    'metadata_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, tipo, fecha, metadataJson];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'logros';
  @override
  VerificationContext validateIntegrity(
    Insertable<Logro> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('tipo')) {
      context.handle(
        _tipoMeta,
        tipo.isAcceptableOrUnknown(data['tipo']!, _tipoMeta),
      );
    } else if (isInserting) {
      context.missing(_tipoMeta);
    }
    if (data.containsKey('fecha')) {
      context.handle(
        _fechaMeta,
        fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta),
      );
    }
    if (data.containsKey('metadata_json')) {
      context.handle(
        _metadataJsonMeta,
        metadataJson.isAcceptableOrUnknown(
          data['metadata_json']!,
          _metadataJsonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Logro map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Logro(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      tipo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo'],
      )!,
      fecha: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha'],
      )!,
      metadataJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}metadata_json'],
      ),
    );
  }

  @override
  $LogrosTable createAlias(String alias) {
    return $LogrosTable(attachedDatabase, alias);
  }
}

class Logro extends DataClass implements Insertable<Logro> {
  final int id;
  final String tipo;
  final DateTime fecha;
  final String? metadataJson;
  const Logro({
    required this.id,
    required this.tipo,
    required this.fecha,
    this.metadataJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['tipo'] = Variable<String>(tipo);
    map['fecha'] = Variable<DateTime>(fecha);
    if (!nullToAbsent || metadataJson != null) {
      map['metadata_json'] = Variable<String>(metadataJson);
    }
    return map;
  }

  LogrosCompanion toCompanion(bool nullToAbsent) {
    return LogrosCompanion(
      id: Value(id),
      tipo: Value(tipo),
      fecha: Value(fecha),
      metadataJson: metadataJson == null && nullToAbsent
          ? const Value.absent()
          : Value(metadataJson),
    );
  }

  factory Logro.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Logro(
      id: serializer.fromJson<int>(json['id']),
      tipo: serializer.fromJson<String>(json['tipo']),
      fecha: serializer.fromJson<DateTime>(json['fecha']),
      metadataJson: serializer.fromJson<String?>(json['metadataJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'tipo': serializer.toJson<String>(tipo),
      'fecha': serializer.toJson<DateTime>(fecha),
      'metadataJson': serializer.toJson<String?>(metadataJson),
    };
  }

  Logro copyWith({
    int? id,
    String? tipo,
    DateTime? fecha,
    Value<String?> metadataJson = const Value.absent(),
  }) => Logro(
    id: id ?? this.id,
    tipo: tipo ?? this.tipo,
    fecha: fecha ?? this.fecha,
    metadataJson: metadataJson.present ? metadataJson.value : this.metadataJson,
  );
  Logro copyWithCompanion(LogrosCompanion data) {
    return Logro(
      id: data.id.present ? data.id.value : this.id,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
      metadataJson: data.metadataJson.present
          ? data.metadataJson.value
          : this.metadataJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Logro(')
          ..write('id: $id, ')
          ..write('tipo: $tipo, ')
          ..write('fecha: $fecha, ')
          ..write('metadataJson: $metadataJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, tipo, fecha, metadataJson);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Logro &&
          other.id == this.id &&
          other.tipo == this.tipo &&
          other.fecha == this.fecha &&
          other.metadataJson == this.metadataJson);
}

class LogrosCompanion extends UpdateCompanion<Logro> {
  final Value<int> id;
  final Value<String> tipo;
  final Value<DateTime> fecha;
  final Value<String?> metadataJson;
  const LogrosCompanion({
    this.id = const Value.absent(),
    this.tipo = const Value.absent(),
    this.fecha = const Value.absent(),
    this.metadataJson = const Value.absent(),
  });
  LogrosCompanion.insert({
    this.id = const Value.absent(),
    required String tipo,
    this.fecha = const Value.absent(),
    this.metadataJson = const Value.absent(),
  }) : tipo = Value(tipo);
  static Insertable<Logro> custom({
    Expression<int>? id,
    Expression<String>? tipo,
    Expression<DateTime>? fecha,
    Expression<String>? metadataJson,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tipo != null) 'tipo': tipo,
      if (fecha != null) 'fecha': fecha,
      if (metadataJson != null) 'metadata_json': metadataJson,
    });
  }

  LogrosCompanion copyWith({
    Value<int>? id,
    Value<String>? tipo,
    Value<DateTime>? fecha,
    Value<String?>? metadataJson,
  }) {
    return LogrosCompanion(
      id: id ?? this.id,
      tipo: tipo ?? this.tipo,
      fecha: fecha ?? this.fecha,
      metadataJson: metadataJson ?? this.metadataJson,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(tipo.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<DateTime>(fecha.value);
    }
    if (metadataJson.present) {
      map['metadata_json'] = Variable<String>(metadataJson.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LogrosCompanion(')
          ..write('id: $id, ')
          ..write('tipo: $tipo, ')
          ..write('fecha: $fecha, ')
          ..write('metadataJson: $metadataJson')
          ..write(')'))
        .toString();
  }
}

class $AppMetaTable extends AppMeta with TableInfo<$AppMetaTable, AppMetaData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppMetaTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_meta';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppMetaData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  AppMetaData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppMetaData(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $AppMetaTable createAlias(String alias) {
    return $AppMetaTable(attachedDatabase, alias);
  }
}

class AppMetaData extends DataClass implements Insertable<AppMetaData> {
  final String key;
  final String value;
  const AppMetaData({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  AppMetaCompanion toCompanion(bool nullToAbsent) {
    return AppMetaCompanion(key: Value(key), value: Value(value));
  }

  factory AppMetaData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppMetaData(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  AppMetaData copyWith({String? key, String? value}) =>
      AppMetaData(key: key ?? this.key, value: value ?? this.value);
  AppMetaData copyWithCompanion(AppMetaCompanion data) {
    return AppMetaData(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppMetaData(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppMetaData &&
          other.key == this.key &&
          other.value == this.value);
}

class AppMetaCompanion extends UpdateCompanion<AppMetaData> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const AppMetaCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppMetaCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<AppMetaData> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppMetaCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return AppMetaCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppMetaCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $PerfilTable perfil = $PerfilTable(this);
  late final $CiclosTable ciclos = $CiclosTable(this);
  late final $CursosTable cursos = $CursosTable(this);
  late final $UnidadesTable unidades = $UnidadesTable(this);
  late final $MaterialesTable materiales = $MaterialesTable(this);
  late final $PreguntasTable preguntas = $PreguntasTable(this);
  late final $FlashcardsTable flashcards = $FlashcardsTable(this);
  late final $IntentosTable intentos = $IntentosTable(this);
  late final $SrsTarjetasTable srsTarjetas = $SrsTarjetasTable(this);
  late final $LogrosTable logros = $LogrosTable(this);
  late final $AppMetaTable appMeta = $AppMetaTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    perfil,
    ciclos,
    cursos,
    unidades,
    materiales,
    preguntas,
    flashcards,
    intentos,
    srsTarjetas,
    logros,
    appMeta,
  ];
}

typedef $$PerfilTableCreateCompanionBuilder =
    PerfilCompanion Function({
      Value<int> id,
      required String nombre,
      required String cicloActual,
      Value<int> metaDiariaMinutos,
      Value<int> rachaDias,
      Value<int> minutosHoy,
      Value<DateTime?> ultimoEstudio,
      Value<DateTime?> ultimoDiaRacha,
      Value<bool> temaOscuro,
    });
typedef $$PerfilTableUpdateCompanionBuilder =
    PerfilCompanion Function({
      Value<int> id,
      Value<String> nombre,
      Value<String> cicloActual,
      Value<int> metaDiariaMinutos,
      Value<int> rachaDias,
      Value<int> minutosHoy,
      Value<DateTime?> ultimoEstudio,
      Value<DateTime?> ultimoDiaRacha,
      Value<bool> temaOscuro,
    });

class $$PerfilTableFilterComposer
    extends Composer<_$AppDatabase, $PerfilTable> {
  $$PerfilTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cicloActual => $composableBuilder(
    column: $table.cicloActual,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get metaDiariaMinutos => $composableBuilder(
    column: $table.metaDiariaMinutos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rachaDias => $composableBuilder(
    column: $table.rachaDias,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minutosHoy => $composableBuilder(
    column: $table.minutosHoy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get ultimoEstudio => $composableBuilder(
    column: $table.ultimoEstudio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get ultimoDiaRacha => $composableBuilder(
    column: $table.ultimoDiaRacha,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get temaOscuro => $composableBuilder(
    column: $table.temaOscuro,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PerfilTableOrderingComposer
    extends Composer<_$AppDatabase, $PerfilTable> {
  $$PerfilTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cicloActual => $composableBuilder(
    column: $table.cicloActual,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get metaDiariaMinutos => $composableBuilder(
    column: $table.metaDiariaMinutos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rachaDias => $composableBuilder(
    column: $table.rachaDias,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minutosHoy => $composableBuilder(
    column: $table.minutosHoy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get ultimoEstudio => $composableBuilder(
    column: $table.ultimoEstudio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get ultimoDiaRacha => $composableBuilder(
    column: $table.ultimoDiaRacha,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get temaOscuro => $composableBuilder(
    column: $table.temaOscuro,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PerfilTableAnnotationComposer
    extends Composer<_$AppDatabase, $PerfilTable> {
  $$PerfilTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<String> get cicloActual => $composableBuilder(
    column: $table.cicloActual,
    builder: (column) => column,
  );

  GeneratedColumn<int> get metaDiariaMinutos => $composableBuilder(
    column: $table.metaDiariaMinutos,
    builder: (column) => column,
  );

  GeneratedColumn<int> get rachaDias =>
      $composableBuilder(column: $table.rachaDias, builder: (column) => column);

  GeneratedColumn<int> get minutosHoy => $composableBuilder(
    column: $table.minutosHoy,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get ultimoEstudio => $composableBuilder(
    column: $table.ultimoEstudio,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get ultimoDiaRacha => $composableBuilder(
    column: $table.ultimoDiaRacha,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get temaOscuro => $composableBuilder(
    column: $table.temaOscuro,
    builder: (column) => column,
  );
}

class $$PerfilTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PerfilTable,
          PerfilData,
          $$PerfilTableFilterComposer,
          $$PerfilTableOrderingComposer,
          $$PerfilTableAnnotationComposer,
          $$PerfilTableCreateCompanionBuilder,
          $$PerfilTableUpdateCompanionBuilder,
          (PerfilData, BaseReferences<_$AppDatabase, $PerfilTable, PerfilData>),
          PerfilData,
          PrefetchHooks Function()
        > {
  $$PerfilTableTableManager(_$AppDatabase db, $PerfilTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PerfilTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PerfilTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PerfilTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<String> cicloActual = const Value.absent(),
                Value<int> metaDiariaMinutos = const Value.absent(),
                Value<int> rachaDias = const Value.absent(),
                Value<int> minutosHoy = const Value.absent(),
                Value<DateTime?> ultimoEstudio = const Value.absent(),
                Value<DateTime?> ultimoDiaRacha = const Value.absent(),
                Value<bool> temaOscuro = const Value.absent(),
              }) => PerfilCompanion(
                id: id,
                nombre: nombre,
                cicloActual: cicloActual,
                metaDiariaMinutos: metaDiariaMinutos,
                rachaDias: rachaDias,
                minutosHoy: minutosHoy,
                ultimoEstudio: ultimoEstudio,
                ultimoDiaRacha: ultimoDiaRacha,
                temaOscuro: temaOscuro,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nombre,
                required String cicloActual,
                Value<int> metaDiariaMinutos = const Value.absent(),
                Value<int> rachaDias = const Value.absent(),
                Value<int> minutosHoy = const Value.absent(),
                Value<DateTime?> ultimoEstudio = const Value.absent(),
                Value<DateTime?> ultimoDiaRacha = const Value.absent(),
                Value<bool> temaOscuro = const Value.absent(),
              }) => PerfilCompanion.insert(
                id: id,
                nombre: nombre,
                cicloActual: cicloActual,
                metaDiariaMinutos: metaDiariaMinutos,
                rachaDias: rachaDias,
                minutosHoy: minutosHoy,
                ultimoEstudio: ultimoEstudio,
                ultimoDiaRacha: ultimoDiaRacha,
                temaOscuro: temaOscuro,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PerfilTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PerfilTable,
      PerfilData,
      $$PerfilTableFilterComposer,
      $$PerfilTableOrderingComposer,
      $$PerfilTableAnnotationComposer,
      $$PerfilTableCreateCompanionBuilder,
      $$PerfilTableUpdateCompanionBuilder,
      (PerfilData, BaseReferences<_$AppDatabase, $PerfilTable, PerfilData>),
      PerfilData,
      PrefetchHooks Function()
    >;
typedef $$CiclosTableCreateCompanionBuilder =
    CiclosCompanion Function({
      Value<int> id,
      required String numero,
      required int creditos,
    });
typedef $$CiclosTableUpdateCompanionBuilder =
    CiclosCompanion Function({
      Value<int> id,
      Value<String> numero,
      Value<int> creditos,
    });

final class $$CiclosTableReferences
    extends BaseReferences<_$AppDatabase, $CiclosTable, Ciclo> {
  $$CiclosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$CursosTable, List<Curso>> _cursosRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.cursos,
    aliasName: $_aliasNameGenerator(db.ciclos.id, db.cursos.cicloId),
  );

  $$CursosTableProcessedTableManager get cursosRefs {
    final manager = $$CursosTableTableManager(
      $_db,
      $_db.cursos,
    ).filter((f) => f.cicloId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_cursosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CiclosTableFilterComposer
    extends Composer<_$AppDatabase, $CiclosTable> {
  $$CiclosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get numero => $composableBuilder(
    column: $table.numero,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get creditos => $composableBuilder(
    column: $table.creditos,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> cursosRefs(
    Expression<bool> Function($$CursosTableFilterComposer f) f,
  ) {
    final $$CursosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.cursos,
      getReferencedColumn: (t) => t.cicloId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CursosTableFilterComposer(
            $db: $db,
            $table: $db.cursos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CiclosTableOrderingComposer
    extends Composer<_$AppDatabase, $CiclosTable> {
  $$CiclosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get numero => $composableBuilder(
    column: $table.numero,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get creditos => $composableBuilder(
    column: $table.creditos,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CiclosTableAnnotationComposer
    extends Composer<_$AppDatabase, $CiclosTable> {
  $$CiclosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get numero =>
      $composableBuilder(column: $table.numero, builder: (column) => column);

  GeneratedColumn<int> get creditos =>
      $composableBuilder(column: $table.creditos, builder: (column) => column);

  Expression<T> cursosRefs<T extends Object>(
    Expression<T> Function($$CursosTableAnnotationComposer a) f,
  ) {
    final $$CursosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.cursos,
      getReferencedColumn: (t) => t.cicloId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CursosTableAnnotationComposer(
            $db: $db,
            $table: $db.cursos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CiclosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CiclosTable,
          Ciclo,
          $$CiclosTableFilterComposer,
          $$CiclosTableOrderingComposer,
          $$CiclosTableAnnotationComposer,
          $$CiclosTableCreateCompanionBuilder,
          $$CiclosTableUpdateCompanionBuilder,
          (Ciclo, $$CiclosTableReferences),
          Ciclo,
          PrefetchHooks Function({bool cursosRefs})
        > {
  $$CiclosTableTableManager(_$AppDatabase db, $CiclosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CiclosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CiclosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CiclosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> numero = const Value.absent(),
                Value<int> creditos = const Value.absent(),
              }) => CiclosCompanion(id: id, numero: numero, creditos: creditos),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String numero,
                required int creditos,
              }) => CiclosCompanion.insert(
                id: id,
                numero: numero,
                creditos: creditos,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$CiclosTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({cursosRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (cursosRefs) db.cursos],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (cursosRefs)
                    await $_getPrefetchedData<Ciclo, $CiclosTable, Curso>(
                      currentTable: table,
                      referencedTable: $$CiclosTableReferences._cursosRefsTable(
                        db,
                      ),
                      managerFromTypedResult: (p0) =>
                          $$CiclosTableReferences(db, table, p0).cursosRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.cicloId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$CiclosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CiclosTable,
      Ciclo,
      $$CiclosTableFilterComposer,
      $$CiclosTableOrderingComposer,
      $$CiclosTableAnnotationComposer,
      $$CiclosTableCreateCompanionBuilder,
      $$CiclosTableUpdateCompanionBuilder,
      (Ciclo, $$CiclosTableReferences),
      Ciclo,
      PrefetchHooks Function({bool cursosRefs})
    >;
typedef $$CursosTableCreateCompanionBuilder =
    CursosCompanion Function({
      Value<int> id,
      required int cicloId,
      required String nombre,
      required int creditos,
      required String categoria,
      required String prioridad,
    });
typedef $$CursosTableUpdateCompanionBuilder =
    CursosCompanion Function({
      Value<int> id,
      Value<int> cicloId,
      Value<String> nombre,
      Value<int> creditos,
      Value<String> categoria,
      Value<String> prioridad,
    });

final class $$CursosTableReferences
    extends BaseReferences<_$AppDatabase, $CursosTable, Curso> {
  $$CursosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CiclosTable _cicloIdTable(_$AppDatabase db) => db.ciclos.createAlias(
    $_aliasNameGenerator(db.cursos.cicloId, db.ciclos.id),
  );

  $$CiclosTableProcessedTableManager get cicloId {
    final $_column = $_itemColumn<int>('ciclo_id')!;

    final manager = $$CiclosTableTableManager(
      $_db,
      $_db.ciclos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cicloIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$UnidadesTable, List<Unidade>> _unidadesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.unidades,
    aliasName: $_aliasNameGenerator(db.cursos.id, db.unidades.cursoId),
  );

  $$UnidadesTableProcessedTableManager get unidadesRefs {
    final manager = $$UnidadesTableTableManager(
      $_db,
      $_db.unidades,
    ).filter((f) => f.cursoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_unidadesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CursosTableFilterComposer
    extends Composer<_$AppDatabase, $CursosTable> {
  $$CursosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get creditos => $composableBuilder(
    column: $table.creditos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get categoria => $composableBuilder(
    column: $table.categoria,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get prioridad => $composableBuilder(
    column: $table.prioridad,
    builder: (column) => ColumnFilters(column),
  );

  $$CiclosTableFilterComposer get cicloId {
    final $$CiclosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cicloId,
      referencedTable: $db.ciclos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CiclosTableFilterComposer(
            $db: $db,
            $table: $db.ciclos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> unidadesRefs(
    Expression<bool> Function($$UnidadesTableFilterComposer f) f,
  ) {
    final $$UnidadesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.unidades,
      getReferencedColumn: (t) => t.cursoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UnidadesTableFilterComposer(
            $db: $db,
            $table: $db.unidades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CursosTableOrderingComposer
    extends Composer<_$AppDatabase, $CursosTable> {
  $$CursosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get creditos => $composableBuilder(
    column: $table.creditos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get categoria => $composableBuilder(
    column: $table.categoria,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get prioridad => $composableBuilder(
    column: $table.prioridad,
    builder: (column) => ColumnOrderings(column),
  );

  $$CiclosTableOrderingComposer get cicloId {
    final $$CiclosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cicloId,
      referencedTable: $db.ciclos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CiclosTableOrderingComposer(
            $db: $db,
            $table: $db.ciclos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CursosTableAnnotationComposer
    extends Composer<_$AppDatabase, $CursosTable> {
  $$CursosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<int> get creditos =>
      $composableBuilder(column: $table.creditos, builder: (column) => column);

  GeneratedColumn<String> get categoria =>
      $composableBuilder(column: $table.categoria, builder: (column) => column);

  GeneratedColumn<String> get prioridad =>
      $composableBuilder(column: $table.prioridad, builder: (column) => column);

  $$CiclosTableAnnotationComposer get cicloId {
    final $$CiclosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cicloId,
      referencedTable: $db.ciclos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CiclosTableAnnotationComposer(
            $db: $db,
            $table: $db.ciclos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> unidadesRefs<T extends Object>(
    Expression<T> Function($$UnidadesTableAnnotationComposer a) f,
  ) {
    final $$UnidadesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.unidades,
      getReferencedColumn: (t) => t.cursoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UnidadesTableAnnotationComposer(
            $db: $db,
            $table: $db.unidades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CursosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CursosTable,
          Curso,
          $$CursosTableFilterComposer,
          $$CursosTableOrderingComposer,
          $$CursosTableAnnotationComposer,
          $$CursosTableCreateCompanionBuilder,
          $$CursosTableUpdateCompanionBuilder,
          (Curso, $$CursosTableReferences),
          Curso,
          PrefetchHooks Function({bool cicloId, bool unidadesRefs})
        > {
  $$CursosTableTableManager(_$AppDatabase db, $CursosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CursosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CursosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CursosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> cicloId = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<int> creditos = const Value.absent(),
                Value<String> categoria = const Value.absent(),
                Value<String> prioridad = const Value.absent(),
              }) => CursosCompanion(
                id: id,
                cicloId: cicloId,
                nombre: nombre,
                creditos: creditos,
                categoria: categoria,
                prioridad: prioridad,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int cicloId,
                required String nombre,
                required int creditos,
                required String categoria,
                required String prioridad,
              }) => CursosCompanion.insert(
                id: id,
                cicloId: cicloId,
                nombre: nombre,
                creditos: creditos,
                categoria: categoria,
                prioridad: prioridad,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$CursosTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({cicloId = false, unidadesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (unidadesRefs) db.unidades],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (cicloId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.cicloId,
                                referencedTable: $$CursosTableReferences
                                    ._cicloIdTable(db),
                                referencedColumn: $$CursosTableReferences
                                    ._cicloIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (unidadesRefs)
                    await $_getPrefetchedData<Curso, $CursosTable, Unidade>(
                      currentTable: table,
                      referencedTable: $$CursosTableReferences
                          ._unidadesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$CursosTableReferences(db, table, p0).unidadesRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.cursoId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$CursosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CursosTable,
      Curso,
      $$CursosTableFilterComposer,
      $$CursosTableOrderingComposer,
      $$CursosTableAnnotationComposer,
      $$CursosTableCreateCompanionBuilder,
      $$CursosTableUpdateCompanionBuilder,
      (Curso, $$CursosTableReferences),
      Curso,
      PrefetchHooks Function({bool cicloId, bool unidadesRefs})
    >;
typedef $$UnidadesTableCreateCompanionBuilder =
    UnidadesCompanion Function({
      Value<int> id,
      required int cursoId,
      required String nombre,
      Value<int> orden,
    });
typedef $$UnidadesTableUpdateCompanionBuilder =
    UnidadesCompanion Function({
      Value<int> id,
      Value<int> cursoId,
      Value<String> nombre,
      Value<int> orden,
    });

final class $$UnidadesTableReferences
    extends BaseReferences<_$AppDatabase, $UnidadesTable, Unidade> {
  $$UnidadesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CursosTable _cursoIdTable(_$AppDatabase db) => db.cursos.createAlias(
    $_aliasNameGenerator(db.unidades.cursoId, db.cursos.id),
  );

  $$CursosTableProcessedTableManager get cursoId {
    final $_column = $_itemColumn<int>('curso_id')!;

    final manager = $$CursosTableTableManager(
      $_db,
      $_db.cursos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cursoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$MaterialesTable, List<Materiale>>
  _materialesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.materiales,
    aliasName: $_aliasNameGenerator(db.unidades.id, db.materiales.unidadId),
  );

  $$MaterialesTableProcessedTableManager get materialesRefs {
    final manager = $$MaterialesTableTableManager(
      $_db,
      $_db.materiales,
    ).filter((f) => f.unidadId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_materialesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PreguntasTable, List<Pregunta>>
  _preguntasRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.preguntas,
    aliasName: $_aliasNameGenerator(db.unidades.id, db.preguntas.unidadId),
  );

  $$PreguntasTableProcessedTableManager get preguntasRefs {
    final manager = $$PreguntasTableTableManager(
      $_db,
      $_db.preguntas,
    ).filter((f) => f.unidadId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_preguntasRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$FlashcardsTable, List<Flashcard>>
  _flashcardsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.flashcards,
    aliasName: $_aliasNameGenerator(db.unidades.id, db.flashcards.unidadId),
  );

  $$FlashcardsTableProcessedTableManager get flashcardsRefs {
    final manager = $$FlashcardsTableTableManager(
      $_db,
      $_db.flashcards,
    ).filter((f) => f.unidadId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_flashcardsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$UnidadesTableFilterComposer
    extends Composer<_$AppDatabase, $UnidadesTable> {
  $$UnidadesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get orden => $composableBuilder(
    column: $table.orden,
    builder: (column) => ColumnFilters(column),
  );

  $$CursosTableFilterComposer get cursoId {
    final $$CursosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cursoId,
      referencedTable: $db.cursos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CursosTableFilterComposer(
            $db: $db,
            $table: $db.cursos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> materialesRefs(
    Expression<bool> Function($$MaterialesTableFilterComposer f) f,
  ) {
    final $$MaterialesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.materiales,
      getReferencedColumn: (t) => t.unidadId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaterialesTableFilterComposer(
            $db: $db,
            $table: $db.materiales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> preguntasRefs(
    Expression<bool> Function($$PreguntasTableFilterComposer f) f,
  ) {
    final $$PreguntasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.preguntas,
      getReferencedColumn: (t) => t.unidadId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PreguntasTableFilterComposer(
            $db: $db,
            $table: $db.preguntas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> flashcardsRefs(
    Expression<bool> Function($$FlashcardsTableFilterComposer f) f,
  ) {
    final $$FlashcardsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.flashcards,
      getReferencedColumn: (t) => t.unidadId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlashcardsTableFilterComposer(
            $db: $db,
            $table: $db.flashcards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$UnidadesTableOrderingComposer
    extends Composer<_$AppDatabase, $UnidadesTable> {
  $$UnidadesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get orden => $composableBuilder(
    column: $table.orden,
    builder: (column) => ColumnOrderings(column),
  );

  $$CursosTableOrderingComposer get cursoId {
    final $$CursosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cursoId,
      referencedTable: $db.cursos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CursosTableOrderingComposer(
            $db: $db,
            $table: $db.cursos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UnidadesTableAnnotationComposer
    extends Composer<_$AppDatabase, $UnidadesTable> {
  $$UnidadesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<int> get orden =>
      $composableBuilder(column: $table.orden, builder: (column) => column);

  $$CursosTableAnnotationComposer get cursoId {
    final $$CursosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cursoId,
      referencedTable: $db.cursos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CursosTableAnnotationComposer(
            $db: $db,
            $table: $db.cursos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> materialesRefs<T extends Object>(
    Expression<T> Function($$MaterialesTableAnnotationComposer a) f,
  ) {
    final $$MaterialesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.materiales,
      getReferencedColumn: (t) => t.unidadId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaterialesTableAnnotationComposer(
            $db: $db,
            $table: $db.materiales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> preguntasRefs<T extends Object>(
    Expression<T> Function($$PreguntasTableAnnotationComposer a) f,
  ) {
    final $$PreguntasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.preguntas,
      getReferencedColumn: (t) => t.unidadId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PreguntasTableAnnotationComposer(
            $db: $db,
            $table: $db.preguntas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> flashcardsRefs<T extends Object>(
    Expression<T> Function($$FlashcardsTableAnnotationComposer a) f,
  ) {
    final $$FlashcardsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.flashcards,
      getReferencedColumn: (t) => t.unidadId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlashcardsTableAnnotationComposer(
            $db: $db,
            $table: $db.flashcards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$UnidadesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UnidadesTable,
          Unidade,
          $$UnidadesTableFilterComposer,
          $$UnidadesTableOrderingComposer,
          $$UnidadesTableAnnotationComposer,
          $$UnidadesTableCreateCompanionBuilder,
          $$UnidadesTableUpdateCompanionBuilder,
          (Unidade, $$UnidadesTableReferences),
          Unidade,
          PrefetchHooks Function({
            bool cursoId,
            bool materialesRefs,
            bool preguntasRefs,
            bool flashcardsRefs,
          })
        > {
  $$UnidadesTableTableManager(_$AppDatabase db, $UnidadesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UnidadesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UnidadesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UnidadesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> cursoId = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<int> orden = const Value.absent(),
              }) => UnidadesCompanion(
                id: id,
                cursoId: cursoId,
                nombre: nombre,
                orden: orden,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int cursoId,
                required String nombre,
                Value<int> orden = const Value.absent(),
              }) => UnidadesCompanion.insert(
                id: id,
                cursoId: cursoId,
                nombre: nombre,
                orden: orden,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$UnidadesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                cursoId = false,
                materialesRefs = false,
                preguntasRefs = false,
                flashcardsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (materialesRefs) db.materiales,
                    if (preguntasRefs) db.preguntas,
                    if (flashcardsRefs) db.flashcards,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (cursoId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.cursoId,
                                    referencedTable: $$UnidadesTableReferences
                                        ._cursoIdTable(db),
                                    referencedColumn: $$UnidadesTableReferences
                                        ._cursoIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (materialesRefs)
                        await $_getPrefetchedData<
                          Unidade,
                          $UnidadesTable,
                          Materiale
                        >(
                          currentTable: table,
                          referencedTable: $$UnidadesTableReferences
                              ._materialesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UnidadesTableReferences(
                                db,
                                table,
                                p0,
                              ).materialesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.unidadId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (preguntasRefs)
                        await $_getPrefetchedData<
                          Unidade,
                          $UnidadesTable,
                          Pregunta
                        >(
                          currentTable: table,
                          referencedTable: $$UnidadesTableReferences
                              ._preguntasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UnidadesTableReferences(
                                db,
                                table,
                                p0,
                              ).preguntasRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.unidadId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (flashcardsRefs)
                        await $_getPrefetchedData<
                          Unidade,
                          $UnidadesTable,
                          Flashcard
                        >(
                          currentTable: table,
                          referencedTable: $$UnidadesTableReferences
                              ._flashcardsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UnidadesTableReferences(
                                db,
                                table,
                                p0,
                              ).flashcardsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.unidadId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$UnidadesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UnidadesTable,
      Unidade,
      $$UnidadesTableFilterComposer,
      $$UnidadesTableOrderingComposer,
      $$UnidadesTableAnnotationComposer,
      $$UnidadesTableCreateCompanionBuilder,
      $$UnidadesTableUpdateCompanionBuilder,
      (Unidade, $$UnidadesTableReferences),
      Unidade,
      PrefetchHooks Function({
        bool cursoId,
        bool materialesRefs,
        bool preguntasRefs,
        bool flashcardsRefs,
      })
    >;
typedef $$MaterialesTableCreateCompanionBuilder =
    MaterialesCompanion Function({
      Value<int> id,
      required int unidadId,
      required String titulo,
      required String rutaLocal,
      required String tipo,
      required String textoExtraido,
      Value<DateTime> fechaSubida,
    });
typedef $$MaterialesTableUpdateCompanionBuilder =
    MaterialesCompanion Function({
      Value<int> id,
      Value<int> unidadId,
      Value<String> titulo,
      Value<String> rutaLocal,
      Value<String> tipo,
      Value<String> textoExtraido,
      Value<DateTime> fechaSubida,
    });

final class $$MaterialesTableReferences
    extends BaseReferences<_$AppDatabase, $MaterialesTable, Materiale> {
  $$MaterialesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UnidadesTable _unidadIdTable(_$AppDatabase db) =>
      db.unidades.createAlias(
        $_aliasNameGenerator(db.materiales.unidadId, db.unidades.id),
      );

  $$UnidadesTableProcessedTableManager get unidadId {
    final $_column = $_itemColumn<int>('unidad_id')!;

    final manager = $$UnidadesTableTableManager(
      $_db,
      $_db.unidades,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_unidadIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$PreguntasTable, List<Pregunta>>
  _preguntasRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.preguntas,
    aliasName: $_aliasNameGenerator(db.materiales.id, db.preguntas.materialId),
  );

  $$PreguntasTableProcessedTableManager get preguntasRefs {
    final manager = $$PreguntasTableTableManager(
      $_db,
      $_db.preguntas,
    ).filter((f) => f.materialId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_preguntasRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$FlashcardsTable, List<Flashcard>>
  _flashcardsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.flashcards,
    aliasName: $_aliasNameGenerator(db.materiales.id, db.flashcards.materialId),
  );

  $$FlashcardsTableProcessedTableManager get flashcardsRefs {
    final manager = $$FlashcardsTableTableManager(
      $_db,
      $_db.flashcards,
    ).filter((f) => f.materialId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_flashcardsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MaterialesTableFilterComposer
    extends Composer<_$AppDatabase, $MaterialesTable> {
  $$MaterialesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titulo => $composableBuilder(
    column: $table.titulo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rutaLocal => $composableBuilder(
    column: $table.rutaLocal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get textoExtraido => $composableBuilder(
    column: $table.textoExtraido,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaSubida => $composableBuilder(
    column: $table.fechaSubida,
    builder: (column) => ColumnFilters(column),
  );

  $$UnidadesTableFilterComposer get unidadId {
    final $$UnidadesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.unidadId,
      referencedTable: $db.unidades,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UnidadesTableFilterComposer(
            $db: $db,
            $table: $db.unidades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> preguntasRefs(
    Expression<bool> Function($$PreguntasTableFilterComposer f) f,
  ) {
    final $$PreguntasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.preguntas,
      getReferencedColumn: (t) => t.materialId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PreguntasTableFilterComposer(
            $db: $db,
            $table: $db.preguntas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> flashcardsRefs(
    Expression<bool> Function($$FlashcardsTableFilterComposer f) f,
  ) {
    final $$FlashcardsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.flashcards,
      getReferencedColumn: (t) => t.materialId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlashcardsTableFilterComposer(
            $db: $db,
            $table: $db.flashcards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MaterialesTableOrderingComposer
    extends Composer<_$AppDatabase, $MaterialesTable> {
  $$MaterialesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titulo => $composableBuilder(
    column: $table.titulo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rutaLocal => $composableBuilder(
    column: $table.rutaLocal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get textoExtraido => $composableBuilder(
    column: $table.textoExtraido,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaSubida => $composableBuilder(
    column: $table.fechaSubida,
    builder: (column) => ColumnOrderings(column),
  );

  $$UnidadesTableOrderingComposer get unidadId {
    final $$UnidadesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.unidadId,
      referencedTable: $db.unidades,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UnidadesTableOrderingComposer(
            $db: $db,
            $table: $db.unidades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MaterialesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MaterialesTable> {
  $$MaterialesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get titulo =>
      $composableBuilder(column: $table.titulo, builder: (column) => column);

  GeneratedColumn<String> get rutaLocal =>
      $composableBuilder(column: $table.rutaLocal, builder: (column) => column);

  GeneratedColumn<String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<String> get textoExtraido => $composableBuilder(
    column: $table.textoExtraido,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fechaSubida => $composableBuilder(
    column: $table.fechaSubida,
    builder: (column) => column,
  );

  $$UnidadesTableAnnotationComposer get unidadId {
    final $$UnidadesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.unidadId,
      referencedTable: $db.unidades,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UnidadesTableAnnotationComposer(
            $db: $db,
            $table: $db.unidades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> preguntasRefs<T extends Object>(
    Expression<T> Function($$PreguntasTableAnnotationComposer a) f,
  ) {
    final $$PreguntasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.preguntas,
      getReferencedColumn: (t) => t.materialId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PreguntasTableAnnotationComposer(
            $db: $db,
            $table: $db.preguntas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> flashcardsRefs<T extends Object>(
    Expression<T> Function($$FlashcardsTableAnnotationComposer a) f,
  ) {
    final $$FlashcardsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.flashcards,
      getReferencedColumn: (t) => t.materialId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlashcardsTableAnnotationComposer(
            $db: $db,
            $table: $db.flashcards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MaterialesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MaterialesTable,
          Materiale,
          $$MaterialesTableFilterComposer,
          $$MaterialesTableOrderingComposer,
          $$MaterialesTableAnnotationComposer,
          $$MaterialesTableCreateCompanionBuilder,
          $$MaterialesTableUpdateCompanionBuilder,
          (Materiale, $$MaterialesTableReferences),
          Materiale,
          PrefetchHooks Function({
            bool unidadId,
            bool preguntasRefs,
            bool flashcardsRefs,
          })
        > {
  $$MaterialesTableTableManager(_$AppDatabase db, $MaterialesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MaterialesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MaterialesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MaterialesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> unidadId = const Value.absent(),
                Value<String> titulo = const Value.absent(),
                Value<String> rutaLocal = const Value.absent(),
                Value<String> tipo = const Value.absent(),
                Value<String> textoExtraido = const Value.absent(),
                Value<DateTime> fechaSubida = const Value.absent(),
              }) => MaterialesCompanion(
                id: id,
                unidadId: unidadId,
                titulo: titulo,
                rutaLocal: rutaLocal,
                tipo: tipo,
                textoExtraido: textoExtraido,
                fechaSubida: fechaSubida,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int unidadId,
                required String titulo,
                required String rutaLocal,
                required String tipo,
                required String textoExtraido,
                Value<DateTime> fechaSubida = const Value.absent(),
              }) => MaterialesCompanion.insert(
                id: id,
                unidadId: unidadId,
                titulo: titulo,
                rutaLocal: rutaLocal,
                tipo: tipo,
                textoExtraido: textoExtraido,
                fechaSubida: fechaSubida,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$MaterialesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                unidadId = false,
                preguntasRefs = false,
                flashcardsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (preguntasRefs) db.preguntas,
                    if (flashcardsRefs) db.flashcards,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (unidadId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.unidadId,
                                    referencedTable: $$MaterialesTableReferences
                                        ._unidadIdTable(db),
                                    referencedColumn:
                                        $$MaterialesTableReferences
                                            ._unidadIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (preguntasRefs)
                        await $_getPrefetchedData<
                          Materiale,
                          $MaterialesTable,
                          Pregunta
                        >(
                          currentTable: table,
                          referencedTable: $$MaterialesTableReferences
                              ._preguntasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MaterialesTableReferences(
                                db,
                                table,
                                p0,
                              ).preguntasRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.materialId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (flashcardsRefs)
                        await $_getPrefetchedData<
                          Materiale,
                          $MaterialesTable,
                          Flashcard
                        >(
                          currentTable: table,
                          referencedTable: $$MaterialesTableReferences
                              ._flashcardsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MaterialesTableReferences(
                                db,
                                table,
                                p0,
                              ).flashcardsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.materialId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MaterialesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MaterialesTable,
      Materiale,
      $$MaterialesTableFilterComposer,
      $$MaterialesTableOrderingComposer,
      $$MaterialesTableAnnotationComposer,
      $$MaterialesTableCreateCompanionBuilder,
      $$MaterialesTableUpdateCompanionBuilder,
      (Materiale, $$MaterialesTableReferences),
      Materiale,
      PrefetchHooks Function({
        bool unidadId,
        bool preguntasRefs,
        bool flashcardsRefs,
      })
    >;
typedef $$PreguntasTableCreateCompanionBuilder =
    PreguntasCompanion Function({
      Value<int> id,
      required int materialId,
      required int unidadId,
      required String tipo,
      required String pregunta,
      Value<String?> opcionesJson,
      required String respuestaCorrecta,
      Value<String?> explicacion,
      Value<String> conceptoClave,
      Value<String> dificultad,
      Value<bool> activa,
      Value<bool> editadaPorUsuario,
    });
typedef $$PreguntasTableUpdateCompanionBuilder =
    PreguntasCompanion Function({
      Value<int> id,
      Value<int> materialId,
      Value<int> unidadId,
      Value<String> tipo,
      Value<String> pregunta,
      Value<String?> opcionesJson,
      Value<String> respuestaCorrecta,
      Value<String?> explicacion,
      Value<String> conceptoClave,
      Value<String> dificultad,
      Value<bool> activa,
      Value<bool> editadaPorUsuario,
    });

final class $$PreguntasTableReferences
    extends BaseReferences<_$AppDatabase, $PreguntasTable, Pregunta> {
  $$PreguntasTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MaterialesTable _materialIdTable(_$AppDatabase db) =>
      db.materiales.createAlias(
        $_aliasNameGenerator(db.preguntas.materialId, db.materiales.id),
      );

  $$MaterialesTableProcessedTableManager get materialId {
    final $_column = $_itemColumn<int>('material_id')!;

    final manager = $$MaterialesTableTableManager(
      $_db,
      $_db.materiales,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_materialIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UnidadesTable _unidadIdTable(_$AppDatabase db) => db.unidades
      .createAlias($_aliasNameGenerator(db.preguntas.unidadId, db.unidades.id));

  $$UnidadesTableProcessedTableManager get unidadId {
    final $_column = $_itemColumn<int>('unidad_id')!;

    final manager = $$UnidadesTableTableManager(
      $_db,
      $_db.unidades,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_unidadIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$IntentosTable, List<Intento>> _intentosRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.intentos,
    aliasName: $_aliasNameGenerator(db.preguntas.id, db.intentos.preguntaId),
  );

  $$IntentosTableProcessedTableManager get intentosRefs {
    final manager = $$IntentosTableTableManager(
      $_db,
      $_db.intentos,
    ).filter((f) => f.preguntaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_intentosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SrsTarjetasTable, List<SrsTarjeta>>
  _srsTarjetasRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.srsTarjetas,
    aliasName: $_aliasNameGenerator(db.preguntas.id, db.srsTarjetas.preguntaId),
  );

  $$SrsTarjetasTableProcessedTableManager get srsTarjetasRefs {
    final manager = $$SrsTarjetasTableTableManager(
      $_db,
      $_db.srsTarjetas,
    ).filter((f) => f.preguntaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_srsTarjetasRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PreguntasTableFilterComposer
    extends Composer<_$AppDatabase, $PreguntasTable> {
  $$PreguntasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pregunta => $composableBuilder(
    column: $table.pregunta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get opcionesJson => $composableBuilder(
    column: $table.opcionesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get respuestaCorrecta => $composableBuilder(
    column: $table.respuestaCorrecta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get explicacion => $composableBuilder(
    column: $table.explicacion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get conceptoClave => $composableBuilder(
    column: $table.conceptoClave,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dificultad => $composableBuilder(
    column: $table.dificultad,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get activa => $composableBuilder(
    column: $table.activa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get editadaPorUsuario => $composableBuilder(
    column: $table.editadaPorUsuario,
    builder: (column) => ColumnFilters(column),
  );

  $$MaterialesTableFilterComposer get materialId {
    final $$MaterialesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materialId,
      referencedTable: $db.materiales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaterialesTableFilterComposer(
            $db: $db,
            $table: $db.materiales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UnidadesTableFilterComposer get unidadId {
    final $$UnidadesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.unidadId,
      referencedTable: $db.unidades,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UnidadesTableFilterComposer(
            $db: $db,
            $table: $db.unidades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> intentosRefs(
    Expression<bool> Function($$IntentosTableFilterComposer f) f,
  ) {
    final $$IntentosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.intentos,
      getReferencedColumn: (t) => t.preguntaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IntentosTableFilterComposer(
            $db: $db,
            $table: $db.intentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> srsTarjetasRefs(
    Expression<bool> Function($$SrsTarjetasTableFilterComposer f) f,
  ) {
    final $$SrsTarjetasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.srsTarjetas,
      getReferencedColumn: (t) => t.preguntaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SrsTarjetasTableFilterComposer(
            $db: $db,
            $table: $db.srsTarjetas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PreguntasTableOrderingComposer
    extends Composer<_$AppDatabase, $PreguntasTable> {
  $$PreguntasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pregunta => $composableBuilder(
    column: $table.pregunta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get opcionesJson => $composableBuilder(
    column: $table.opcionesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get respuestaCorrecta => $composableBuilder(
    column: $table.respuestaCorrecta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get explicacion => $composableBuilder(
    column: $table.explicacion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get conceptoClave => $composableBuilder(
    column: $table.conceptoClave,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dificultad => $composableBuilder(
    column: $table.dificultad,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get activa => $composableBuilder(
    column: $table.activa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get editadaPorUsuario => $composableBuilder(
    column: $table.editadaPorUsuario,
    builder: (column) => ColumnOrderings(column),
  );

  $$MaterialesTableOrderingComposer get materialId {
    final $$MaterialesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materialId,
      referencedTable: $db.materiales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaterialesTableOrderingComposer(
            $db: $db,
            $table: $db.materiales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UnidadesTableOrderingComposer get unidadId {
    final $$UnidadesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.unidadId,
      referencedTable: $db.unidades,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UnidadesTableOrderingComposer(
            $db: $db,
            $table: $db.unidades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PreguntasTableAnnotationComposer
    extends Composer<_$AppDatabase, $PreguntasTable> {
  $$PreguntasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<String> get pregunta =>
      $composableBuilder(column: $table.pregunta, builder: (column) => column);

  GeneratedColumn<String> get opcionesJson => $composableBuilder(
    column: $table.opcionesJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get respuestaCorrecta => $composableBuilder(
    column: $table.respuestaCorrecta,
    builder: (column) => column,
  );

  GeneratedColumn<String> get explicacion => $composableBuilder(
    column: $table.explicacion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get conceptoClave => $composableBuilder(
    column: $table.conceptoClave,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dificultad => $composableBuilder(
    column: $table.dificultad,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get activa =>
      $composableBuilder(column: $table.activa, builder: (column) => column);

  GeneratedColumn<bool> get editadaPorUsuario => $composableBuilder(
    column: $table.editadaPorUsuario,
    builder: (column) => column,
  );

  $$MaterialesTableAnnotationComposer get materialId {
    final $$MaterialesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materialId,
      referencedTable: $db.materiales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaterialesTableAnnotationComposer(
            $db: $db,
            $table: $db.materiales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UnidadesTableAnnotationComposer get unidadId {
    final $$UnidadesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.unidadId,
      referencedTable: $db.unidades,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UnidadesTableAnnotationComposer(
            $db: $db,
            $table: $db.unidades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> intentosRefs<T extends Object>(
    Expression<T> Function($$IntentosTableAnnotationComposer a) f,
  ) {
    final $$IntentosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.intentos,
      getReferencedColumn: (t) => t.preguntaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IntentosTableAnnotationComposer(
            $db: $db,
            $table: $db.intentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> srsTarjetasRefs<T extends Object>(
    Expression<T> Function($$SrsTarjetasTableAnnotationComposer a) f,
  ) {
    final $$SrsTarjetasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.srsTarjetas,
      getReferencedColumn: (t) => t.preguntaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SrsTarjetasTableAnnotationComposer(
            $db: $db,
            $table: $db.srsTarjetas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PreguntasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PreguntasTable,
          Pregunta,
          $$PreguntasTableFilterComposer,
          $$PreguntasTableOrderingComposer,
          $$PreguntasTableAnnotationComposer,
          $$PreguntasTableCreateCompanionBuilder,
          $$PreguntasTableUpdateCompanionBuilder,
          (Pregunta, $$PreguntasTableReferences),
          Pregunta,
          PrefetchHooks Function({
            bool materialId,
            bool unidadId,
            bool intentosRefs,
            bool srsTarjetasRefs,
          })
        > {
  $$PreguntasTableTableManager(_$AppDatabase db, $PreguntasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PreguntasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PreguntasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PreguntasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> materialId = const Value.absent(),
                Value<int> unidadId = const Value.absent(),
                Value<String> tipo = const Value.absent(),
                Value<String> pregunta = const Value.absent(),
                Value<String?> opcionesJson = const Value.absent(),
                Value<String> respuestaCorrecta = const Value.absent(),
                Value<String?> explicacion = const Value.absent(),
                Value<String> conceptoClave = const Value.absent(),
                Value<String> dificultad = const Value.absent(),
                Value<bool> activa = const Value.absent(),
                Value<bool> editadaPorUsuario = const Value.absent(),
              }) => PreguntasCompanion(
                id: id,
                materialId: materialId,
                unidadId: unidadId,
                tipo: tipo,
                pregunta: pregunta,
                opcionesJson: opcionesJson,
                respuestaCorrecta: respuestaCorrecta,
                explicacion: explicacion,
                conceptoClave: conceptoClave,
                dificultad: dificultad,
                activa: activa,
                editadaPorUsuario: editadaPorUsuario,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int materialId,
                required int unidadId,
                required String tipo,
                required String pregunta,
                Value<String?> opcionesJson = const Value.absent(),
                required String respuestaCorrecta,
                Value<String?> explicacion = const Value.absent(),
                Value<String> conceptoClave = const Value.absent(),
                Value<String> dificultad = const Value.absent(),
                Value<bool> activa = const Value.absent(),
                Value<bool> editadaPorUsuario = const Value.absent(),
              }) => PreguntasCompanion.insert(
                id: id,
                materialId: materialId,
                unidadId: unidadId,
                tipo: tipo,
                pregunta: pregunta,
                opcionesJson: opcionesJson,
                respuestaCorrecta: respuestaCorrecta,
                explicacion: explicacion,
                conceptoClave: conceptoClave,
                dificultad: dificultad,
                activa: activa,
                editadaPorUsuario: editadaPorUsuario,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PreguntasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                materialId = false,
                unidadId = false,
                intentosRefs = false,
                srsTarjetasRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (intentosRefs) db.intentos,
                    if (srsTarjetasRefs) db.srsTarjetas,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (materialId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.materialId,
                                    referencedTable: $$PreguntasTableReferences
                                        ._materialIdTable(db),
                                    referencedColumn: $$PreguntasTableReferences
                                        ._materialIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (unidadId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.unidadId,
                                    referencedTable: $$PreguntasTableReferences
                                        ._unidadIdTable(db),
                                    referencedColumn: $$PreguntasTableReferences
                                        ._unidadIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (intentosRefs)
                        await $_getPrefetchedData<
                          Pregunta,
                          $PreguntasTable,
                          Intento
                        >(
                          currentTable: table,
                          referencedTable: $$PreguntasTableReferences
                              ._intentosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PreguntasTableReferences(
                                db,
                                table,
                                p0,
                              ).intentosRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.preguntaId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (srsTarjetasRefs)
                        await $_getPrefetchedData<
                          Pregunta,
                          $PreguntasTable,
                          SrsTarjeta
                        >(
                          currentTable: table,
                          referencedTable: $$PreguntasTableReferences
                              ._srsTarjetasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PreguntasTableReferences(
                                db,
                                table,
                                p0,
                              ).srsTarjetasRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.preguntaId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PreguntasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PreguntasTable,
      Pregunta,
      $$PreguntasTableFilterComposer,
      $$PreguntasTableOrderingComposer,
      $$PreguntasTableAnnotationComposer,
      $$PreguntasTableCreateCompanionBuilder,
      $$PreguntasTableUpdateCompanionBuilder,
      (Pregunta, $$PreguntasTableReferences),
      Pregunta,
      PrefetchHooks Function({
        bool materialId,
        bool unidadId,
        bool intentosRefs,
        bool srsTarjetasRefs,
      })
    >;
typedef $$FlashcardsTableCreateCompanionBuilder =
    FlashcardsCompanion Function({
      Value<int> id,
      Value<int?> materialId,
      required int unidadId,
      required String frente,
      required String reverso,
      Value<String> conceptoClave,
    });
typedef $$FlashcardsTableUpdateCompanionBuilder =
    FlashcardsCompanion Function({
      Value<int> id,
      Value<int?> materialId,
      Value<int> unidadId,
      Value<String> frente,
      Value<String> reverso,
      Value<String> conceptoClave,
    });

final class $$FlashcardsTableReferences
    extends BaseReferences<_$AppDatabase, $FlashcardsTable, Flashcard> {
  $$FlashcardsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MaterialesTable _materialIdTable(_$AppDatabase db) =>
      db.materiales.createAlias(
        $_aliasNameGenerator(db.flashcards.materialId, db.materiales.id),
      );

  $$MaterialesTableProcessedTableManager? get materialId {
    final $_column = $_itemColumn<int>('material_id');
    if ($_column == null) return null;
    final manager = $$MaterialesTableTableManager(
      $_db,
      $_db.materiales,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_materialIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $UnidadesTable _unidadIdTable(_$AppDatabase db) =>
      db.unidades.createAlias(
        $_aliasNameGenerator(db.flashcards.unidadId, db.unidades.id),
      );

  $$UnidadesTableProcessedTableManager get unidadId {
    final $_column = $_itemColumn<int>('unidad_id')!;

    final manager = $$UnidadesTableTableManager(
      $_db,
      $_db.unidades,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_unidadIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$IntentosTable, List<Intento>> _intentosRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.intentos,
    aliasName: $_aliasNameGenerator(db.flashcards.id, db.intentos.flashcardId),
  );

  $$IntentosTableProcessedTableManager get intentosRefs {
    final manager = $$IntentosTableTableManager(
      $_db,
      $_db.intentos,
    ).filter((f) => f.flashcardId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_intentosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SrsTarjetasTable, List<SrsTarjeta>>
  _srsTarjetasRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.srsTarjetas,
    aliasName: $_aliasNameGenerator(
      db.flashcards.id,
      db.srsTarjetas.flashcardId,
    ),
  );

  $$SrsTarjetasTableProcessedTableManager get srsTarjetasRefs {
    final manager = $$SrsTarjetasTableTableManager(
      $_db,
      $_db.srsTarjetas,
    ).filter((f) => f.flashcardId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_srsTarjetasRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$FlashcardsTableFilterComposer
    extends Composer<_$AppDatabase, $FlashcardsTable> {
  $$FlashcardsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get frente => $composableBuilder(
    column: $table.frente,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reverso => $composableBuilder(
    column: $table.reverso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get conceptoClave => $composableBuilder(
    column: $table.conceptoClave,
    builder: (column) => ColumnFilters(column),
  );

  $$MaterialesTableFilterComposer get materialId {
    final $$MaterialesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materialId,
      referencedTable: $db.materiales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaterialesTableFilterComposer(
            $db: $db,
            $table: $db.materiales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UnidadesTableFilterComposer get unidadId {
    final $$UnidadesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.unidadId,
      referencedTable: $db.unidades,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UnidadesTableFilterComposer(
            $db: $db,
            $table: $db.unidades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> intentosRefs(
    Expression<bool> Function($$IntentosTableFilterComposer f) f,
  ) {
    final $$IntentosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.intentos,
      getReferencedColumn: (t) => t.flashcardId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IntentosTableFilterComposer(
            $db: $db,
            $table: $db.intentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> srsTarjetasRefs(
    Expression<bool> Function($$SrsTarjetasTableFilterComposer f) f,
  ) {
    final $$SrsTarjetasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.srsTarjetas,
      getReferencedColumn: (t) => t.flashcardId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SrsTarjetasTableFilterComposer(
            $db: $db,
            $table: $db.srsTarjetas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FlashcardsTableOrderingComposer
    extends Composer<_$AppDatabase, $FlashcardsTable> {
  $$FlashcardsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get frente => $composableBuilder(
    column: $table.frente,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reverso => $composableBuilder(
    column: $table.reverso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get conceptoClave => $composableBuilder(
    column: $table.conceptoClave,
    builder: (column) => ColumnOrderings(column),
  );

  $$MaterialesTableOrderingComposer get materialId {
    final $$MaterialesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materialId,
      referencedTable: $db.materiales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaterialesTableOrderingComposer(
            $db: $db,
            $table: $db.materiales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UnidadesTableOrderingComposer get unidadId {
    final $$UnidadesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.unidadId,
      referencedTable: $db.unidades,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UnidadesTableOrderingComposer(
            $db: $db,
            $table: $db.unidades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FlashcardsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FlashcardsTable> {
  $$FlashcardsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get frente =>
      $composableBuilder(column: $table.frente, builder: (column) => column);

  GeneratedColumn<String> get reverso =>
      $composableBuilder(column: $table.reverso, builder: (column) => column);

  GeneratedColumn<String> get conceptoClave => $composableBuilder(
    column: $table.conceptoClave,
    builder: (column) => column,
  );

  $$MaterialesTableAnnotationComposer get materialId {
    final $$MaterialesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materialId,
      referencedTable: $db.materiales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaterialesTableAnnotationComposer(
            $db: $db,
            $table: $db.materiales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$UnidadesTableAnnotationComposer get unidadId {
    final $$UnidadesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.unidadId,
      referencedTable: $db.unidades,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UnidadesTableAnnotationComposer(
            $db: $db,
            $table: $db.unidades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> intentosRefs<T extends Object>(
    Expression<T> Function($$IntentosTableAnnotationComposer a) f,
  ) {
    final $$IntentosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.intentos,
      getReferencedColumn: (t) => t.flashcardId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IntentosTableAnnotationComposer(
            $db: $db,
            $table: $db.intentos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> srsTarjetasRefs<T extends Object>(
    Expression<T> Function($$SrsTarjetasTableAnnotationComposer a) f,
  ) {
    final $$SrsTarjetasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.srsTarjetas,
      getReferencedColumn: (t) => t.flashcardId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SrsTarjetasTableAnnotationComposer(
            $db: $db,
            $table: $db.srsTarjetas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FlashcardsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FlashcardsTable,
          Flashcard,
          $$FlashcardsTableFilterComposer,
          $$FlashcardsTableOrderingComposer,
          $$FlashcardsTableAnnotationComposer,
          $$FlashcardsTableCreateCompanionBuilder,
          $$FlashcardsTableUpdateCompanionBuilder,
          (Flashcard, $$FlashcardsTableReferences),
          Flashcard,
          PrefetchHooks Function({
            bool materialId,
            bool unidadId,
            bool intentosRefs,
            bool srsTarjetasRefs,
          })
        > {
  $$FlashcardsTableTableManager(_$AppDatabase db, $FlashcardsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FlashcardsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FlashcardsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FlashcardsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> materialId = const Value.absent(),
                Value<int> unidadId = const Value.absent(),
                Value<String> frente = const Value.absent(),
                Value<String> reverso = const Value.absent(),
                Value<String> conceptoClave = const Value.absent(),
              }) => FlashcardsCompanion(
                id: id,
                materialId: materialId,
                unidadId: unidadId,
                frente: frente,
                reverso: reverso,
                conceptoClave: conceptoClave,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> materialId = const Value.absent(),
                required int unidadId,
                required String frente,
                required String reverso,
                Value<String> conceptoClave = const Value.absent(),
              }) => FlashcardsCompanion.insert(
                id: id,
                materialId: materialId,
                unidadId: unidadId,
                frente: frente,
                reverso: reverso,
                conceptoClave: conceptoClave,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$FlashcardsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                materialId = false,
                unidadId = false,
                intentosRefs = false,
                srsTarjetasRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (intentosRefs) db.intentos,
                    if (srsTarjetasRefs) db.srsTarjetas,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (materialId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.materialId,
                                    referencedTable: $$FlashcardsTableReferences
                                        ._materialIdTable(db),
                                    referencedColumn:
                                        $$FlashcardsTableReferences
                                            ._materialIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (unidadId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.unidadId,
                                    referencedTable: $$FlashcardsTableReferences
                                        ._unidadIdTable(db),
                                    referencedColumn:
                                        $$FlashcardsTableReferences
                                            ._unidadIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (intentosRefs)
                        await $_getPrefetchedData<
                          Flashcard,
                          $FlashcardsTable,
                          Intento
                        >(
                          currentTable: table,
                          referencedTable: $$FlashcardsTableReferences
                              ._intentosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$FlashcardsTableReferences(
                                db,
                                table,
                                p0,
                              ).intentosRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.flashcardId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (srsTarjetasRefs)
                        await $_getPrefetchedData<
                          Flashcard,
                          $FlashcardsTable,
                          SrsTarjeta
                        >(
                          currentTable: table,
                          referencedTable: $$FlashcardsTableReferences
                              ._srsTarjetasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$FlashcardsTableReferences(
                                db,
                                table,
                                p0,
                              ).srsTarjetasRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.flashcardId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$FlashcardsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FlashcardsTable,
      Flashcard,
      $$FlashcardsTableFilterComposer,
      $$FlashcardsTableOrderingComposer,
      $$FlashcardsTableAnnotationComposer,
      $$FlashcardsTableCreateCompanionBuilder,
      $$FlashcardsTableUpdateCompanionBuilder,
      (Flashcard, $$FlashcardsTableReferences),
      Flashcard,
      PrefetchHooks Function({
        bool materialId,
        bool unidadId,
        bool intentosRefs,
        bool srsTarjetasRefs,
      })
    >;
typedef $$IntentosTableCreateCompanionBuilder =
    IntentosCompanion Function({
      Value<int> id,
      Value<int?> preguntaId,
      Value<int?> flashcardId,
      required bool acerto,
      Value<String?> respuestaDada,
      Value<DateTime> fecha,
    });
typedef $$IntentosTableUpdateCompanionBuilder =
    IntentosCompanion Function({
      Value<int> id,
      Value<int?> preguntaId,
      Value<int?> flashcardId,
      Value<bool> acerto,
      Value<String?> respuestaDada,
      Value<DateTime> fecha,
    });

final class $$IntentosTableReferences
    extends BaseReferences<_$AppDatabase, $IntentosTable, Intento> {
  $$IntentosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PreguntasTable _preguntaIdTable(_$AppDatabase db) =>
      db.preguntas.createAlias(
        $_aliasNameGenerator(db.intentos.preguntaId, db.preguntas.id),
      );

  $$PreguntasTableProcessedTableManager? get preguntaId {
    final $_column = $_itemColumn<int>('pregunta_id');
    if ($_column == null) return null;
    final manager = $$PreguntasTableTableManager(
      $_db,
      $_db.preguntas,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_preguntaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $FlashcardsTable _flashcardIdTable(_$AppDatabase db) =>
      db.flashcards.createAlias(
        $_aliasNameGenerator(db.intentos.flashcardId, db.flashcards.id),
      );

  $$FlashcardsTableProcessedTableManager? get flashcardId {
    final $_column = $_itemColumn<int>('flashcard_id');
    if ($_column == null) return null;
    final manager = $$FlashcardsTableTableManager(
      $_db,
      $_db.flashcards,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_flashcardIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$IntentosTableFilterComposer
    extends Composer<_$AppDatabase, $IntentosTable> {
  $$IntentosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get acerto => $composableBuilder(
    column: $table.acerto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get respuestaDada => $composableBuilder(
    column: $table.respuestaDada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnFilters(column),
  );

  $$PreguntasTableFilterComposer get preguntaId {
    final $$PreguntasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.preguntaId,
      referencedTable: $db.preguntas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PreguntasTableFilterComposer(
            $db: $db,
            $table: $db.preguntas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FlashcardsTableFilterComposer get flashcardId {
    final $$FlashcardsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.flashcardId,
      referencedTable: $db.flashcards,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlashcardsTableFilterComposer(
            $db: $db,
            $table: $db.flashcards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$IntentosTableOrderingComposer
    extends Composer<_$AppDatabase, $IntentosTable> {
  $$IntentosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get acerto => $composableBuilder(
    column: $table.acerto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get respuestaDada => $composableBuilder(
    column: $table.respuestaDada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnOrderings(column),
  );

  $$PreguntasTableOrderingComposer get preguntaId {
    final $$PreguntasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.preguntaId,
      referencedTable: $db.preguntas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PreguntasTableOrderingComposer(
            $db: $db,
            $table: $db.preguntas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FlashcardsTableOrderingComposer get flashcardId {
    final $$FlashcardsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.flashcardId,
      referencedTable: $db.flashcards,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlashcardsTableOrderingComposer(
            $db: $db,
            $table: $db.flashcards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$IntentosTableAnnotationComposer
    extends Composer<_$AppDatabase, $IntentosTable> {
  $$IntentosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get acerto =>
      $composableBuilder(column: $table.acerto, builder: (column) => column);

  GeneratedColumn<String> get respuestaDada => $composableBuilder(
    column: $table.respuestaDada,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  $$PreguntasTableAnnotationComposer get preguntaId {
    final $$PreguntasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.preguntaId,
      referencedTable: $db.preguntas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PreguntasTableAnnotationComposer(
            $db: $db,
            $table: $db.preguntas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FlashcardsTableAnnotationComposer get flashcardId {
    final $$FlashcardsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.flashcardId,
      referencedTable: $db.flashcards,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlashcardsTableAnnotationComposer(
            $db: $db,
            $table: $db.flashcards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$IntentosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $IntentosTable,
          Intento,
          $$IntentosTableFilterComposer,
          $$IntentosTableOrderingComposer,
          $$IntentosTableAnnotationComposer,
          $$IntentosTableCreateCompanionBuilder,
          $$IntentosTableUpdateCompanionBuilder,
          (Intento, $$IntentosTableReferences),
          Intento,
          PrefetchHooks Function({bool preguntaId, bool flashcardId})
        > {
  $$IntentosTableTableManager(_$AppDatabase db, $IntentosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$IntentosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$IntentosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$IntentosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> preguntaId = const Value.absent(),
                Value<int?> flashcardId = const Value.absent(),
                Value<bool> acerto = const Value.absent(),
                Value<String?> respuestaDada = const Value.absent(),
                Value<DateTime> fecha = const Value.absent(),
              }) => IntentosCompanion(
                id: id,
                preguntaId: preguntaId,
                flashcardId: flashcardId,
                acerto: acerto,
                respuestaDada: respuestaDada,
                fecha: fecha,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> preguntaId = const Value.absent(),
                Value<int?> flashcardId = const Value.absent(),
                required bool acerto,
                Value<String?> respuestaDada = const Value.absent(),
                Value<DateTime> fecha = const Value.absent(),
              }) => IntentosCompanion.insert(
                id: id,
                preguntaId: preguntaId,
                flashcardId: flashcardId,
                acerto: acerto,
                respuestaDada: respuestaDada,
                fecha: fecha,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$IntentosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({preguntaId = false, flashcardId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (preguntaId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.preguntaId,
                                referencedTable: $$IntentosTableReferences
                                    ._preguntaIdTable(db),
                                referencedColumn: $$IntentosTableReferences
                                    ._preguntaIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (flashcardId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.flashcardId,
                                referencedTable: $$IntentosTableReferences
                                    ._flashcardIdTable(db),
                                referencedColumn: $$IntentosTableReferences
                                    ._flashcardIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$IntentosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $IntentosTable,
      Intento,
      $$IntentosTableFilterComposer,
      $$IntentosTableOrderingComposer,
      $$IntentosTableAnnotationComposer,
      $$IntentosTableCreateCompanionBuilder,
      $$IntentosTableUpdateCompanionBuilder,
      (Intento, $$IntentosTableReferences),
      Intento,
      PrefetchHooks Function({bool preguntaId, bool flashcardId})
    >;
typedef $$SrsTarjetasTableCreateCompanionBuilder =
    SrsTarjetasCompanion Function({
      Value<int> id,
      Value<int?> preguntaId,
      Value<int?> flashcardId,
      Value<double> intervaloDias,
      Value<double> easeFactor,
      Value<int> repeticiones,
      Value<DateTime> proximoRepaso,
    });
typedef $$SrsTarjetasTableUpdateCompanionBuilder =
    SrsTarjetasCompanion Function({
      Value<int> id,
      Value<int?> preguntaId,
      Value<int?> flashcardId,
      Value<double> intervaloDias,
      Value<double> easeFactor,
      Value<int> repeticiones,
      Value<DateTime> proximoRepaso,
    });

final class $$SrsTarjetasTableReferences
    extends BaseReferences<_$AppDatabase, $SrsTarjetasTable, SrsTarjeta> {
  $$SrsTarjetasTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PreguntasTable _preguntaIdTable(_$AppDatabase db) =>
      db.preguntas.createAlias(
        $_aliasNameGenerator(db.srsTarjetas.preguntaId, db.preguntas.id),
      );

  $$PreguntasTableProcessedTableManager? get preguntaId {
    final $_column = $_itemColumn<int>('pregunta_id');
    if ($_column == null) return null;
    final manager = $$PreguntasTableTableManager(
      $_db,
      $_db.preguntas,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_preguntaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $FlashcardsTable _flashcardIdTable(_$AppDatabase db) =>
      db.flashcards.createAlias(
        $_aliasNameGenerator(db.srsTarjetas.flashcardId, db.flashcards.id),
      );

  $$FlashcardsTableProcessedTableManager? get flashcardId {
    final $_column = $_itemColumn<int>('flashcard_id');
    if ($_column == null) return null;
    final manager = $$FlashcardsTableTableManager(
      $_db,
      $_db.flashcards,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_flashcardIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SrsTarjetasTableFilterComposer
    extends Composer<_$AppDatabase, $SrsTarjetasTable> {
  $$SrsTarjetasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get intervaloDias => $composableBuilder(
    column: $table.intervaloDias,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get easeFactor => $composableBuilder(
    column: $table.easeFactor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get repeticiones => $composableBuilder(
    column: $table.repeticiones,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get proximoRepaso => $composableBuilder(
    column: $table.proximoRepaso,
    builder: (column) => ColumnFilters(column),
  );

  $$PreguntasTableFilterComposer get preguntaId {
    final $$PreguntasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.preguntaId,
      referencedTable: $db.preguntas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PreguntasTableFilterComposer(
            $db: $db,
            $table: $db.preguntas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FlashcardsTableFilterComposer get flashcardId {
    final $$FlashcardsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.flashcardId,
      referencedTable: $db.flashcards,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlashcardsTableFilterComposer(
            $db: $db,
            $table: $db.flashcards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SrsTarjetasTableOrderingComposer
    extends Composer<_$AppDatabase, $SrsTarjetasTable> {
  $$SrsTarjetasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get intervaloDias => $composableBuilder(
    column: $table.intervaloDias,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get easeFactor => $composableBuilder(
    column: $table.easeFactor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get repeticiones => $composableBuilder(
    column: $table.repeticiones,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get proximoRepaso => $composableBuilder(
    column: $table.proximoRepaso,
    builder: (column) => ColumnOrderings(column),
  );

  $$PreguntasTableOrderingComposer get preguntaId {
    final $$PreguntasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.preguntaId,
      referencedTable: $db.preguntas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PreguntasTableOrderingComposer(
            $db: $db,
            $table: $db.preguntas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FlashcardsTableOrderingComposer get flashcardId {
    final $$FlashcardsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.flashcardId,
      referencedTable: $db.flashcards,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlashcardsTableOrderingComposer(
            $db: $db,
            $table: $db.flashcards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SrsTarjetasTableAnnotationComposer
    extends Composer<_$AppDatabase, $SrsTarjetasTable> {
  $$SrsTarjetasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get intervaloDias => $composableBuilder(
    column: $table.intervaloDias,
    builder: (column) => column,
  );

  GeneratedColumn<double> get easeFactor => $composableBuilder(
    column: $table.easeFactor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get repeticiones => $composableBuilder(
    column: $table.repeticiones,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get proximoRepaso => $composableBuilder(
    column: $table.proximoRepaso,
    builder: (column) => column,
  );

  $$PreguntasTableAnnotationComposer get preguntaId {
    final $$PreguntasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.preguntaId,
      referencedTable: $db.preguntas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PreguntasTableAnnotationComposer(
            $db: $db,
            $table: $db.preguntas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FlashcardsTableAnnotationComposer get flashcardId {
    final $$FlashcardsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.flashcardId,
      referencedTable: $db.flashcards,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FlashcardsTableAnnotationComposer(
            $db: $db,
            $table: $db.flashcards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SrsTarjetasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SrsTarjetasTable,
          SrsTarjeta,
          $$SrsTarjetasTableFilterComposer,
          $$SrsTarjetasTableOrderingComposer,
          $$SrsTarjetasTableAnnotationComposer,
          $$SrsTarjetasTableCreateCompanionBuilder,
          $$SrsTarjetasTableUpdateCompanionBuilder,
          (SrsTarjeta, $$SrsTarjetasTableReferences),
          SrsTarjeta,
          PrefetchHooks Function({bool preguntaId, bool flashcardId})
        > {
  $$SrsTarjetasTableTableManager(_$AppDatabase db, $SrsTarjetasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SrsTarjetasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SrsTarjetasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SrsTarjetasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> preguntaId = const Value.absent(),
                Value<int?> flashcardId = const Value.absent(),
                Value<double> intervaloDias = const Value.absent(),
                Value<double> easeFactor = const Value.absent(),
                Value<int> repeticiones = const Value.absent(),
                Value<DateTime> proximoRepaso = const Value.absent(),
              }) => SrsTarjetasCompanion(
                id: id,
                preguntaId: preguntaId,
                flashcardId: flashcardId,
                intervaloDias: intervaloDias,
                easeFactor: easeFactor,
                repeticiones: repeticiones,
                proximoRepaso: proximoRepaso,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> preguntaId = const Value.absent(),
                Value<int?> flashcardId = const Value.absent(),
                Value<double> intervaloDias = const Value.absent(),
                Value<double> easeFactor = const Value.absent(),
                Value<int> repeticiones = const Value.absent(),
                Value<DateTime> proximoRepaso = const Value.absent(),
              }) => SrsTarjetasCompanion.insert(
                id: id,
                preguntaId: preguntaId,
                flashcardId: flashcardId,
                intervaloDias: intervaloDias,
                easeFactor: easeFactor,
                repeticiones: repeticiones,
                proximoRepaso: proximoRepaso,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SrsTarjetasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({preguntaId = false, flashcardId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (preguntaId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.preguntaId,
                                referencedTable: $$SrsTarjetasTableReferences
                                    ._preguntaIdTable(db),
                                referencedColumn: $$SrsTarjetasTableReferences
                                    ._preguntaIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (flashcardId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.flashcardId,
                                referencedTable: $$SrsTarjetasTableReferences
                                    ._flashcardIdTable(db),
                                referencedColumn: $$SrsTarjetasTableReferences
                                    ._flashcardIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SrsTarjetasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SrsTarjetasTable,
      SrsTarjeta,
      $$SrsTarjetasTableFilterComposer,
      $$SrsTarjetasTableOrderingComposer,
      $$SrsTarjetasTableAnnotationComposer,
      $$SrsTarjetasTableCreateCompanionBuilder,
      $$SrsTarjetasTableUpdateCompanionBuilder,
      (SrsTarjeta, $$SrsTarjetasTableReferences),
      SrsTarjeta,
      PrefetchHooks Function({bool preguntaId, bool flashcardId})
    >;
typedef $$LogrosTableCreateCompanionBuilder =
    LogrosCompanion Function({
      Value<int> id,
      required String tipo,
      Value<DateTime> fecha,
      Value<String?> metadataJson,
    });
typedef $$LogrosTableUpdateCompanionBuilder =
    LogrosCompanion Function({
      Value<int> id,
      Value<String> tipo,
      Value<DateTime> fecha,
      Value<String?> metadataJson,
    });

class $$LogrosTableFilterComposer
    extends Composer<_$AppDatabase, $LogrosTable> {
  $$LogrosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LogrosTableOrderingComposer
    extends Composer<_$AppDatabase, $LogrosTable> {
  $$LogrosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LogrosTableAnnotationComposer
    extends Composer<_$AppDatabase, $LogrosTable> {
  $$LogrosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<DateTime> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  GeneratedColumn<String> get metadataJson => $composableBuilder(
    column: $table.metadataJson,
    builder: (column) => column,
  );
}

class $$LogrosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LogrosTable,
          Logro,
          $$LogrosTableFilterComposer,
          $$LogrosTableOrderingComposer,
          $$LogrosTableAnnotationComposer,
          $$LogrosTableCreateCompanionBuilder,
          $$LogrosTableUpdateCompanionBuilder,
          (Logro, BaseReferences<_$AppDatabase, $LogrosTable, Logro>),
          Logro,
          PrefetchHooks Function()
        > {
  $$LogrosTableTableManager(_$AppDatabase db, $LogrosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LogrosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LogrosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LogrosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> tipo = const Value.absent(),
                Value<DateTime> fecha = const Value.absent(),
                Value<String?> metadataJson = const Value.absent(),
              }) => LogrosCompanion(
                id: id,
                tipo: tipo,
                fecha: fecha,
                metadataJson: metadataJson,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String tipo,
                Value<DateTime> fecha = const Value.absent(),
                Value<String?> metadataJson = const Value.absent(),
              }) => LogrosCompanion.insert(
                id: id,
                tipo: tipo,
                fecha: fecha,
                metadataJson: metadataJson,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LogrosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LogrosTable,
      Logro,
      $$LogrosTableFilterComposer,
      $$LogrosTableOrderingComposer,
      $$LogrosTableAnnotationComposer,
      $$LogrosTableCreateCompanionBuilder,
      $$LogrosTableUpdateCompanionBuilder,
      (Logro, BaseReferences<_$AppDatabase, $LogrosTable, Logro>),
      Logro,
      PrefetchHooks Function()
    >;
typedef $$AppMetaTableCreateCompanionBuilder =
    AppMetaCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$AppMetaTableUpdateCompanionBuilder =
    AppMetaCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$AppMetaTableFilterComposer
    extends Composer<_$AppDatabase, $AppMetaTable> {
  $$AppMetaTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppMetaTableOrderingComposer
    extends Composer<_$AppDatabase, $AppMetaTable> {
  $$AppMetaTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppMetaTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppMetaTable> {
  $$AppMetaTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$AppMetaTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppMetaTable,
          AppMetaData,
          $$AppMetaTableFilterComposer,
          $$AppMetaTableOrderingComposer,
          $$AppMetaTableAnnotationComposer,
          $$AppMetaTableCreateCompanionBuilder,
          $$AppMetaTableUpdateCompanionBuilder,
          (
            AppMetaData,
            BaseReferences<_$AppDatabase, $AppMetaTable, AppMetaData>,
          ),
          AppMetaData,
          PrefetchHooks Function()
        > {
  $$AppMetaTableTableManager(_$AppDatabase db, $AppMetaTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppMetaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppMetaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppMetaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppMetaCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) =>
                  AppMetaCompanion.insert(key: key, value: value, rowid: rowid),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppMetaTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppMetaTable,
      AppMetaData,
      $$AppMetaTableFilterComposer,
      $$AppMetaTableOrderingComposer,
      $$AppMetaTableAnnotationComposer,
      $$AppMetaTableCreateCompanionBuilder,
      $$AppMetaTableUpdateCompanionBuilder,
      (AppMetaData, BaseReferences<_$AppDatabase, $AppMetaTable, AppMetaData>),
      AppMetaData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$PerfilTableTableManager get perfil =>
      $$PerfilTableTableManager(_db, _db.perfil);
  $$CiclosTableTableManager get ciclos =>
      $$CiclosTableTableManager(_db, _db.ciclos);
  $$CursosTableTableManager get cursos =>
      $$CursosTableTableManager(_db, _db.cursos);
  $$UnidadesTableTableManager get unidades =>
      $$UnidadesTableTableManager(_db, _db.unidades);
  $$MaterialesTableTableManager get materiales =>
      $$MaterialesTableTableManager(_db, _db.materiales);
  $$PreguntasTableTableManager get preguntas =>
      $$PreguntasTableTableManager(_db, _db.preguntas);
  $$FlashcardsTableTableManager get flashcards =>
      $$FlashcardsTableTableManager(_db, _db.flashcards);
  $$IntentosTableTableManager get intentos =>
      $$IntentosTableTableManager(_db, _db.intentos);
  $$SrsTarjetasTableTableManager get srsTarjetas =>
      $$SrsTarjetasTableTableManager(_db, _db.srsTarjetas);
  $$LogrosTableTableManager get logros =>
      $$LogrosTableTableManager(_db, _db.logros);
  $$AppMetaTableTableManager get appMeta =>
      $$AppMetaTableTableManager(_db, _db.appMeta);
}
