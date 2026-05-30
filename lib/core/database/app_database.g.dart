// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $EquiposTableTable extends EquiposTable
    with TableInfo<$EquiposTableTable, EquiposTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EquiposTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
      'nombre', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _descripcionMeta =
      const VerificationMeta('descripcion');
  @override
  late final GeneratedColumn<String> descripcion = GeneratedColumn<String>(
      'descripcion', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _categoriaMeta =
      const VerificationMeta('categoria');
  @override
  late final GeneratedColumn<String> categoria = GeneratedColumn<String>(
      'categoria', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _estadoMeta = const VerificationMeta('estado');
  @override
  late final GeneratedColumn<String> estado = GeneratedColumn<String>(
      'estado', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _cantidadTotalMeta =
      const VerificationMeta('cantidadTotal');
  @override
  late final GeneratedColumn<int> cantidadTotal = GeneratedColumn<int>(
      'cantidad_total', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _cantidadDisponibleMeta =
      const VerificationMeta('cantidadDisponible');
  @override
  late final GeneratedColumn<int> cantidadDisponible = GeneratedColumn<int>(
      'cantidad_disponible', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _precioPorDiaMeta =
      const VerificationMeta('precioPorDia');
  @override
  late final GeneratedColumn<double> precioPorDia = GeneratedColumn<double>(
      'precio_por_dia', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _fotoUrlMeta =
      const VerificationMeta('fotoUrl');
  @override
  late final GeneratedColumn<String> fotoUrl = GeneratedColumn<String>(
      'foto_url', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _marcaMeta = const VerificationMeta('marca');
  @override
  late final GeneratedColumn<String> marca = GeneratedColumn<String>(
      'marca', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _modeloMeta = const VerificationMeta('modelo');
  @override
  late final GeneratedColumn<String> modelo = GeneratedColumn<String>(
      'modelo', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _potenciaWattsMeta =
      const VerificationMeta('potenciaWatts');
  @override
  late final GeneratedColumn<double> potenciaWatts = GeneratedColumn<double>(
      'potencia_watts', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _fechaLibreDesdeMeta =
      const VerificationMeta('fechaLibreDesde');
  @override
  late final GeneratedColumn<String> fechaLibreDesde = GeneratedColumn<String>(
      'fecha_libre_desde', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _creadoEnMeta =
      const VerificationMeta('creadoEn');
  @override
  late final GeneratedColumn<String> creadoEn = GeneratedColumn<String>(
      'creado_en', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _actualizadoEnMeta =
      const VerificationMeta('actualizadoEn');
  @override
  late final GeneratedColumn<String> actualizadoEn = GeneratedColumn<String>(
      'actualizado_en', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        nombre,
        descripcion,
        categoria,
        estado,
        cantidadTotal,
        cantidadDisponible,
        precioPorDia,
        fotoUrl,
        marca,
        modelo,
        potenciaWatts,
        fechaLibreDesde,
        creadoEn,
        actualizadoEn
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'equipos_table';
  @override
  VerificationContext validateIntegrity(Insertable<EquiposTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('nombre')) {
      context.handle(_nombreMeta,
          nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta));
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('descripcion')) {
      context.handle(
          _descripcionMeta,
          descripcion.isAcceptableOrUnknown(
              data['descripcion']!, _descripcionMeta));
    } else if (isInserting) {
      context.missing(_descripcionMeta);
    }
    if (data.containsKey('categoria')) {
      context.handle(_categoriaMeta,
          categoria.isAcceptableOrUnknown(data['categoria']!, _categoriaMeta));
    } else if (isInserting) {
      context.missing(_categoriaMeta);
    }
    if (data.containsKey('estado')) {
      context.handle(_estadoMeta,
          estado.isAcceptableOrUnknown(data['estado']!, _estadoMeta));
    } else if (isInserting) {
      context.missing(_estadoMeta);
    }
    if (data.containsKey('cantidad_total')) {
      context.handle(
          _cantidadTotalMeta,
          cantidadTotal.isAcceptableOrUnknown(
              data['cantidad_total']!, _cantidadTotalMeta));
    } else if (isInserting) {
      context.missing(_cantidadTotalMeta);
    }
    if (data.containsKey('cantidad_disponible')) {
      context.handle(
          _cantidadDisponibleMeta,
          cantidadDisponible.isAcceptableOrUnknown(
              data['cantidad_disponible']!, _cantidadDisponibleMeta));
    } else if (isInserting) {
      context.missing(_cantidadDisponibleMeta);
    }
    if (data.containsKey('precio_por_dia')) {
      context.handle(
          _precioPorDiaMeta,
          precioPorDia.isAcceptableOrUnknown(
              data['precio_por_dia']!, _precioPorDiaMeta));
    } else if (isInserting) {
      context.missing(_precioPorDiaMeta);
    }
    if (data.containsKey('foto_url')) {
      context.handle(_fotoUrlMeta,
          fotoUrl.isAcceptableOrUnknown(data['foto_url']!, _fotoUrlMeta));
    }
    if (data.containsKey('marca')) {
      context.handle(
          _marcaMeta, marca.isAcceptableOrUnknown(data['marca']!, _marcaMeta));
    }
    if (data.containsKey('modelo')) {
      context.handle(_modeloMeta,
          modelo.isAcceptableOrUnknown(data['modelo']!, _modeloMeta));
    }
    if (data.containsKey('potencia_watts')) {
      context.handle(
          _potenciaWattsMeta,
          potenciaWatts.isAcceptableOrUnknown(
              data['potencia_watts']!, _potenciaWattsMeta));
    }
    if (data.containsKey('fecha_libre_desde')) {
      context.handle(
          _fechaLibreDesdeMeta,
          fechaLibreDesde.isAcceptableOrUnknown(
              data['fecha_libre_desde']!, _fechaLibreDesdeMeta));
    }
    if (data.containsKey('creado_en')) {
      context.handle(_creadoEnMeta,
          creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta));
    } else if (isInserting) {
      context.missing(_creadoEnMeta);
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
          _actualizadoEnMeta,
          actualizadoEn.isAcceptableOrUnknown(
              data['actualizado_en']!, _actualizadoEnMeta));
    } else if (isInserting) {
      context.missing(_actualizadoEnMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EquiposTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EquiposTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      nombre: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nombre'])!,
      descripcion: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}descripcion'])!,
      categoria: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}categoria'])!,
      estado: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}estado'])!,
      cantidadTotal: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}cantidad_total'])!,
      cantidadDisponible: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}cantidad_disponible'])!,
      precioPorDia: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}precio_por_dia'])!,
      fotoUrl: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}foto_url']),
      marca: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}marca']),
      modelo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}modelo']),
      potenciaWatts: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}potencia_watts']),
      fechaLibreDesde: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}fecha_libre_desde']),
      creadoEn: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}creado_en'])!,
      actualizadoEn: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}actualizado_en'])!,
    );
  }

  @override
  $EquiposTableTable createAlias(String alias) {
    return $EquiposTableTable(attachedDatabase, alias);
  }
}

class EquiposTableData extends DataClass
    implements Insertable<EquiposTableData> {
  final String id;
  final String nombre;
  final String descripcion;
  final String categoria;
  final String estado;
  final int cantidadTotal;
  final int cantidadDisponible;
  final double precioPorDia;
  final String? fotoUrl;
  final String? marca;
  final String? modelo;
  final double? potenciaWatts;
  final String? fechaLibreDesde;
  final String creadoEn;
  final String actualizadoEn;
  const EquiposTableData(
      {required this.id,
      required this.nombre,
      required this.descripcion,
      required this.categoria,
      required this.estado,
      required this.cantidadTotal,
      required this.cantidadDisponible,
      required this.precioPorDia,
      this.fotoUrl,
      this.marca,
      this.modelo,
      this.potenciaWatts,
      this.fechaLibreDesde,
      required this.creadoEn,
      required this.actualizadoEn});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['nombre'] = Variable<String>(nombre);
    map['descripcion'] = Variable<String>(descripcion);
    map['categoria'] = Variable<String>(categoria);
    map['estado'] = Variable<String>(estado);
    map['cantidad_total'] = Variable<int>(cantidadTotal);
    map['cantidad_disponible'] = Variable<int>(cantidadDisponible);
    map['precio_por_dia'] = Variable<double>(precioPorDia);
    if (!nullToAbsent || fotoUrl != null) {
      map['foto_url'] = Variable<String>(fotoUrl);
    }
    if (!nullToAbsent || marca != null) {
      map['marca'] = Variable<String>(marca);
    }
    if (!nullToAbsent || modelo != null) {
      map['modelo'] = Variable<String>(modelo);
    }
    if (!nullToAbsent || potenciaWatts != null) {
      map['potencia_watts'] = Variable<double>(potenciaWatts);
    }
    if (!nullToAbsent || fechaLibreDesde != null) {
      map['fecha_libre_desde'] = Variable<String>(fechaLibreDesde);
    }
    map['creado_en'] = Variable<String>(creadoEn);
    map['actualizado_en'] = Variable<String>(actualizadoEn);
    return map;
  }

  EquiposTableCompanion toCompanion(bool nullToAbsent) {
    return EquiposTableCompanion(
      id: Value(id),
      nombre: Value(nombre),
      descripcion: Value(descripcion),
      categoria: Value(categoria),
      estado: Value(estado),
      cantidadTotal: Value(cantidadTotal),
      cantidadDisponible: Value(cantidadDisponible),
      precioPorDia: Value(precioPorDia),
      fotoUrl: fotoUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(fotoUrl),
      marca:
          marca == null && nullToAbsent ? const Value.absent() : Value(marca),
      modelo:
          modelo == null && nullToAbsent ? const Value.absent() : Value(modelo),
      potenciaWatts: potenciaWatts == null && nullToAbsent
          ? const Value.absent()
          : Value(potenciaWatts),
      fechaLibreDesde: fechaLibreDesde == null && nullToAbsent
          ? const Value.absent()
          : Value(fechaLibreDesde),
      creadoEn: Value(creadoEn),
      actualizadoEn: Value(actualizadoEn),
    );
  }

  factory EquiposTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EquiposTableData(
      id: serializer.fromJson<String>(json['id']),
      nombre: serializer.fromJson<String>(json['nombre']),
      descripcion: serializer.fromJson<String>(json['descripcion']),
      categoria: serializer.fromJson<String>(json['categoria']),
      estado: serializer.fromJson<String>(json['estado']),
      cantidadTotal: serializer.fromJson<int>(json['cantidadTotal']),
      cantidadDisponible: serializer.fromJson<int>(json['cantidadDisponible']),
      precioPorDia: serializer.fromJson<double>(json['precioPorDia']),
      fotoUrl: serializer.fromJson<String?>(json['fotoUrl']),
      marca: serializer.fromJson<String?>(json['marca']),
      modelo: serializer.fromJson<String?>(json['modelo']),
      potenciaWatts: serializer.fromJson<double?>(json['potenciaWatts']),
      fechaLibreDesde: serializer.fromJson<String?>(json['fechaLibreDesde']),
      creadoEn: serializer.fromJson<String>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<String>(json['actualizadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nombre': serializer.toJson<String>(nombre),
      'descripcion': serializer.toJson<String>(descripcion),
      'categoria': serializer.toJson<String>(categoria),
      'estado': serializer.toJson<String>(estado),
      'cantidadTotal': serializer.toJson<int>(cantidadTotal),
      'cantidadDisponible': serializer.toJson<int>(cantidadDisponible),
      'precioPorDia': serializer.toJson<double>(precioPorDia),
      'fotoUrl': serializer.toJson<String?>(fotoUrl),
      'marca': serializer.toJson<String?>(marca),
      'modelo': serializer.toJson<String?>(modelo),
      'potenciaWatts': serializer.toJson<double?>(potenciaWatts),
      'fechaLibreDesde': serializer.toJson<String?>(fechaLibreDesde),
      'creadoEn': serializer.toJson<String>(creadoEn),
      'actualizadoEn': serializer.toJson<String>(actualizadoEn),
    };
  }

  EquiposTableData copyWith(
          {String? id,
          String? nombre,
          String? descripcion,
          String? categoria,
          String? estado,
          int? cantidadTotal,
          int? cantidadDisponible,
          double? precioPorDia,
          Value<String?> fotoUrl = const Value.absent(),
          Value<String?> marca = const Value.absent(),
          Value<String?> modelo = const Value.absent(),
          Value<double?> potenciaWatts = const Value.absent(),
          Value<String?> fechaLibreDesde = const Value.absent(),
          String? creadoEn,
          String? actualizadoEn}) =>
      EquiposTableData(
        id: id ?? this.id,
        nombre: nombre ?? this.nombre,
        descripcion: descripcion ?? this.descripcion,
        categoria: categoria ?? this.categoria,
        estado: estado ?? this.estado,
        cantidadTotal: cantidadTotal ?? this.cantidadTotal,
        cantidadDisponible: cantidadDisponible ?? this.cantidadDisponible,
        precioPorDia: precioPorDia ?? this.precioPorDia,
        fotoUrl: fotoUrl.present ? fotoUrl.value : this.fotoUrl,
        marca: marca.present ? marca.value : this.marca,
        modelo: modelo.present ? modelo.value : this.modelo,
        potenciaWatts:
            potenciaWatts.present ? potenciaWatts.value : this.potenciaWatts,
        fechaLibreDesde: fechaLibreDesde.present
            ? fechaLibreDesde.value
            : this.fechaLibreDesde,
        creadoEn: creadoEn ?? this.creadoEn,
        actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      );
  EquiposTableData copyWithCompanion(EquiposTableCompanion data) {
    return EquiposTableData(
      id: data.id.present ? data.id.value : this.id,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      descripcion:
          data.descripcion.present ? data.descripcion.value : this.descripcion,
      categoria: data.categoria.present ? data.categoria.value : this.categoria,
      estado: data.estado.present ? data.estado.value : this.estado,
      cantidadTotal: data.cantidadTotal.present
          ? data.cantidadTotal.value
          : this.cantidadTotal,
      cantidadDisponible: data.cantidadDisponible.present
          ? data.cantidadDisponible.value
          : this.cantidadDisponible,
      precioPorDia: data.precioPorDia.present
          ? data.precioPorDia.value
          : this.precioPorDia,
      fotoUrl: data.fotoUrl.present ? data.fotoUrl.value : this.fotoUrl,
      marca: data.marca.present ? data.marca.value : this.marca,
      modelo: data.modelo.present ? data.modelo.value : this.modelo,
      potenciaWatts: data.potenciaWatts.present
          ? data.potenciaWatts.value
          : this.potenciaWatts,
      fechaLibreDesde: data.fechaLibreDesde.present
          ? data.fechaLibreDesde.value
          : this.fechaLibreDesde,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EquiposTableData(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('descripcion: $descripcion, ')
          ..write('categoria: $categoria, ')
          ..write('estado: $estado, ')
          ..write('cantidadTotal: $cantidadTotal, ')
          ..write('cantidadDisponible: $cantidadDisponible, ')
          ..write('precioPorDia: $precioPorDia, ')
          ..write('fotoUrl: $fotoUrl, ')
          ..write('marca: $marca, ')
          ..write('modelo: $modelo, ')
          ..write('potenciaWatts: $potenciaWatts, ')
          ..write('fechaLibreDesde: $fechaLibreDesde, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      nombre,
      descripcion,
      categoria,
      estado,
      cantidadTotal,
      cantidadDisponible,
      precioPorDia,
      fotoUrl,
      marca,
      modelo,
      potenciaWatts,
      fechaLibreDesde,
      creadoEn,
      actualizadoEn);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EquiposTableData &&
          other.id == this.id &&
          other.nombre == this.nombre &&
          other.descripcion == this.descripcion &&
          other.categoria == this.categoria &&
          other.estado == this.estado &&
          other.cantidadTotal == this.cantidadTotal &&
          other.cantidadDisponible == this.cantidadDisponible &&
          other.precioPorDia == this.precioPorDia &&
          other.fotoUrl == this.fotoUrl &&
          other.marca == this.marca &&
          other.modelo == this.modelo &&
          other.potenciaWatts == this.potenciaWatts &&
          other.fechaLibreDesde == this.fechaLibreDesde &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn);
}

class EquiposTableCompanion extends UpdateCompanion<EquiposTableData> {
  final Value<String> id;
  final Value<String> nombre;
  final Value<String> descripcion;
  final Value<String> categoria;
  final Value<String> estado;
  final Value<int> cantidadTotal;
  final Value<int> cantidadDisponible;
  final Value<double> precioPorDia;
  final Value<String?> fotoUrl;
  final Value<String?> marca;
  final Value<String?> modelo;
  final Value<double?> potenciaWatts;
  final Value<String?> fechaLibreDesde;
  final Value<String> creadoEn;
  final Value<String> actualizadoEn;
  final Value<int> rowid;
  const EquiposTableCompanion({
    this.id = const Value.absent(),
    this.nombre = const Value.absent(),
    this.descripcion = const Value.absent(),
    this.categoria = const Value.absent(),
    this.estado = const Value.absent(),
    this.cantidadTotal = const Value.absent(),
    this.cantidadDisponible = const Value.absent(),
    this.precioPorDia = const Value.absent(),
    this.fotoUrl = const Value.absent(),
    this.marca = const Value.absent(),
    this.modelo = const Value.absent(),
    this.potenciaWatts = const Value.absent(),
    this.fechaLibreDesde = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EquiposTableCompanion.insert({
    required String id,
    required String nombre,
    required String descripcion,
    required String categoria,
    required String estado,
    required int cantidadTotal,
    required int cantidadDisponible,
    required double precioPorDia,
    this.fotoUrl = const Value.absent(),
    this.marca = const Value.absent(),
    this.modelo = const Value.absent(),
    this.potenciaWatts = const Value.absent(),
    this.fechaLibreDesde = const Value.absent(),
    required String creadoEn,
    required String actualizadoEn,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        nombre = Value(nombre),
        descripcion = Value(descripcion),
        categoria = Value(categoria),
        estado = Value(estado),
        cantidadTotal = Value(cantidadTotal),
        cantidadDisponible = Value(cantidadDisponible),
        precioPorDia = Value(precioPorDia),
        creadoEn = Value(creadoEn),
        actualizadoEn = Value(actualizadoEn);
  static Insertable<EquiposTableData> custom({
    Expression<String>? id,
    Expression<String>? nombre,
    Expression<String>? descripcion,
    Expression<String>? categoria,
    Expression<String>? estado,
    Expression<int>? cantidadTotal,
    Expression<int>? cantidadDisponible,
    Expression<double>? precioPorDia,
    Expression<String>? fotoUrl,
    Expression<String>? marca,
    Expression<String>? modelo,
    Expression<double>? potenciaWatts,
    Expression<String>? fechaLibreDesde,
    Expression<String>? creadoEn,
    Expression<String>? actualizadoEn,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nombre != null) 'nombre': nombre,
      if (descripcion != null) 'descripcion': descripcion,
      if (categoria != null) 'categoria': categoria,
      if (estado != null) 'estado': estado,
      if (cantidadTotal != null) 'cantidad_total': cantidadTotal,
      if (cantidadDisponible != null) 'cantidad_disponible': cantidadDisponible,
      if (precioPorDia != null) 'precio_por_dia': precioPorDia,
      if (fotoUrl != null) 'foto_url': fotoUrl,
      if (marca != null) 'marca': marca,
      if (modelo != null) 'modelo': modelo,
      if (potenciaWatts != null) 'potencia_watts': potenciaWatts,
      if (fechaLibreDesde != null) 'fecha_libre_desde': fechaLibreDesde,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EquiposTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? nombre,
      Value<String>? descripcion,
      Value<String>? categoria,
      Value<String>? estado,
      Value<int>? cantidadTotal,
      Value<int>? cantidadDisponible,
      Value<double>? precioPorDia,
      Value<String?>? fotoUrl,
      Value<String?>? marca,
      Value<String?>? modelo,
      Value<double?>? potenciaWatts,
      Value<String?>? fechaLibreDesde,
      Value<String>? creadoEn,
      Value<String>? actualizadoEn,
      Value<int>? rowid}) {
    return EquiposTableCompanion(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      descripcion: descripcion ?? this.descripcion,
      categoria: categoria ?? this.categoria,
      estado: estado ?? this.estado,
      cantidadTotal: cantidadTotal ?? this.cantidadTotal,
      cantidadDisponible: cantidadDisponible ?? this.cantidadDisponible,
      precioPorDia: precioPorDia ?? this.precioPorDia,
      fotoUrl: fotoUrl ?? this.fotoUrl,
      marca: marca ?? this.marca,
      modelo: modelo ?? this.modelo,
      potenciaWatts: potenciaWatts ?? this.potenciaWatts,
      fechaLibreDesde: fechaLibreDesde ?? this.fechaLibreDesde,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (descripcion.present) {
      map['descripcion'] = Variable<String>(descripcion.value);
    }
    if (categoria.present) {
      map['categoria'] = Variable<String>(categoria.value);
    }
    if (estado.present) {
      map['estado'] = Variable<String>(estado.value);
    }
    if (cantidadTotal.present) {
      map['cantidad_total'] = Variable<int>(cantidadTotal.value);
    }
    if (cantidadDisponible.present) {
      map['cantidad_disponible'] = Variable<int>(cantidadDisponible.value);
    }
    if (precioPorDia.present) {
      map['precio_por_dia'] = Variable<double>(precioPorDia.value);
    }
    if (fotoUrl.present) {
      map['foto_url'] = Variable<String>(fotoUrl.value);
    }
    if (marca.present) {
      map['marca'] = Variable<String>(marca.value);
    }
    if (modelo.present) {
      map['modelo'] = Variable<String>(modelo.value);
    }
    if (potenciaWatts.present) {
      map['potencia_watts'] = Variable<double>(potenciaWatts.value);
    }
    if (fechaLibreDesde.present) {
      map['fecha_libre_desde'] = Variable<String>(fechaLibreDesde.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<String>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<String>(actualizadoEn.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EquiposTableCompanion(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('descripcion: $descripcion, ')
          ..write('categoria: $categoria, ')
          ..write('estado: $estado, ')
          ..write('cantidadTotal: $cantidadTotal, ')
          ..write('cantidadDisponible: $cantidadDisponible, ')
          ..write('precioPorDia: $precioPorDia, ')
          ..write('fotoUrl: $fotoUrl, ')
          ..write('marca: $marca, ')
          ..write('modelo: $modelo, ')
          ..write('potenciaWatts: $potenciaWatts, ')
          ..write('fechaLibreDesde: $fechaLibreDesde, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReservasTableTable extends ReservasTable
    with TableInfo<$ReservasTableTable, ReservasTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReservasTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _clienteIdMeta =
      const VerificationMeta('clienteId');
  @override
  late final GeneratedColumn<String> clienteId = GeneratedColumn<String>(
      'cliente_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _clienteNombreMeta =
      const VerificationMeta('clienteNombre');
  @override
  late final GeneratedColumn<String> clienteNombre = GeneratedColumn<String>(
      'cliente_nombre', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _itemsJsonMeta =
      const VerificationMeta('itemsJson');
  @override
  late final GeneratedColumn<String> itemsJson = GeneratedColumn<String>(
      'items_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _fechaInicioMeta =
      const VerificationMeta('fechaInicio');
  @override
  late final GeneratedColumn<String> fechaInicio = GeneratedColumn<String>(
      'fecha_inicio', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _fechaFinMeta =
      const VerificationMeta('fechaFin');
  @override
  late final GeneratedColumn<String> fechaFin = GeneratedColumn<String>(
      'fecha_fin', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _estadoMeta = const VerificationMeta('estado');
  @override
  late final GeneratedColumn<String> estado = GeneratedColumn<String>(
      'estado', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _totalCalculadoMeta =
      const VerificationMeta('totalCalculado');
  @override
  late final GeneratedColumn<double> totalCalculado = GeneratedColumn<double>(
      'total_calculado', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _comboIdMeta =
      const VerificationMeta('comboId');
  @override
  late final GeneratedColumn<String> comboId = GeneratedColumn<String>(
      'combo_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _notaEventoMeta =
      const VerificationMeta('notaEvento');
  @override
  late final GeneratedColumn<String> notaEvento = GeneratedColumn<String>(
      'nota_evento', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _lugarEntregaMeta =
      const VerificationMeta('lugarEntrega');
  @override
  late final GeneratedColumn<String> lugarEntrega = GeneratedColumn<String>(
      'lugar_entrega', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _creadoEnMeta =
      const VerificationMeta('creadoEn');
  @override
  late final GeneratedColumn<String> creadoEn = GeneratedColumn<String>(
      'creado_en', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        clienteId,
        clienteNombre,
        itemsJson,
        fechaInicio,
        fechaFin,
        estado,
        totalCalculado,
        comboId,
        notaEvento,
        lugarEntrega,
        creadoEn
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reservas_table';
  @override
  VerificationContext validateIntegrity(Insertable<ReservasTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('cliente_id')) {
      context.handle(_clienteIdMeta,
          clienteId.isAcceptableOrUnknown(data['cliente_id']!, _clienteIdMeta));
    } else if (isInserting) {
      context.missing(_clienteIdMeta);
    }
    if (data.containsKey('cliente_nombre')) {
      context.handle(
          _clienteNombreMeta,
          clienteNombre.isAcceptableOrUnknown(
              data['cliente_nombre']!, _clienteNombreMeta));
    } else if (isInserting) {
      context.missing(_clienteNombreMeta);
    }
    if (data.containsKey('items_json')) {
      context.handle(_itemsJsonMeta,
          itemsJson.isAcceptableOrUnknown(data['items_json']!, _itemsJsonMeta));
    } else if (isInserting) {
      context.missing(_itemsJsonMeta);
    }
    if (data.containsKey('fecha_inicio')) {
      context.handle(
          _fechaInicioMeta,
          fechaInicio.isAcceptableOrUnknown(
              data['fecha_inicio']!, _fechaInicioMeta));
    } else if (isInserting) {
      context.missing(_fechaInicioMeta);
    }
    if (data.containsKey('fecha_fin')) {
      context.handle(_fechaFinMeta,
          fechaFin.isAcceptableOrUnknown(data['fecha_fin']!, _fechaFinMeta));
    } else if (isInserting) {
      context.missing(_fechaFinMeta);
    }
    if (data.containsKey('estado')) {
      context.handle(_estadoMeta,
          estado.isAcceptableOrUnknown(data['estado']!, _estadoMeta));
    } else if (isInserting) {
      context.missing(_estadoMeta);
    }
    if (data.containsKey('total_calculado')) {
      context.handle(
          _totalCalculadoMeta,
          totalCalculado.isAcceptableOrUnknown(
              data['total_calculado']!, _totalCalculadoMeta));
    } else if (isInserting) {
      context.missing(_totalCalculadoMeta);
    }
    if (data.containsKey('combo_id')) {
      context.handle(_comboIdMeta,
          comboId.isAcceptableOrUnknown(data['combo_id']!, _comboIdMeta));
    }
    if (data.containsKey('nota_evento')) {
      context.handle(
          _notaEventoMeta,
          notaEvento.isAcceptableOrUnknown(
              data['nota_evento']!, _notaEventoMeta));
    }
    if (data.containsKey('lugar_entrega')) {
      context.handle(
          _lugarEntregaMeta,
          lugarEntrega.isAcceptableOrUnknown(
              data['lugar_entrega']!, _lugarEntregaMeta));
    }
    if (data.containsKey('creado_en')) {
      context.handle(_creadoEnMeta,
          creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta));
    } else if (isInserting) {
      context.missing(_creadoEnMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReservasTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReservasTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      clienteId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cliente_id'])!,
      clienteNombre: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cliente_nombre'])!,
      itemsJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}items_json'])!,
      fechaInicio: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}fecha_inicio'])!,
      fechaFin: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}fecha_fin'])!,
      estado: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}estado'])!,
      totalCalculado: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}total_calculado'])!,
      comboId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}combo_id']),
      notaEvento: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nota_evento']),
      lugarEntrega: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}lugar_entrega']),
      creadoEn: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}creado_en'])!,
    );
  }

  @override
  $ReservasTableTable createAlias(String alias) {
    return $ReservasTableTable(attachedDatabase, alias);
  }
}

class ReservasTableData extends DataClass
    implements Insertable<ReservasTableData> {
  final String id;
  final String clienteId;
  final String clienteNombre;
  final String itemsJson;
  final String fechaInicio;
  final String fechaFin;
  final String estado;
  final double totalCalculado;
  final String? comboId;
  final String? notaEvento;
  final String? lugarEntrega;
  final String creadoEn;
  const ReservasTableData(
      {required this.id,
      required this.clienteId,
      required this.clienteNombre,
      required this.itemsJson,
      required this.fechaInicio,
      required this.fechaFin,
      required this.estado,
      required this.totalCalculado,
      this.comboId,
      this.notaEvento,
      this.lugarEntrega,
      required this.creadoEn});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['cliente_id'] = Variable<String>(clienteId);
    map['cliente_nombre'] = Variable<String>(clienteNombre);
    map['items_json'] = Variable<String>(itemsJson);
    map['fecha_inicio'] = Variable<String>(fechaInicio);
    map['fecha_fin'] = Variable<String>(fechaFin);
    map['estado'] = Variable<String>(estado);
    map['total_calculado'] = Variable<double>(totalCalculado);
    if (!nullToAbsent || comboId != null) {
      map['combo_id'] = Variable<String>(comboId);
    }
    if (!nullToAbsent || notaEvento != null) {
      map['nota_evento'] = Variable<String>(notaEvento);
    }
    if (!nullToAbsent || lugarEntrega != null) {
      map['lugar_entrega'] = Variable<String>(lugarEntrega);
    }
    map['creado_en'] = Variable<String>(creadoEn);
    return map;
  }

  ReservasTableCompanion toCompanion(bool nullToAbsent) {
    return ReservasTableCompanion(
      id: Value(id),
      clienteId: Value(clienteId),
      clienteNombre: Value(clienteNombre),
      itemsJson: Value(itemsJson),
      fechaInicio: Value(fechaInicio),
      fechaFin: Value(fechaFin),
      estado: Value(estado),
      totalCalculado: Value(totalCalculado),
      comboId: comboId == null && nullToAbsent
          ? const Value.absent()
          : Value(comboId),
      notaEvento: notaEvento == null && nullToAbsent
          ? const Value.absent()
          : Value(notaEvento),
      lugarEntrega: lugarEntrega == null && nullToAbsent
          ? const Value.absent()
          : Value(lugarEntrega),
      creadoEn: Value(creadoEn),
    );
  }

  factory ReservasTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReservasTableData(
      id: serializer.fromJson<String>(json['id']),
      clienteId: serializer.fromJson<String>(json['clienteId']),
      clienteNombre: serializer.fromJson<String>(json['clienteNombre']),
      itemsJson: serializer.fromJson<String>(json['itemsJson']),
      fechaInicio: serializer.fromJson<String>(json['fechaInicio']),
      fechaFin: serializer.fromJson<String>(json['fechaFin']),
      estado: serializer.fromJson<String>(json['estado']),
      totalCalculado: serializer.fromJson<double>(json['totalCalculado']),
      comboId: serializer.fromJson<String?>(json['comboId']),
      notaEvento: serializer.fromJson<String?>(json['notaEvento']),
      lugarEntrega: serializer.fromJson<String?>(json['lugarEntrega']),
      creadoEn: serializer.fromJson<String>(json['creadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'clienteId': serializer.toJson<String>(clienteId),
      'clienteNombre': serializer.toJson<String>(clienteNombre),
      'itemsJson': serializer.toJson<String>(itemsJson),
      'fechaInicio': serializer.toJson<String>(fechaInicio),
      'fechaFin': serializer.toJson<String>(fechaFin),
      'estado': serializer.toJson<String>(estado),
      'totalCalculado': serializer.toJson<double>(totalCalculado),
      'comboId': serializer.toJson<String?>(comboId),
      'notaEvento': serializer.toJson<String?>(notaEvento),
      'lugarEntrega': serializer.toJson<String?>(lugarEntrega),
      'creadoEn': serializer.toJson<String>(creadoEn),
    };
  }

  ReservasTableData copyWith(
          {String? id,
          String? clienteId,
          String? clienteNombre,
          String? itemsJson,
          String? fechaInicio,
          String? fechaFin,
          String? estado,
          double? totalCalculado,
          Value<String?> comboId = const Value.absent(),
          Value<String?> notaEvento = const Value.absent(),
          Value<String?> lugarEntrega = const Value.absent(),
          String? creadoEn}) =>
      ReservasTableData(
        id: id ?? this.id,
        clienteId: clienteId ?? this.clienteId,
        clienteNombre: clienteNombre ?? this.clienteNombre,
        itemsJson: itemsJson ?? this.itemsJson,
        fechaInicio: fechaInicio ?? this.fechaInicio,
        fechaFin: fechaFin ?? this.fechaFin,
        estado: estado ?? this.estado,
        totalCalculado: totalCalculado ?? this.totalCalculado,
        comboId: comboId.present ? comboId.value : this.comboId,
        notaEvento: notaEvento.present ? notaEvento.value : this.notaEvento,
        lugarEntrega:
            lugarEntrega.present ? lugarEntrega.value : this.lugarEntrega,
        creadoEn: creadoEn ?? this.creadoEn,
      );
  ReservasTableData copyWithCompanion(ReservasTableCompanion data) {
    return ReservasTableData(
      id: data.id.present ? data.id.value : this.id,
      clienteId: data.clienteId.present ? data.clienteId.value : this.clienteId,
      clienteNombre: data.clienteNombre.present
          ? data.clienteNombre.value
          : this.clienteNombre,
      itemsJson: data.itemsJson.present ? data.itemsJson.value : this.itemsJson,
      fechaInicio:
          data.fechaInicio.present ? data.fechaInicio.value : this.fechaInicio,
      fechaFin: data.fechaFin.present ? data.fechaFin.value : this.fechaFin,
      estado: data.estado.present ? data.estado.value : this.estado,
      totalCalculado: data.totalCalculado.present
          ? data.totalCalculado.value
          : this.totalCalculado,
      comboId: data.comboId.present ? data.comboId.value : this.comboId,
      notaEvento:
          data.notaEvento.present ? data.notaEvento.value : this.notaEvento,
      lugarEntrega: data.lugarEntrega.present
          ? data.lugarEntrega.value
          : this.lugarEntrega,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReservasTableData(')
          ..write('id: $id, ')
          ..write('clienteId: $clienteId, ')
          ..write('clienteNombre: $clienteNombre, ')
          ..write('itemsJson: $itemsJson, ')
          ..write('fechaInicio: $fechaInicio, ')
          ..write('fechaFin: $fechaFin, ')
          ..write('estado: $estado, ')
          ..write('totalCalculado: $totalCalculado, ')
          ..write('comboId: $comboId, ')
          ..write('notaEvento: $notaEvento, ')
          ..write('lugarEntrega: $lugarEntrega, ')
          ..write('creadoEn: $creadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      clienteId,
      clienteNombre,
      itemsJson,
      fechaInicio,
      fechaFin,
      estado,
      totalCalculado,
      comboId,
      notaEvento,
      lugarEntrega,
      creadoEn);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReservasTableData &&
          other.id == this.id &&
          other.clienteId == this.clienteId &&
          other.clienteNombre == this.clienteNombre &&
          other.itemsJson == this.itemsJson &&
          other.fechaInicio == this.fechaInicio &&
          other.fechaFin == this.fechaFin &&
          other.estado == this.estado &&
          other.totalCalculado == this.totalCalculado &&
          other.comboId == this.comboId &&
          other.notaEvento == this.notaEvento &&
          other.lugarEntrega == this.lugarEntrega &&
          other.creadoEn == this.creadoEn);
}

class ReservasTableCompanion extends UpdateCompanion<ReservasTableData> {
  final Value<String> id;
  final Value<String> clienteId;
  final Value<String> clienteNombre;
  final Value<String> itemsJson;
  final Value<String> fechaInicio;
  final Value<String> fechaFin;
  final Value<String> estado;
  final Value<double> totalCalculado;
  final Value<String?> comboId;
  final Value<String?> notaEvento;
  final Value<String?> lugarEntrega;
  final Value<String> creadoEn;
  final Value<int> rowid;
  const ReservasTableCompanion({
    this.id = const Value.absent(),
    this.clienteId = const Value.absent(),
    this.clienteNombre = const Value.absent(),
    this.itemsJson = const Value.absent(),
    this.fechaInicio = const Value.absent(),
    this.fechaFin = const Value.absent(),
    this.estado = const Value.absent(),
    this.totalCalculado = const Value.absent(),
    this.comboId = const Value.absent(),
    this.notaEvento = const Value.absent(),
    this.lugarEntrega = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReservasTableCompanion.insert({
    required String id,
    required String clienteId,
    required String clienteNombre,
    required String itemsJson,
    required String fechaInicio,
    required String fechaFin,
    required String estado,
    required double totalCalculado,
    this.comboId = const Value.absent(),
    this.notaEvento = const Value.absent(),
    this.lugarEntrega = const Value.absent(),
    required String creadoEn,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        clienteId = Value(clienteId),
        clienteNombre = Value(clienteNombre),
        itemsJson = Value(itemsJson),
        fechaInicio = Value(fechaInicio),
        fechaFin = Value(fechaFin),
        estado = Value(estado),
        totalCalculado = Value(totalCalculado),
        creadoEn = Value(creadoEn);
  static Insertable<ReservasTableData> custom({
    Expression<String>? id,
    Expression<String>? clienteId,
    Expression<String>? clienteNombre,
    Expression<String>? itemsJson,
    Expression<String>? fechaInicio,
    Expression<String>? fechaFin,
    Expression<String>? estado,
    Expression<double>? totalCalculado,
    Expression<String>? comboId,
    Expression<String>? notaEvento,
    Expression<String>? lugarEntrega,
    Expression<String>? creadoEn,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (clienteId != null) 'cliente_id': clienteId,
      if (clienteNombre != null) 'cliente_nombre': clienteNombre,
      if (itemsJson != null) 'items_json': itemsJson,
      if (fechaInicio != null) 'fecha_inicio': fechaInicio,
      if (fechaFin != null) 'fecha_fin': fechaFin,
      if (estado != null) 'estado': estado,
      if (totalCalculado != null) 'total_calculado': totalCalculado,
      if (comboId != null) 'combo_id': comboId,
      if (notaEvento != null) 'nota_evento': notaEvento,
      if (lugarEntrega != null) 'lugar_entrega': lugarEntrega,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReservasTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? clienteId,
      Value<String>? clienteNombre,
      Value<String>? itemsJson,
      Value<String>? fechaInicio,
      Value<String>? fechaFin,
      Value<String>? estado,
      Value<double>? totalCalculado,
      Value<String?>? comboId,
      Value<String?>? notaEvento,
      Value<String?>? lugarEntrega,
      Value<String>? creadoEn,
      Value<int>? rowid}) {
    return ReservasTableCompanion(
      id: id ?? this.id,
      clienteId: clienteId ?? this.clienteId,
      clienteNombre: clienteNombre ?? this.clienteNombre,
      itemsJson: itemsJson ?? this.itemsJson,
      fechaInicio: fechaInicio ?? this.fechaInicio,
      fechaFin: fechaFin ?? this.fechaFin,
      estado: estado ?? this.estado,
      totalCalculado: totalCalculado ?? this.totalCalculado,
      comboId: comboId ?? this.comboId,
      notaEvento: notaEvento ?? this.notaEvento,
      lugarEntrega: lugarEntrega ?? this.lugarEntrega,
      creadoEn: creadoEn ?? this.creadoEn,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (clienteId.present) {
      map['cliente_id'] = Variable<String>(clienteId.value);
    }
    if (clienteNombre.present) {
      map['cliente_nombre'] = Variable<String>(clienteNombre.value);
    }
    if (itemsJson.present) {
      map['items_json'] = Variable<String>(itemsJson.value);
    }
    if (fechaInicio.present) {
      map['fecha_inicio'] = Variable<String>(fechaInicio.value);
    }
    if (fechaFin.present) {
      map['fecha_fin'] = Variable<String>(fechaFin.value);
    }
    if (estado.present) {
      map['estado'] = Variable<String>(estado.value);
    }
    if (totalCalculado.present) {
      map['total_calculado'] = Variable<double>(totalCalculado.value);
    }
    if (comboId.present) {
      map['combo_id'] = Variable<String>(comboId.value);
    }
    if (notaEvento.present) {
      map['nota_evento'] = Variable<String>(notaEvento.value);
    }
    if (lugarEntrega.present) {
      map['lugar_entrega'] = Variable<String>(lugarEntrega.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<String>(creadoEn.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReservasTableCompanion(')
          ..write('id: $id, ')
          ..write('clienteId: $clienteId, ')
          ..write('clienteNombre: $clienteNombre, ')
          ..write('itemsJson: $itemsJson, ')
          ..write('fechaInicio: $fechaInicio, ')
          ..write('fechaFin: $fechaFin, ')
          ..write('estado: $estado, ')
          ..write('totalCalculado: $totalCalculado, ')
          ..write('comboId: $comboId, ')
          ..write('notaEvento: $notaEvento, ')
          ..write('lugarEntrega: $lugarEntrega, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ClientesTableTable extends ClientesTable
    with TableInfo<$ClientesTableTable, ClientesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClientesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
      'nombre', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _telefonoMeta =
      const VerificationMeta('telefono');
  @override
  late final GeneratedColumn<String> telefono = GeneratedColumn<String>(
      'telefono', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
      'email', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _dniMeta = const VerificationMeta('dni');
  @override
  late final GeneratedColumn<String> dni = GeneratedColumn<String>(
      'dni', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _creadoEnMeta =
      const VerificationMeta('creadoEn');
  @override
  late final GeneratedColumn<String> creadoEn = GeneratedColumn<String>(
      'creado_en', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, nombre, telefono, email, dni, creadoEn];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'clientes_table';
  @override
  VerificationContext validateIntegrity(Insertable<ClientesTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('nombre')) {
      context.handle(_nombreMeta,
          nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta));
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('telefono')) {
      context.handle(_telefonoMeta,
          telefono.isAcceptableOrUnknown(data['telefono']!, _telefonoMeta));
    } else if (isInserting) {
      context.missing(_telefonoMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
          _emailMeta, email.isAcceptableOrUnknown(data['email']!, _emailMeta));
    }
    if (data.containsKey('dni')) {
      context.handle(
          _dniMeta, dni.isAcceptableOrUnknown(data['dni']!, _dniMeta));
    }
    if (data.containsKey('creado_en')) {
      context.handle(_creadoEnMeta,
          creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta));
    } else if (isInserting) {
      context.missing(_creadoEnMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ClientesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ClientesTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      nombre: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}nombre'])!,
      telefono: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}telefono'])!,
      email: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}email']),
      dni: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}dni']),
      creadoEn: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}creado_en'])!,
    );
  }

  @override
  $ClientesTableTable createAlias(String alias) {
    return $ClientesTableTable(attachedDatabase, alias);
  }
}

class ClientesTableData extends DataClass
    implements Insertable<ClientesTableData> {
  final String id;
  final String nombre;
  final String telefono;
  final String? email;
  final String? dni;
  final String creadoEn;
  const ClientesTableData(
      {required this.id,
      required this.nombre,
      required this.telefono,
      this.email,
      this.dni,
      required this.creadoEn});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['nombre'] = Variable<String>(nombre);
    map['telefono'] = Variable<String>(telefono);
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || dni != null) {
      map['dni'] = Variable<String>(dni);
    }
    map['creado_en'] = Variable<String>(creadoEn);
    return map;
  }

  ClientesTableCompanion toCompanion(bool nullToAbsent) {
    return ClientesTableCompanion(
      id: Value(id),
      nombre: Value(nombre),
      telefono: Value(telefono),
      email:
          email == null && nullToAbsent ? const Value.absent() : Value(email),
      dni: dni == null && nullToAbsent ? const Value.absent() : Value(dni),
      creadoEn: Value(creadoEn),
    );
  }

  factory ClientesTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ClientesTableData(
      id: serializer.fromJson<String>(json['id']),
      nombre: serializer.fromJson<String>(json['nombre']),
      telefono: serializer.fromJson<String>(json['telefono']),
      email: serializer.fromJson<String?>(json['email']),
      dni: serializer.fromJson<String?>(json['dni']),
      creadoEn: serializer.fromJson<String>(json['creadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nombre': serializer.toJson<String>(nombre),
      'telefono': serializer.toJson<String>(telefono),
      'email': serializer.toJson<String?>(email),
      'dni': serializer.toJson<String?>(dni),
      'creadoEn': serializer.toJson<String>(creadoEn),
    };
  }

  ClientesTableData copyWith(
          {String? id,
          String? nombre,
          String? telefono,
          Value<String?> email = const Value.absent(),
          Value<String?> dni = const Value.absent(),
          String? creadoEn}) =>
      ClientesTableData(
        id: id ?? this.id,
        nombre: nombre ?? this.nombre,
        telefono: telefono ?? this.telefono,
        email: email.present ? email.value : this.email,
        dni: dni.present ? dni.value : this.dni,
        creadoEn: creadoEn ?? this.creadoEn,
      );
  ClientesTableData copyWithCompanion(ClientesTableCompanion data) {
    return ClientesTableData(
      id: data.id.present ? data.id.value : this.id,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      telefono: data.telefono.present ? data.telefono.value : this.telefono,
      email: data.email.present ? data.email.value : this.email,
      dni: data.dni.present ? data.dni.value : this.dni,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ClientesTableData(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('telefono: $telefono, ')
          ..write('email: $email, ')
          ..write('dni: $dni, ')
          ..write('creadoEn: $creadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nombre, telefono, email, dni, creadoEn);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClientesTableData &&
          other.id == this.id &&
          other.nombre == this.nombre &&
          other.telefono == this.telefono &&
          other.email == this.email &&
          other.dni == this.dni &&
          other.creadoEn == this.creadoEn);
}

class ClientesTableCompanion extends UpdateCompanion<ClientesTableData> {
  final Value<String> id;
  final Value<String> nombre;
  final Value<String> telefono;
  final Value<String?> email;
  final Value<String?> dni;
  final Value<String> creadoEn;
  final Value<int> rowid;
  const ClientesTableCompanion({
    this.id = const Value.absent(),
    this.nombre = const Value.absent(),
    this.telefono = const Value.absent(),
    this.email = const Value.absent(),
    this.dni = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ClientesTableCompanion.insert({
    required String id,
    required String nombre,
    required String telefono,
    this.email = const Value.absent(),
    this.dni = const Value.absent(),
    required String creadoEn,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        nombre = Value(nombre),
        telefono = Value(telefono),
        creadoEn = Value(creadoEn);
  static Insertable<ClientesTableData> custom({
    Expression<String>? id,
    Expression<String>? nombre,
    Expression<String>? telefono,
    Expression<String>? email,
    Expression<String>? dni,
    Expression<String>? creadoEn,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nombre != null) 'nombre': nombre,
      if (telefono != null) 'telefono': telefono,
      if (email != null) 'email': email,
      if (dni != null) 'dni': dni,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ClientesTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? nombre,
      Value<String>? telefono,
      Value<String?>? email,
      Value<String?>? dni,
      Value<String>? creadoEn,
      Value<int>? rowid}) {
    return ClientesTableCompanion(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      telefono: telefono ?? this.telefono,
      email: email ?? this.email,
      dni: dni ?? this.dni,
      creadoEn: creadoEn ?? this.creadoEn,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (telefono.present) {
      map['telefono'] = Variable<String>(telefono.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (dni.present) {
      map['dni'] = Variable<String>(dni.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<String>(creadoEn.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClientesTableCompanion(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('telefono: $telefono, ')
          ..write('email: $email, ')
          ..write('dni: $dni, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncQueueTableTable extends SyncQueueTable
    with TableInfo<$SyncQueueTableTable, SyncQueueTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncQueueTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _entityTypeMeta =
      const VerificationMeta('entityType');
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
      'entity_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _entityIdMeta =
      const VerificationMeta('entityId');
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
      'entity_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _operationMeta =
      const VerificationMeta('operation');
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
      'operation', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _payloadMeta =
      const VerificationMeta('payload');
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
      'payload', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _creadoEnMeta =
      const VerificationMeta('creadoEn');
  @override
  late final GeneratedColumn<String> creadoEn = GeneratedColumn<String>(
      'creado_en', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _syncedMeta = const VerificationMeta('synced');
  @override
  late final GeneratedColumn<bool> synced = GeneratedColumn<bool>(
      'synced', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("synced" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns =>
      [id, entityType, entityId, operation, payload, creadoEn, synced];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_queue_table';
  @override
  VerificationContext validateIntegrity(Insertable<SyncQueueTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('entity_type')) {
      context.handle(
          _entityTypeMeta,
          entityType.isAcceptableOrUnknown(
              data['entity_type']!, _entityTypeMeta));
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(_entityIdMeta,
          entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta));
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('operation')) {
      context.handle(_operationMeta,
          operation.isAcceptableOrUnknown(data['operation']!, _operationMeta));
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(_payloadMeta,
          payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta));
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(_creadoEnMeta,
          creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta));
    } else if (isInserting) {
      context.missing(_creadoEnMeta);
    }
    if (data.containsKey('synced')) {
      context.handle(_syncedMeta,
          synced.isAcceptableOrUnknown(data['synced']!, _syncedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncQueueTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncQueueTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      entityType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}entity_type'])!,
      entityId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}entity_id'])!,
      operation: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}operation'])!,
      payload: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payload'])!,
      creadoEn: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}creado_en'])!,
      synced: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}synced'])!,
    );
  }

  @override
  $SyncQueueTableTable createAlias(String alias) {
    return $SyncQueueTableTable(attachedDatabase, alias);
  }
}

class SyncQueueTableData extends DataClass
    implements Insertable<SyncQueueTableData> {
  final int id;
  final String entityType;
  final String entityId;
  final String operation;
  final String payload;
  final String creadoEn;
  final bool synced;
  const SyncQueueTableData(
      {required this.id,
      required this.entityType,
      required this.entityId,
      required this.operation,
      required this.payload,
      required this.creadoEn,
      required this.synced});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['entity_type'] = Variable<String>(entityType);
    map['entity_id'] = Variable<String>(entityId);
    map['operation'] = Variable<String>(operation);
    map['payload'] = Variable<String>(payload);
    map['creado_en'] = Variable<String>(creadoEn);
    map['synced'] = Variable<bool>(synced);
    return map;
  }

  SyncQueueTableCompanion toCompanion(bool nullToAbsent) {
    return SyncQueueTableCompanion(
      id: Value(id),
      entityType: Value(entityType),
      entityId: Value(entityId),
      operation: Value(operation),
      payload: Value(payload),
      creadoEn: Value(creadoEn),
      synced: Value(synced),
    );
  }

  factory SyncQueueTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncQueueTableData(
      id: serializer.fromJson<int>(json['id']),
      entityType: serializer.fromJson<String>(json['entityType']),
      entityId: serializer.fromJson<String>(json['entityId']),
      operation: serializer.fromJson<String>(json['operation']),
      payload: serializer.fromJson<String>(json['payload']),
      creadoEn: serializer.fromJson<String>(json['creadoEn']),
      synced: serializer.fromJson<bool>(json['synced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'entityType': serializer.toJson<String>(entityType),
      'entityId': serializer.toJson<String>(entityId),
      'operation': serializer.toJson<String>(operation),
      'payload': serializer.toJson<String>(payload),
      'creadoEn': serializer.toJson<String>(creadoEn),
      'synced': serializer.toJson<bool>(synced),
    };
  }

  SyncQueueTableData copyWith(
          {int? id,
          String? entityType,
          String? entityId,
          String? operation,
          String? payload,
          String? creadoEn,
          bool? synced}) =>
      SyncQueueTableData(
        id: id ?? this.id,
        entityType: entityType ?? this.entityType,
        entityId: entityId ?? this.entityId,
        operation: operation ?? this.operation,
        payload: payload ?? this.payload,
        creadoEn: creadoEn ?? this.creadoEn,
        synced: synced ?? this.synced,
      );
  SyncQueueTableData copyWithCompanion(SyncQueueTableCompanion data) {
    return SyncQueueTableData(
      id: data.id.present ? data.id.value : this.id,
      entityType:
          data.entityType.present ? data.entityType.value : this.entityType,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      operation: data.operation.present ? data.operation.value : this.operation,
      payload: data.payload.present ? data.payload.value : this.payload,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      synced: data.synced.present ? data.synced.value : this.synced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueTableData(')
          ..write('id: $id, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('operation: $operation, ')
          ..write('payload: $payload, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('synced: $synced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, entityType, entityId, operation, payload, creadoEn, synced);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncQueueTableData &&
          other.id == this.id &&
          other.entityType == this.entityType &&
          other.entityId == this.entityId &&
          other.operation == this.operation &&
          other.payload == this.payload &&
          other.creadoEn == this.creadoEn &&
          other.synced == this.synced);
}

class SyncQueueTableCompanion extends UpdateCompanion<SyncQueueTableData> {
  final Value<int> id;
  final Value<String> entityType;
  final Value<String> entityId;
  final Value<String> operation;
  final Value<String> payload;
  final Value<String> creadoEn;
  final Value<bool> synced;
  const SyncQueueTableCompanion({
    this.id = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityId = const Value.absent(),
    this.operation = const Value.absent(),
    this.payload = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.synced = const Value.absent(),
  });
  SyncQueueTableCompanion.insert({
    this.id = const Value.absent(),
    required String entityType,
    required String entityId,
    required String operation,
    required String payload,
    required String creadoEn,
    this.synced = const Value.absent(),
  })  : entityType = Value(entityType),
        entityId = Value(entityId),
        operation = Value(operation),
        payload = Value(payload),
        creadoEn = Value(creadoEn);
  static Insertable<SyncQueueTableData> custom({
    Expression<int>? id,
    Expression<String>? entityType,
    Expression<String>? entityId,
    Expression<String>? operation,
    Expression<String>? payload,
    Expression<String>? creadoEn,
    Expression<bool>? synced,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entityType != null) 'entity_type': entityType,
      if (entityId != null) 'entity_id': entityId,
      if (operation != null) 'operation': operation,
      if (payload != null) 'payload': payload,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (synced != null) 'synced': synced,
    });
  }

  SyncQueueTableCompanion copyWith(
      {Value<int>? id,
      Value<String>? entityType,
      Value<String>? entityId,
      Value<String>? operation,
      Value<String>? payload,
      Value<String>? creadoEn,
      Value<bool>? synced}) {
    return SyncQueueTableCompanion(
      id: id ?? this.id,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      operation: operation ?? this.operation,
      payload: payload ?? this.payload,
      creadoEn: creadoEn ?? this.creadoEn,
      synced: synced ?? this.synced,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<String>(creadoEn.value);
    }
    if (synced.present) {
      map['synced'] = Variable<bool>(synced.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueTableCompanion(')
          ..write('id: $id, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('operation: $operation, ')
          ..write('payload: $payload, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('synced: $synced')
          ..write(')'))
        .toString();
  }
}

class $LocationHistoryTableTable extends LocationHistoryTable
    with TableInfo<$LocationHistoryTableTable, LocationHistoryTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocationHistoryTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _reservaIdMeta =
      const VerificationMeta('reservaId');
  @override
  late final GeneratedColumn<String> reservaId = GeneratedColumn<String>(
      'reserva_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _latitudMeta =
      const VerificationMeta('latitud');
  @override
  late final GeneratedColumn<double> latitud = GeneratedColumn<double>(
      'latitud', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _longitudMeta =
      const VerificationMeta('longitud');
  @override
  late final GeneratedColumn<double> longitud = GeneratedColumn<double>(
      'longitud', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _timestampMeta =
      const VerificationMeta('timestamp');
  @override
  late final GeneratedColumn<String> timestamp = GeneratedColumn<String>(
      'timestamp', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _tipoMeta = const VerificationMeta('tipo');
  @override
  late final GeneratedColumn<String> tipo = GeneratedColumn<String>(
      'tipo', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, reservaId, latitud, longitud, timestamp, tipo];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'location_history_table';
  @override
  VerificationContext validateIntegrity(
      Insertable<LocationHistoryTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('reserva_id')) {
      context.handle(_reservaIdMeta,
          reservaId.isAcceptableOrUnknown(data['reserva_id']!, _reservaIdMeta));
    } else if (isInserting) {
      context.missing(_reservaIdMeta);
    }
    if (data.containsKey('latitud')) {
      context.handle(_latitudMeta,
          latitud.isAcceptableOrUnknown(data['latitud']!, _latitudMeta));
    } else if (isInserting) {
      context.missing(_latitudMeta);
    }
    if (data.containsKey('longitud')) {
      context.handle(_longitudMeta,
          longitud.isAcceptableOrUnknown(data['longitud']!, _longitudMeta));
    } else if (isInserting) {
      context.missing(_longitudMeta);
    }
    if (data.containsKey('timestamp')) {
      context.handle(_timestampMeta,
          timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta));
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    if (data.containsKey('tipo')) {
      context.handle(
          _tipoMeta, tipo.isAcceptableOrUnknown(data['tipo']!, _tipoMeta));
    } else if (isInserting) {
      context.missing(_tipoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocationHistoryTableData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocationHistoryTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      reservaId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}reserva_id'])!,
      latitud: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}latitud'])!,
      longitud: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}longitud'])!,
      timestamp: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}timestamp'])!,
      tipo: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tipo'])!,
    );
  }

  @override
  $LocationHistoryTableTable createAlias(String alias) {
    return $LocationHistoryTableTable(attachedDatabase, alias);
  }
}

class LocationHistoryTableData extends DataClass
    implements Insertable<LocationHistoryTableData> {
  final int id;
  final String reservaId;
  final double latitud;
  final double longitud;
  final String timestamp;
  final String tipo;
  const LocationHistoryTableData(
      {required this.id,
      required this.reservaId,
      required this.latitud,
      required this.longitud,
      required this.timestamp,
      required this.tipo});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['reserva_id'] = Variable<String>(reservaId);
    map['latitud'] = Variable<double>(latitud);
    map['longitud'] = Variable<double>(longitud);
    map['timestamp'] = Variable<String>(timestamp);
    map['tipo'] = Variable<String>(tipo);
    return map;
  }

  LocationHistoryTableCompanion toCompanion(bool nullToAbsent) {
    return LocationHistoryTableCompanion(
      id: Value(id),
      reservaId: Value(reservaId),
      latitud: Value(latitud),
      longitud: Value(longitud),
      timestamp: Value(timestamp),
      tipo: Value(tipo),
    );
  }

  factory LocationHistoryTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocationHistoryTableData(
      id: serializer.fromJson<int>(json['id']),
      reservaId: serializer.fromJson<String>(json['reservaId']),
      latitud: serializer.fromJson<double>(json['latitud']),
      longitud: serializer.fromJson<double>(json['longitud']),
      timestamp: serializer.fromJson<String>(json['timestamp']),
      tipo: serializer.fromJson<String>(json['tipo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'reservaId': serializer.toJson<String>(reservaId),
      'latitud': serializer.toJson<double>(latitud),
      'longitud': serializer.toJson<double>(longitud),
      'timestamp': serializer.toJson<String>(timestamp),
      'tipo': serializer.toJson<String>(tipo),
    };
  }

  LocationHistoryTableData copyWith(
          {int? id,
          String? reservaId,
          double? latitud,
          double? longitud,
          String? timestamp,
          String? tipo}) =>
      LocationHistoryTableData(
        id: id ?? this.id,
        reservaId: reservaId ?? this.reservaId,
        latitud: latitud ?? this.latitud,
        longitud: longitud ?? this.longitud,
        timestamp: timestamp ?? this.timestamp,
        tipo: tipo ?? this.tipo,
      );
  LocationHistoryTableData copyWithCompanion(
      LocationHistoryTableCompanion data) {
    return LocationHistoryTableData(
      id: data.id.present ? data.id.value : this.id,
      reservaId: data.reservaId.present ? data.reservaId.value : this.reservaId,
      latitud: data.latitud.present ? data.latitud.value : this.latitud,
      longitud: data.longitud.present ? data.longitud.value : this.longitud,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocationHistoryTableData(')
          ..write('id: $id, ')
          ..write('reservaId: $reservaId, ')
          ..write('latitud: $latitud, ')
          ..write('longitud: $longitud, ')
          ..write('timestamp: $timestamp, ')
          ..write('tipo: $tipo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, reservaId, latitud, longitud, timestamp, tipo);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocationHistoryTableData &&
          other.id == this.id &&
          other.reservaId == this.reservaId &&
          other.latitud == this.latitud &&
          other.longitud == this.longitud &&
          other.timestamp == this.timestamp &&
          other.tipo == this.tipo);
}

class LocationHistoryTableCompanion
    extends UpdateCompanion<LocationHistoryTableData> {
  final Value<int> id;
  final Value<String> reservaId;
  final Value<double> latitud;
  final Value<double> longitud;
  final Value<String> timestamp;
  final Value<String> tipo;
  const LocationHistoryTableCompanion({
    this.id = const Value.absent(),
    this.reservaId = const Value.absent(),
    this.latitud = const Value.absent(),
    this.longitud = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.tipo = const Value.absent(),
  });
  LocationHistoryTableCompanion.insert({
    this.id = const Value.absent(),
    required String reservaId,
    required double latitud,
    required double longitud,
    required String timestamp,
    required String tipo,
  })  : reservaId = Value(reservaId),
        latitud = Value(latitud),
        longitud = Value(longitud),
        timestamp = Value(timestamp),
        tipo = Value(tipo);
  static Insertable<LocationHistoryTableData> custom({
    Expression<int>? id,
    Expression<String>? reservaId,
    Expression<double>? latitud,
    Expression<double>? longitud,
    Expression<String>? timestamp,
    Expression<String>? tipo,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (reservaId != null) 'reserva_id': reservaId,
      if (latitud != null) 'latitud': latitud,
      if (longitud != null) 'longitud': longitud,
      if (timestamp != null) 'timestamp': timestamp,
      if (tipo != null) 'tipo': tipo,
    });
  }

  LocationHistoryTableCompanion copyWith(
      {Value<int>? id,
      Value<String>? reservaId,
      Value<double>? latitud,
      Value<double>? longitud,
      Value<String>? timestamp,
      Value<String>? tipo}) {
    return LocationHistoryTableCompanion(
      id: id ?? this.id,
      reservaId: reservaId ?? this.reservaId,
      latitud: latitud ?? this.latitud,
      longitud: longitud ?? this.longitud,
      timestamp: timestamp ?? this.timestamp,
      tipo: tipo ?? this.tipo,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (reservaId.present) {
      map['reserva_id'] = Variable<String>(reservaId.value);
    }
    if (latitud.present) {
      map['latitud'] = Variable<double>(latitud.value);
    }
    if (longitud.present) {
      map['longitud'] = Variable<double>(longitud.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<String>(timestamp.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(tipo.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocationHistoryTableCompanion(')
          ..write('id: $id, ')
          ..write('reservaId: $reservaId, ')
          ..write('latitud: $latitud, ')
          ..write('longitud: $longitud, ')
          ..write('timestamp: $timestamp, ')
          ..write('tipo: $tipo')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $EquiposTableTable equiposTable = $EquiposTableTable(this);
  late final $ReservasTableTable reservasTable = $ReservasTableTable(this);
  late final $ClientesTableTable clientesTable = $ClientesTableTable(this);
  late final $SyncQueueTableTable syncQueueTable = $SyncQueueTableTable(this);
  late final $LocationHistoryTableTable locationHistoryTable =
      $LocationHistoryTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        equiposTable,
        reservasTable,
        clientesTable,
        syncQueueTable,
        locationHistoryTable
      ];
}

typedef $$EquiposTableTableCreateCompanionBuilder = EquiposTableCompanion
    Function({
  required String id,
  required String nombre,
  required String descripcion,
  required String categoria,
  required String estado,
  required int cantidadTotal,
  required int cantidadDisponible,
  required double precioPorDia,
  Value<String?> fotoUrl,
  Value<String?> marca,
  Value<String?> modelo,
  Value<double?> potenciaWatts,
  Value<String?> fechaLibreDesde,
  required String creadoEn,
  required String actualizadoEn,
  Value<int> rowid,
});
typedef $$EquiposTableTableUpdateCompanionBuilder = EquiposTableCompanion
    Function({
  Value<String> id,
  Value<String> nombre,
  Value<String> descripcion,
  Value<String> categoria,
  Value<String> estado,
  Value<int> cantidadTotal,
  Value<int> cantidadDisponible,
  Value<double> precioPorDia,
  Value<String?> fotoUrl,
  Value<String?> marca,
  Value<String?> modelo,
  Value<double?> potenciaWatts,
  Value<String?> fechaLibreDesde,
  Value<String> creadoEn,
  Value<String> actualizadoEn,
  Value<int> rowid,
});

class $$EquiposTableTableFilterComposer
    extends Composer<_$AppDatabase, $EquiposTableTable> {
  $$EquiposTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nombre => $composableBuilder(
      column: $table.nombre, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get descripcion => $composableBuilder(
      column: $table.descripcion, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get categoria => $composableBuilder(
      column: $table.categoria, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get estado => $composableBuilder(
      column: $table.estado, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get cantidadTotal => $composableBuilder(
      column: $table.cantidadTotal, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get cantidadDisponible => $composableBuilder(
      column: $table.cantidadDisponible,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get precioPorDia => $composableBuilder(
      column: $table.precioPorDia, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fotoUrl => $composableBuilder(
      column: $table.fotoUrl, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get marca => $composableBuilder(
      column: $table.marca, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get modelo => $composableBuilder(
      column: $table.modelo, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get potenciaWatts => $composableBuilder(
      column: $table.potenciaWatts, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fechaLibreDesde => $composableBuilder(
      column: $table.fechaLibreDesde,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get creadoEn => $composableBuilder(
      column: $table.creadoEn, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get actualizadoEn => $composableBuilder(
      column: $table.actualizadoEn, builder: (column) => ColumnFilters(column));
}

class $$EquiposTableTableOrderingComposer
    extends Composer<_$AppDatabase, $EquiposTableTable> {
  $$EquiposTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nombre => $composableBuilder(
      column: $table.nombre, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get descripcion => $composableBuilder(
      column: $table.descripcion, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get categoria => $composableBuilder(
      column: $table.categoria, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get estado => $composableBuilder(
      column: $table.estado, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get cantidadTotal => $composableBuilder(
      column: $table.cantidadTotal,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get cantidadDisponible => $composableBuilder(
      column: $table.cantidadDisponible,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get precioPorDia => $composableBuilder(
      column: $table.precioPorDia,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fotoUrl => $composableBuilder(
      column: $table.fotoUrl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get marca => $composableBuilder(
      column: $table.marca, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get modelo => $composableBuilder(
      column: $table.modelo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get potenciaWatts => $composableBuilder(
      column: $table.potenciaWatts,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fechaLibreDesde => $composableBuilder(
      column: $table.fechaLibreDesde,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get creadoEn => $composableBuilder(
      column: $table.creadoEn, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get actualizadoEn => $composableBuilder(
      column: $table.actualizadoEn,
      builder: (column) => ColumnOrderings(column));
}

class $$EquiposTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $EquiposTableTable> {
  $$EquiposTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<String> get descripcion => $composableBuilder(
      column: $table.descripcion, builder: (column) => column);

  GeneratedColumn<String> get categoria =>
      $composableBuilder(column: $table.categoria, builder: (column) => column);

  GeneratedColumn<String> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  GeneratedColumn<int> get cantidadTotal => $composableBuilder(
      column: $table.cantidadTotal, builder: (column) => column);

  GeneratedColumn<int> get cantidadDisponible => $composableBuilder(
      column: $table.cantidadDisponible, builder: (column) => column);

  GeneratedColumn<double> get precioPorDia => $composableBuilder(
      column: $table.precioPorDia, builder: (column) => column);

  GeneratedColumn<String> get fotoUrl =>
      $composableBuilder(column: $table.fotoUrl, builder: (column) => column);

  GeneratedColumn<String> get marca =>
      $composableBuilder(column: $table.marca, builder: (column) => column);

  GeneratedColumn<String> get modelo =>
      $composableBuilder(column: $table.modelo, builder: (column) => column);

  GeneratedColumn<double> get potenciaWatts => $composableBuilder(
      column: $table.potenciaWatts, builder: (column) => column);

  GeneratedColumn<String> get fechaLibreDesde => $composableBuilder(
      column: $table.fechaLibreDesde, builder: (column) => column);

  GeneratedColumn<String> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<String> get actualizadoEn => $composableBuilder(
      column: $table.actualizadoEn, builder: (column) => column);
}

class $$EquiposTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $EquiposTableTable,
    EquiposTableData,
    $$EquiposTableTableFilterComposer,
    $$EquiposTableTableOrderingComposer,
    $$EquiposTableTableAnnotationComposer,
    $$EquiposTableTableCreateCompanionBuilder,
    $$EquiposTableTableUpdateCompanionBuilder,
    (
      EquiposTableData,
      BaseReferences<_$AppDatabase, $EquiposTableTable, EquiposTableData>
    ),
    EquiposTableData,
    PrefetchHooks Function()> {
  $$EquiposTableTableTableManager(_$AppDatabase db, $EquiposTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EquiposTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EquiposTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EquiposTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> nombre = const Value.absent(),
            Value<String> descripcion = const Value.absent(),
            Value<String> categoria = const Value.absent(),
            Value<String> estado = const Value.absent(),
            Value<int> cantidadTotal = const Value.absent(),
            Value<int> cantidadDisponible = const Value.absent(),
            Value<double> precioPorDia = const Value.absent(),
            Value<String?> fotoUrl = const Value.absent(),
            Value<String?> marca = const Value.absent(),
            Value<String?> modelo = const Value.absent(),
            Value<double?> potenciaWatts = const Value.absent(),
            Value<String?> fechaLibreDesde = const Value.absent(),
            Value<String> creadoEn = const Value.absent(),
            Value<String> actualizadoEn = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              EquiposTableCompanion(
            id: id,
            nombre: nombre,
            descripcion: descripcion,
            categoria: categoria,
            estado: estado,
            cantidadTotal: cantidadTotal,
            cantidadDisponible: cantidadDisponible,
            precioPorDia: precioPorDia,
            fotoUrl: fotoUrl,
            marca: marca,
            modelo: modelo,
            potenciaWatts: potenciaWatts,
            fechaLibreDesde: fechaLibreDesde,
            creadoEn: creadoEn,
            actualizadoEn: actualizadoEn,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String nombre,
            required String descripcion,
            required String categoria,
            required String estado,
            required int cantidadTotal,
            required int cantidadDisponible,
            required double precioPorDia,
            Value<String?> fotoUrl = const Value.absent(),
            Value<String?> marca = const Value.absent(),
            Value<String?> modelo = const Value.absent(),
            Value<double?> potenciaWatts = const Value.absent(),
            Value<String?> fechaLibreDesde = const Value.absent(),
            required String creadoEn,
            required String actualizadoEn,
            Value<int> rowid = const Value.absent(),
          }) =>
              EquiposTableCompanion.insert(
            id: id,
            nombre: nombre,
            descripcion: descripcion,
            categoria: categoria,
            estado: estado,
            cantidadTotal: cantidadTotal,
            cantidadDisponible: cantidadDisponible,
            precioPorDia: precioPorDia,
            fotoUrl: fotoUrl,
            marca: marca,
            modelo: modelo,
            potenciaWatts: potenciaWatts,
            fechaLibreDesde: fechaLibreDesde,
            creadoEn: creadoEn,
            actualizadoEn: actualizadoEn,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$EquiposTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $EquiposTableTable,
    EquiposTableData,
    $$EquiposTableTableFilterComposer,
    $$EquiposTableTableOrderingComposer,
    $$EquiposTableTableAnnotationComposer,
    $$EquiposTableTableCreateCompanionBuilder,
    $$EquiposTableTableUpdateCompanionBuilder,
    (
      EquiposTableData,
      BaseReferences<_$AppDatabase, $EquiposTableTable, EquiposTableData>
    ),
    EquiposTableData,
    PrefetchHooks Function()>;
typedef $$ReservasTableTableCreateCompanionBuilder = ReservasTableCompanion
    Function({
  required String id,
  required String clienteId,
  required String clienteNombre,
  required String itemsJson,
  required String fechaInicio,
  required String fechaFin,
  required String estado,
  required double totalCalculado,
  Value<String?> comboId,
  Value<String?> notaEvento,
  Value<String?> lugarEntrega,
  required String creadoEn,
  Value<int> rowid,
});
typedef $$ReservasTableTableUpdateCompanionBuilder = ReservasTableCompanion
    Function({
  Value<String> id,
  Value<String> clienteId,
  Value<String> clienteNombre,
  Value<String> itemsJson,
  Value<String> fechaInicio,
  Value<String> fechaFin,
  Value<String> estado,
  Value<double> totalCalculado,
  Value<String?> comboId,
  Value<String?> notaEvento,
  Value<String?> lugarEntrega,
  Value<String> creadoEn,
  Value<int> rowid,
});

class $$ReservasTableTableFilterComposer
    extends Composer<_$AppDatabase, $ReservasTableTable> {
  $$ReservasTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get clienteId => $composableBuilder(
      column: $table.clienteId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get clienteNombre => $composableBuilder(
      column: $table.clienteNombre, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get itemsJson => $composableBuilder(
      column: $table.itemsJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fechaInicio => $composableBuilder(
      column: $table.fechaInicio, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fechaFin => $composableBuilder(
      column: $table.fechaFin, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get estado => $composableBuilder(
      column: $table.estado, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get totalCalculado => $composableBuilder(
      column: $table.totalCalculado,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get comboId => $composableBuilder(
      column: $table.comboId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notaEvento => $composableBuilder(
      column: $table.notaEvento, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lugarEntrega => $composableBuilder(
      column: $table.lugarEntrega, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get creadoEn => $composableBuilder(
      column: $table.creadoEn, builder: (column) => ColumnFilters(column));
}

class $$ReservasTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ReservasTableTable> {
  $$ReservasTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get clienteId => $composableBuilder(
      column: $table.clienteId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get clienteNombre => $composableBuilder(
      column: $table.clienteNombre,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get itemsJson => $composableBuilder(
      column: $table.itemsJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fechaInicio => $composableBuilder(
      column: $table.fechaInicio, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fechaFin => $composableBuilder(
      column: $table.fechaFin, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get estado => $composableBuilder(
      column: $table.estado, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get totalCalculado => $composableBuilder(
      column: $table.totalCalculado,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get comboId => $composableBuilder(
      column: $table.comboId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notaEvento => $composableBuilder(
      column: $table.notaEvento, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lugarEntrega => $composableBuilder(
      column: $table.lugarEntrega,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get creadoEn => $composableBuilder(
      column: $table.creadoEn, builder: (column) => ColumnOrderings(column));
}

class $$ReservasTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReservasTableTable> {
  $$ReservasTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get clienteId =>
      $composableBuilder(column: $table.clienteId, builder: (column) => column);

  GeneratedColumn<String> get clienteNombre => $composableBuilder(
      column: $table.clienteNombre, builder: (column) => column);

  GeneratedColumn<String> get itemsJson =>
      $composableBuilder(column: $table.itemsJson, builder: (column) => column);

  GeneratedColumn<String> get fechaInicio => $composableBuilder(
      column: $table.fechaInicio, builder: (column) => column);

  GeneratedColumn<String> get fechaFin =>
      $composableBuilder(column: $table.fechaFin, builder: (column) => column);

  GeneratedColumn<String> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  GeneratedColumn<double> get totalCalculado => $composableBuilder(
      column: $table.totalCalculado, builder: (column) => column);

  GeneratedColumn<String> get comboId =>
      $composableBuilder(column: $table.comboId, builder: (column) => column);

  GeneratedColumn<String> get notaEvento => $composableBuilder(
      column: $table.notaEvento, builder: (column) => column);

  GeneratedColumn<String> get lugarEntrega => $composableBuilder(
      column: $table.lugarEntrega, builder: (column) => column);

  GeneratedColumn<String> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);
}

class $$ReservasTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ReservasTableTable,
    ReservasTableData,
    $$ReservasTableTableFilterComposer,
    $$ReservasTableTableOrderingComposer,
    $$ReservasTableTableAnnotationComposer,
    $$ReservasTableTableCreateCompanionBuilder,
    $$ReservasTableTableUpdateCompanionBuilder,
    (
      ReservasTableData,
      BaseReferences<_$AppDatabase, $ReservasTableTable, ReservasTableData>
    ),
    ReservasTableData,
    PrefetchHooks Function()> {
  $$ReservasTableTableTableManager(_$AppDatabase db, $ReservasTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReservasTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReservasTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReservasTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> clienteId = const Value.absent(),
            Value<String> clienteNombre = const Value.absent(),
            Value<String> itemsJson = const Value.absent(),
            Value<String> fechaInicio = const Value.absent(),
            Value<String> fechaFin = const Value.absent(),
            Value<String> estado = const Value.absent(),
            Value<double> totalCalculado = const Value.absent(),
            Value<String?> comboId = const Value.absent(),
            Value<String?> notaEvento = const Value.absent(),
            Value<String?> lugarEntrega = const Value.absent(),
            Value<String> creadoEn = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ReservasTableCompanion(
            id: id,
            clienteId: clienteId,
            clienteNombre: clienteNombre,
            itemsJson: itemsJson,
            fechaInicio: fechaInicio,
            fechaFin: fechaFin,
            estado: estado,
            totalCalculado: totalCalculado,
            comboId: comboId,
            notaEvento: notaEvento,
            lugarEntrega: lugarEntrega,
            creadoEn: creadoEn,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String clienteId,
            required String clienteNombre,
            required String itemsJson,
            required String fechaInicio,
            required String fechaFin,
            required String estado,
            required double totalCalculado,
            Value<String?> comboId = const Value.absent(),
            Value<String?> notaEvento = const Value.absent(),
            Value<String?> lugarEntrega = const Value.absent(),
            required String creadoEn,
            Value<int> rowid = const Value.absent(),
          }) =>
              ReservasTableCompanion.insert(
            id: id,
            clienteId: clienteId,
            clienteNombre: clienteNombre,
            itemsJson: itemsJson,
            fechaInicio: fechaInicio,
            fechaFin: fechaFin,
            estado: estado,
            totalCalculado: totalCalculado,
            comboId: comboId,
            notaEvento: notaEvento,
            lugarEntrega: lugarEntrega,
            creadoEn: creadoEn,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ReservasTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ReservasTableTable,
    ReservasTableData,
    $$ReservasTableTableFilterComposer,
    $$ReservasTableTableOrderingComposer,
    $$ReservasTableTableAnnotationComposer,
    $$ReservasTableTableCreateCompanionBuilder,
    $$ReservasTableTableUpdateCompanionBuilder,
    (
      ReservasTableData,
      BaseReferences<_$AppDatabase, $ReservasTableTable, ReservasTableData>
    ),
    ReservasTableData,
    PrefetchHooks Function()>;
typedef $$ClientesTableTableCreateCompanionBuilder = ClientesTableCompanion
    Function({
  required String id,
  required String nombre,
  required String telefono,
  Value<String?> email,
  Value<String?> dni,
  required String creadoEn,
  Value<int> rowid,
});
typedef $$ClientesTableTableUpdateCompanionBuilder = ClientesTableCompanion
    Function({
  Value<String> id,
  Value<String> nombre,
  Value<String> telefono,
  Value<String?> email,
  Value<String?> dni,
  Value<String> creadoEn,
  Value<int> rowid,
});

class $$ClientesTableTableFilterComposer
    extends Composer<_$AppDatabase, $ClientesTableTable> {
  $$ClientesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nombre => $composableBuilder(
      column: $table.nombre, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get telefono => $composableBuilder(
      column: $table.telefono, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dni => $composableBuilder(
      column: $table.dni, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get creadoEn => $composableBuilder(
      column: $table.creadoEn, builder: (column) => ColumnFilters(column));
}

class $$ClientesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ClientesTableTable> {
  $$ClientesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nombre => $composableBuilder(
      column: $table.nombre, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get telefono => $composableBuilder(
      column: $table.telefono, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dni => $composableBuilder(
      column: $table.dni, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get creadoEn => $composableBuilder(
      column: $table.creadoEn, builder: (column) => ColumnOrderings(column));
}

class $$ClientesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClientesTableTable> {
  $$ClientesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<String> get telefono =>
      $composableBuilder(column: $table.telefono, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get dni =>
      $composableBuilder(column: $table.dni, builder: (column) => column);

  GeneratedColumn<String> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);
}

class $$ClientesTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ClientesTableTable,
    ClientesTableData,
    $$ClientesTableTableFilterComposer,
    $$ClientesTableTableOrderingComposer,
    $$ClientesTableTableAnnotationComposer,
    $$ClientesTableTableCreateCompanionBuilder,
    $$ClientesTableTableUpdateCompanionBuilder,
    (
      ClientesTableData,
      BaseReferences<_$AppDatabase, $ClientesTableTable, ClientesTableData>
    ),
    ClientesTableData,
    PrefetchHooks Function()> {
  $$ClientesTableTableTableManager(_$AppDatabase db, $ClientesTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClientesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClientesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClientesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> nombre = const Value.absent(),
            Value<String> telefono = const Value.absent(),
            Value<String?> email = const Value.absent(),
            Value<String?> dni = const Value.absent(),
            Value<String> creadoEn = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ClientesTableCompanion(
            id: id,
            nombre: nombre,
            telefono: telefono,
            email: email,
            dni: dni,
            creadoEn: creadoEn,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String nombre,
            required String telefono,
            Value<String?> email = const Value.absent(),
            Value<String?> dni = const Value.absent(),
            required String creadoEn,
            Value<int> rowid = const Value.absent(),
          }) =>
              ClientesTableCompanion.insert(
            id: id,
            nombre: nombre,
            telefono: telefono,
            email: email,
            dni: dni,
            creadoEn: creadoEn,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ClientesTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ClientesTableTable,
    ClientesTableData,
    $$ClientesTableTableFilterComposer,
    $$ClientesTableTableOrderingComposer,
    $$ClientesTableTableAnnotationComposer,
    $$ClientesTableTableCreateCompanionBuilder,
    $$ClientesTableTableUpdateCompanionBuilder,
    (
      ClientesTableData,
      BaseReferences<_$AppDatabase, $ClientesTableTable, ClientesTableData>
    ),
    ClientesTableData,
    PrefetchHooks Function()>;
typedef $$SyncQueueTableTableCreateCompanionBuilder = SyncQueueTableCompanion
    Function({
  Value<int> id,
  required String entityType,
  required String entityId,
  required String operation,
  required String payload,
  required String creadoEn,
  Value<bool> synced,
});
typedef $$SyncQueueTableTableUpdateCompanionBuilder = SyncQueueTableCompanion
    Function({
  Value<int> id,
  Value<String> entityType,
  Value<String> entityId,
  Value<String> operation,
  Value<String> payload,
  Value<String> creadoEn,
  Value<bool> synced,
});

class $$SyncQueueTableTableFilterComposer
    extends Composer<_$AppDatabase, $SyncQueueTableTable> {
  $$SyncQueueTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get entityType => $composableBuilder(
      column: $table.entityType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get entityId => $composableBuilder(
      column: $table.entityId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get operation => $composableBuilder(
      column: $table.operation, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payload => $composableBuilder(
      column: $table.payload, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get creadoEn => $composableBuilder(
      column: $table.creadoEn, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get synced => $composableBuilder(
      column: $table.synced, builder: (column) => ColumnFilters(column));
}

class $$SyncQueueTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncQueueTableTable> {
  $$SyncQueueTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get entityType => $composableBuilder(
      column: $table.entityType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get entityId => $composableBuilder(
      column: $table.entityId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get operation => $composableBuilder(
      column: $table.operation, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payload => $composableBuilder(
      column: $table.payload, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get creadoEn => $composableBuilder(
      column: $table.creadoEn, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get synced => $composableBuilder(
      column: $table.synced, builder: (column) => ColumnOrderings(column));
}

class $$SyncQueueTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncQueueTableTable> {
  $$SyncQueueTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(
      column: $table.entityType, builder: (column) => column);

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<String> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<bool> get synced =>
      $composableBuilder(column: $table.synced, builder: (column) => column);
}

class $$SyncQueueTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SyncQueueTableTable,
    SyncQueueTableData,
    $$SyncQueueTableTableFilterComposer,
    $$SyncQueueTableTableOrderingComposer,
    $$SyncQueueTableTableAnnotationComposer,
    $$SyncQueueTableTableCreateCompanionBuilder,
    $$SyncQueueTableTableUpdateCompanionBuilder,
    (
      SyncQueueTableData,
      BaseReferences<_$AppDatabase, $SyncQueueTableTable, SyncQueueTableData>
    ),
    SyncQueueTableData,
    PrefetchHooks Function()> {
  $$SyncQueueTableTableTableManager(
      _$AppDatabase db, $SyncQueueTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncQueueTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncQueueTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncQueueTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> entityType = const Value.absent(),
            Value<String> entityId = const Value.absent(),
            Value<String> operation = const Value.absent(),
            Value<String> payload = const Value.absent(),
            Value<String> creadoEn = const Value.absent(),
            Value<bool> synced = const Value.absent(),
          }) =>
              SyncQueueTableCompanion(
            id: id,
            entityType: entityType,
            entityId: entityId,
            operation: operation,
            payload: payload,
            creadoEn: creadoEn,
            synced: synced,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String entityType,
            required String entityId,
            required String operation,
            required String payload,
            required String creadoEn,
            Value<bool> synced = const Value.absent(),
          }) =>
              SyncQueueTableCompanion.insert(
            id: id,
            entityType: entityType,
            entityId: entityId,
            operation: operation,
            payload: payload,
            creadoEn: creadoEn,
            synced: synced,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SyncQueueTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SyncQueueTableTable,
    SyncQueueTableData,
    $$SyncQueueTableTableFilterComposer,
    $$SyncQueueTableTableOrderingComposer,
    $$SyncQueueTableTableAnnotationComposer,
    $$SyncQueueTableTableCreateCompanionBuilder,
    $$SyncQueueTableTableUpdateCompanionBuilder,
    (
      SyncQueueTableData,
      BaseReferences<_$AppDatabase, $SyncQueueTableTable, SyncQueueTableData>
    ),
    SyncQueueTableData,
    PrefetchHooks Function()>;
typedef $$LocationHistoryTableTableCreateCompanionBuilder
    = LocationHistoryTableCompanion Function({
  Value<int> id,
  required String reservaId,
  required double latitud,
  required double longitud,
  required String timestamp,
  required String tipo,
});
typedef $$LocationHistoryTableTableUpdateCompanionBuilder
    = LocationHistoryTableCompanion Function({
  Value<int> id,
  Value<String> reservaId,
  Value<double> latitud,
  Value<double> longitud,
  Value<String> timestamp,
  Value<String> tipo,
});

class $$LocationHistoryTableTableFilterComposer
    extends Composer<_$AppDatabase, $LocationHistoryTableTable> {
  $$LocationHistoryTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get reservaId => $composableBuilder(
      column: $table.reservaId, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get latitud => $composableBuilder(
      column: $table.latitud, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get longitud => $composableBuilder(
      column: $table.longitud, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get timestamp => $composableBuilder(
      column: $table.timestamp, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tipo => $composableBuilder(
      column: $table.tipo, builder: (column) => ColumnFilters(column));
}

class $$LocationHistoryTableTableOrderingComposer
    extends Composer<_$AppDatabase, $LocationHistoryTableTable> {
  $$LocationHistoryTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get reservaId => $composableBuilder(
      column: $table.reservaId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get latitud => $composableBuilder(
      column: $table.latitud, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get longitud => $composableBuilder(
      column: $table.longitud, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get timestamp => $composableBuilder(
      column: $table.timestamp, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tipo => $composableBuilder(
      column: $table.tipo, builder: (column) => ColumnOrderings(column));
}

class $$LocationHistoryTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocationHistoryTableTable> {
  $$LocationHistoryTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get reservaId =>
      $composableBuilder(column: $table.reservaId, builder: (column) => column);

  GeneratedColumn<double> get latitud =>
      $composableBuilder(column: $table.latitud, builder: (column) => column);

  GeneratedColumn<double> get longitud =>
      $composableBuilder(column: $table.longitud, builder: (column) => column);

  GeneratedColumn<String> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumn<String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);
}

class $$LocationHistoryTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LocationHistoryTableTable,
    LocationHistoryTableData,
    $$LocationHistoryTableTableFilterComposer,
    $$LocationHistoryTableTableOrderingComposer,
    $$LocationHistoryTableTableAnnotationComposer,
    $$LocationHistoryTableTableCreateCompanionBuilder,
    $$LocationHistoryTableTableUpdateCompanionBuilder,
    (
      LocationHistoryTableData,
      BaseReferences<_$AppDatabase, $LocationHistoryTableTable,
          LocationHistoryTableData>
    ),
    LocationHistoryTableData,
    PrefetchHooks Function()> {
  $$LocationHistoryTableTableTableManager(
      _$AppDatabase db, $LocationHistoryTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocationHistoryTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocationHistoryTableTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocationHistoryTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> reservaId = const Value.absent(),
            Value<double> latitud = const Value.absent(),
            Value<double> longitud = const Value.absent(),
            Value<String> timestamp = const Value.absent(),
            Value<String> tipo = const Value.absent(),
          }) =>
              LocationHistoryTableCompanion(
            id: id,
            reservaId: reservaId,
            latitud: latitud,
            longitud: longitud,
            timestamp: timestamp,
            tipo: tipo,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String reservaId,
            required double latitud,
            required double longitud,
            required String timestamp,
            required String tipo,
          }) =>
              LocationHistoryTableCompanion.insert(
            id: id,
            reservaId: reservaId,
            latitud: latitud,
            longitud: longitud,
            timestamp: timestamp,
            tipo: tipo,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LocationHistoryTableTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $LocationHistoryTableTable,
        LocationHistoryTableData,
        $$LocationHistoryTableTableFilterComposer,
        $$LocationHistoryTableTableOrderingComposer,
        $$LocationHistoryTableTableAnnotationComposer,
        $$LocationHistoryTableTableCreateCompanionBuilder,
        $$LocationHistoryTableTableUpdateCompanionBuilder,
        (
          LocationHistoryTableData,
          BaseReferences<_$AppDatabase, $LocationHistoryTableTable,
              LocationHistoryTableData>
        ),
        LocationHistoryTableData,
        PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$EquiposTableTableTableManager get equiposTable =>
      $$EquiposTableTableTableManager(_db, _db.equiposTable);
  $$ReservasTableTableTableManager get reservasTable =>
      $$ReservasTableTableTableManager(_db, _db.reservasTable);
  $$ClientesTableTableTableManager get clientesTable =>
      $$ClientesTableTableTableManager(_db, _db.clientesTable);
  $$SyncQueueTableTableTableManager get syncQueueTable =>
      $$SyncQueueTableTableTableManager(_db, _db.syncQueueTable);
  $$LocationHistoryTableTableTableManager get locationHistoryTable =>
      $$LocationHistoryTableTableTableManager(_db, _db.locationHistoryTable);
}
