// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $VolunteersTable extends Volunteers
    with TableInfo<$VolunteersTable, Volunteer> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VolunteersTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 200,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, phone, email, isActive];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'volunteers';
  @override
  VerificationContext validateIntegrity(
    Insertable<Volunteer> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Volunteer map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Volunteer(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      name:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}name'],
          )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      ),
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      ),
      isActive:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}is_active'],
          )!,
    );
  }

  @override
  $VolunteersTable createAlias(String alias) {
    return $VolunteersTable(attachedDatabase, alias);
  }
}

class Volunteer extends DataClass implements Insertable<Volunteer> {
  final int id;
  final String name;
  final String? phone;
  final String? email;
  final bool isActive;
  const Volunteer({
    required this.id,
    required this.name,
    this.phone,
    this.email,
    required this.isActive,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  VolunteersCompanion toCompanion(bool nullToAbsent) {
    return VolunteersCompanion(
      id: Value(id),
      name: Value(name),
      phone:
          phone == null && nullToAbsent ? const Value.absent() : Value(phone),
      email:
          email == null && nullToAbsent ? const Value.absent() : Value(email),
      isActive: Value(isActive),
    );
  }

  factory Volunteer.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Volunteer(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      phone: serializer.fromJson<String?>(json['phone']),
      email: serializer.fromJson<String?>(json['email']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'phone': serializer.toJson<String?>(phone),
      'email': serializer.toJson<String?>(email),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  Volunteer copyWith({
    int? id,
    String? name,
    Value<String?> phone = const Value.absent(),
    Value<String?> email = const Value.absent(),
    bool? isActive,
  }) => Volunteer(
    id: id ?? this.id,
    name: name ?? this.name,
    phone: phone.present ? phone.value : this.phone,
    email: email.present ? email.value : this.email,
    isActive: isActive ?? this.isActive,
  );
  Volunteer copyWithCompanion(VolunteersCompanion data) {
    return Volunteer(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      phone: data.phone.present ? data.phone.value : this.phone,
      email: data.email.present ? data.email.value : this.email,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Volunteer(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('phone: $phone, ')
          ..write('email: $email, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, phone, email, isActive);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Volunteer &&
          other.id == this.id &&
          other.name == this.name &&
          other.phone == this.phone &&
          other.email == this.email &&
          other.isActive == this.isActive);
}

class VolunteersCompanion extends UpdateCompanion<Volunteer> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> phone;
  final Value<String?> email;
  final Value<bool> isActive;
  const VolunteersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.phone = const Value.absent(),
    this.email = const Value.absent(),
    this.isActive = const Value.absent(),
  });
  VolunteersCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.phone = const Value.absent(),
    this.email = const Value.absent(),
    this.isActive = const Value.absent(),
  }) : name = Value(name);
  static Insertable<Volunteer> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? phone,
    Expression<String>? email,
    Expression<bool>? isActive,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (phone != null) 'phone': phone,
      if (email != null) 'email': email,
      if (isActive != null) 'is_active': isActive,
    });
  }

  VolunteersCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String?>? phone,
    Value<String?>? email,
    Value<bool>? isActive,
  }) {
    return VolunteersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      isActive: isActive ?? this.isActive,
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
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VolunteersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('phone: $phone, ')
          ..write('email: $email, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }
}

class $ServiceConfigsTable extends ServiceConfigs
    with TableInfo<$ServiceConfigsTable, ServiceConfig> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ServiceConfigsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timeMeta = const VerificationMeta('time');
  @override
  late final GeneratedColumn<String> time = GeneratedColumn<String>(
    'time',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 50,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, time, sortOrder];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'service_configs';
  @override
  VerificationContext validateIntegrity(
    Insertable<ServiceConfig> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('time')) {
      context.handle(
        _timeMeta,
        time.isAcceptableOrUnknown(data['time']!, _timeMeta),
      );
    } else if (isInserting) {
      context.missing(_timeMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ServiceConfig map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ServiceConfig(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      name:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}name'],
          )!,
      time:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}time'],
          )!,
      sortOrder:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}sort_order'],
          )!,
    );
  }

  @override
  $ServiceConfigsTable createAlias(String alias) {
    return $ServiceConfigsTable(attachedDatabase, alias);
  }
}

class ServiceConfig extends DataClass implements Insertable<ServiceConfig> {
  final int id;
  final String name;
  final String time;
  final int sortOrder;
  const ServiceConfig({
    required this.id,
    required this.name,
    required this.time,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['time'] = Variable<String>(time);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  ServiceConfigsCompanion toCompanion(bool nullToAbsent) {
    return ServiceConfigsCompanion(
      id: Value(id),
      name: Value(name),
      time: Value(time),
      sortOrder: Value(sortOrder),
    );
  }

  factory ServiceConfig.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ServiceConfig(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      time: serializer.fromJson<String>(json['time']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'time': serializer.toJson<String>(time),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  ServiceConfig copyWith({
    int? id,
    String? name,
    String? time,
    int? sortOrder,
  }) => ServiceConfig(
    id: id ?? this.id,
    name: name ?? this.name,
    time: time ?? this.time,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  ServiceConfig copyWithCompanion(ServiceConfigsCompanion data) {
    return ServiceConfig(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      time: data.time.present ? data.time.value : this.time,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ServiceConfig(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('time: $time, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, time, sortOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ServiceConfig &&
          other.id == this.id &&
          other.name == this.name &&
          other.time == this.time &&
          other.sortOrder == this.sortOrder);
}

class ServiceConfigsCompanion extends UpdateCompanion<ServiceConfig> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> time;
  final Value<int> sortOrder;
  const ServiceConfigsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.time = const Value.absent(),
    this.sortOrder = const Value.absent(),
  });
  ServiceConfigsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String time,
    this.sortOrder = const Value.absent(),
  }) : name = Value(name),
       time = Value(time);
  static Insertable<ServiceConfig> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? time,
    Expression<int>? sortOrder,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (time != null) 'time': time,
      if (sortOrder != null) 'sort_order': sortOrder,
    });
  }

  ServiceConfigsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? time,
    Value<int>? sortOrder,
  }) {
    return ServiceConfigsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      time: time ?? this.time,
      sortOrder: sortOrder ?? this.sortOrder,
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
    if (time.present) {
      map['time'] = Variable<String>(time.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ServiceConfigsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('time: $time, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }
}

class $ServingPositionsTable extends ServingPositions
    with TableInfo<$ServingPositionsTable, ServingPosition> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ServingPositionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _serviceConfigIdMeta = const VerificationMeta(
    'serviceConfigId',
  );
  @override
  late final GeneratedColumn<int> serviceConfigId = GeneratedColumn<int>(
    'service_config_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES service_configs (id)',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sectionMeta = const VerificationMeta(
    'section',
  );
  @override
  late final GeneratedColumn<String> section = GeneratedColumn<String>(
    'section',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    serviceConfigId,
    name,
    section,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'serving_positions';
  @override
  VerificationContext validateIntegrity(
    Insertable<ServingPosition> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('service_config_id')) {
      context.handle(
        _serviceConfigIdMeta,
        serviceConfigId.isAcceptableOrUnknown(
          data['service_config_id']!,
          _serviceConfigIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_serviceConfigIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('section')) {
      context.handle(
        _sectionMeta,
        section.isAcceptableOrUnknown(data['section']!, _sectionMeta),
      );
    } else if (isInserting) {
      context.missing(_sectionMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ServingPosition map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ServingPosition(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      serviceConfigId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}service_config_id'],
          )!,
      name:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}name'],
          )!,
      section:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}section'],
          )!,
      sortOrder:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}sort_order'],
          )!,
    );
  }

  @override
  $ServingPositionsTable createAlias(String alias) {
    return $ServingPositionsTable(attachedDatabase, alias);
  }
}

class ServingPosition extends DataClass implements Insertable<ServingPosition> {
  final int id;
  final int serviceConfigId;
  final String name;
  final String section;
  final int sortOrder;
  const ServingPosition({
    required this.id,
    required this.serviceConfigId,
    required this.name,
    required this.section,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['service_config_id'] = Variable<int>(serviceConfigId);
    map['name'] = Variable<String>(name);
    map['section'] = Variable<String>(section);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  ServingPositionsCompanion toCompanion(bool nullToAbsent) {
    return ServingPositionsCompanion(
      id: Value(id),
      serviceConfigId: Value(serviceConfigId),
      name: Value(name),
      section: Value(section),
      sortOrder: Value(sortOrder),
    );
  }

  factory ServingPosition.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ServingPosition(
      id: serializer.fromJson<int>(json['id']),
      serviceConfigId: serializer.fromJson<int>(json['serviceConfigId']),
      name: serializer.fromJson<String>(json['name']),
      section: serializer.fromJson<String>(json['section']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'serviceConfigId': serializer.toJson<int>(serviceConfigId),
      'name': serializer.toJson<String>(name),
      'section': serializer.toJson<String>(section),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  ServingPosition copyWith({
    int? id,
    int? serviceConfigId,
    String? name,
    String? section,
    int? sortOrder,
  }) => ServingPosition(
    id: id ?? this.id,
    serviceConfigId: serviceConfigId ?? this.serviceConfigId,
    name: name ?? this.name,
    section: section ?? this.section,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  ServingPosition copyWithCompanion(ServingPositionsCompanion data) {
    return ServingPosition(
      id: data.id.present ? data.id.value : this.id,
      serviceConfigId:
          data.serviceConfigId.present
              ? data.serviceConfigId.value
              : this.serviceConfigId,
      name: data.name.present ? data.name.value : this.name,
      section: data.section.present ? data.section.value : this.section,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ServingPosition(')
          ..write('id: $id, ')
          ..write('serviceConfigId: $serviceConfigId, ')
          ..write('name: $name, ')
          ..write('section: $section, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, serviceConfigId, name, section, sortOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ServingPosition &&
          other.id == this.id &&
          other.serviceConfigId == this.serviceConfigId &&
          other.name == this.name &&
          other.section == this.section &&
          other.sortOrder == this.sortOrder);
}

class ServingPositionsCompanion extends UpdateCompanion<ServingPosition> {
  final Value<int> id;
  final Value<int> serviceConfigId;
  final Value<String> name;
  final Value<String> section;
  final Value<int> sortOrder;
  const ServingPositionsCompanion({
    this.id = const Value.absent(),
    this.serviceConfigId = const Value.absent(),
    this.name = const Value.absent(),
    this.section = const Value.absent(),
    this.sortOrder = const Value.absent(),
  });
  ServingPositionsCompanion.insert({
    this.id = const Value.absent(),
    required int serviceConfigId,
    required String name,
    required String section,
    this.sortOrder = const Value.absent(),
  }) : serviceConfigId = Value(serviceConfigId),
       name = Value(name),
       section = Value(section);
  static Insertable<ServingPosition> custom({
    Expression<int>? id,
    Expression<int>? serviceConfigId,
    Expression<String>? name,
    Expression<String>? section,
    Expression<int>? sortOrder,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (serviceConfigId != null) 'service_config_id': serviceConfigId,
      if (name != null) 'name': name,
      if (section != null) 'section': section,
      if (sortOrder != null) 'sort_order': sortOrder,
    });
  }

  ServingPositionsCompanion copyWith({
    Value<int>? id,
    Value<int>? serviceConfigId,
    Value<String>? name,
    Value<String>? section,
    Value<int>? sortOrder,
  }) {
    return ServingPositionsCompanion(
      id: id ?? this.id,
      serviceConfigId: serviceConfigId ?? this.serviceConfigId,
      name: name ?? this.name,
      section: section ?? this.section,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (serviceConfigId.present) {
      map['service_config_id'] = Variable<int>(serviceConfigId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (section.present) {
      map['section'] = Variable<String>(section.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ServingPositionsCompanion(')
          ..write('id: $id, ')
          ..write('serviceConfigId: $serviceConfigId, ')
          ..write('name: $name, ')
          ..write('section: $section, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }
}

class $ScheduleEntriesTable extends ScheduleEntries
    with TableInfo<$ScheduleEntriesTable, ScheduleEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ScheduleEntriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _serviceConfigIdMeta = const VerificationMeta(
    'serviceConfigId',
  );
  @override
  late final GeneratedColumn<int> serviceConfigId = GeneratedColumn<int>(
    'service_config_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES service_configs (id)',
    ),
  );
  static const VerificationMeta _positionIdMeta = const VerificationMeta(
    'positionId',
  );
  @override
  late final GeneratedColumn<int> positionId = GeneratedColumn<int>(
    'position_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES serving_positions (id)',
    ),
  );
  static const VerificationMeta _volunteerIdMeta = const VerificationMeta(
    'volunteerId',
  );
  @override
  late final GeneratedColumn<int> volunteerId = GeneratedColumn<int>(
    'volunteer_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    date,
    serviceConfigId,
    positionId,
    volunteerId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'schedule_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<ScheduleEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('service_config_id')) {
      context.handle(
        _serviceConfigIdMeta,
        serviceConfigId.isAcceptableOrUnknown(
          data['service_config_id']!,
          _serviceConfigIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_serviceConfigIdMeta);
    }
    if (data.containsKey('position_id')) {
      context.handle(
        _positionIdMeta,
        positionId.isAcceptableOrUnknown(data['position_id']!, _positionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_positionIdMeta);
    }
    if (data.containsKey('volunteer_id')) {
      context.handle(
        _volunteerIdMeta,
        volunteerId.isAcceptableOrUnknown(
          data['volunteer_id']!,
          _volunteerIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ScheduleEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ScheduleEntry(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      date:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}date'],
          )!,
      serviceConfigId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}service_config_id'],
          )!,
      positionId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}position_id'],
          )!,
      volunteerId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}volunteer_id'],
      ),
    );
  }

  @override
  $ScheduleEntriesTable createAlias(String alias) {
    return $ScheduleEntriesTable(attachedDatabase, alias);
  }
}

class ScheduleEntry extends DataClass implements Insertable<ScheduleEntry> {
  final int id;
  final String date;
  final int serviceConfigId;
  final int positionId;
  final int? volunteerId;
  const ScheduleEntry({
    required this.id,
    required this.date,
    required this.serviceConfigId,
    required this.positionId,
    this.volunteerId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date'] = Variable<String>(date);
    map['service_config_id'] = Variable<int>(serviceConfigId);
    map['position_id'] = Variable<int>(positionId);
    if (!nullToAbsent || volunteerId != null) {
      map['volunteer_id'] = Variable<int>(volunteerId);
    }
    return map;
  }

  ScheduleEntriesCompanion toCompanion(bool nullToAbsent) {
    return ScheduleEntriesCompanion(
      id: Value(id),
      date: Value(date),
      serviceConfigId: Value(serviceConfigId),
      positionId: Value(positionId),
      volunteerId:
          volunteerId == null && nullToAbsent
              ? const Value.absent()
              : Value(volunteerId),
    );
  }

  factory ScheduleEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ScheduleEntry(
      id: serializer.fromJson<int>(json['id']),
      date: serializer.fromJson<String>(json['date']),
      serviceConfigId: serializer.fromJson<int>(json['serviceConfigId']),
      positionId: serializer.fromJson<int>(json['positionId']),
      volunteerId: serializer.fromJson<int?>(json['volunteerId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'date': serializer.toJson<String>(date),
      'serviceConfigId': serializer.toJson<int>(serviceConfigId),
      'positionId': serializer.toJson<int>(positionId),
      'volunteerId': serializer.toJson<int?>(volunteerId),
    };
  }

  ScheduleEntry copyWith({
    int? id,
    String? date,
    int? serviceConfigId,
    int? positionId,
    Value<int?> volunteerId = const Value.absent(),
  }) => ScheduleEntry(
    id: id ?? this.id,
    date: date ?? this.date,
    serviceConfigId: serviceConfigId ?? this.serviceConfigId,
    positionId: positionId ?? this.positionId,
    volunteerId: volunteerId.present ? volunteerId.value : this.volunteerId,
  );
  ScheduleEntry copyWithCompanion(ScheduleEntriesCompanion data) {
    return ScheduleEntry(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      serviceConfigId:
          data.serviceConfigId.present
              ? data.serviceConfigId.value
              : this.serviceConfigId,
      positionId:
          data.positionId.present ? data.positionId.value : this.positionId,
      volunteerId:
          data.volunteerId.present ? data.volunteerId.value : this.volunteerId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ScheduleEntry(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('serviceConfigId: $serviceConfigId, ')
          ..write('positionId: $positionId, ')
          ..write('volunteerId: $volunteerId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, date, serviceConfigId, positionId, volunteerId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ScheduleEntry &&
          other.id == this.id &&
          other.date == this.date &&
          other.serviceConfigId == this.serviceConfigId &&
          other.positionId == this.positionId &&
          other.volunteerId == this.volunteerId);
}

class ScheduleEntriesCompanion extends UpdateCompanion<ScheduleEntry> {
  final Value<int> id;
  final Value<String> date;
  final Value<int> serviceConfigId;
  final Value<int> positionId;
  final Value<int?> volunteerId;
  const ScheduleEntriesCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.serviceConfigId = const Value.absent(),
    this.positionId = const Value.absent(),
    this.volunteerId = const Value.absent(),
  });
  ScheduleEntriesCompanion.insert({
    this.id = const Value.absent(),
    required String date,
    required int serviceConfigId,
    required int positionId,
    this.volunteerId = const Value.absent(),
  }) : date = Value(date),
       serviceConfigId = Value(serviceConfigId),
       positionId = Value(positionId);
  static Insertable<ScheduleEntry> custom({
    Expression<int>? id,
    Expression<String>? date,
    Expression<int>? serviceConfigId,
    Expression<int>? positionId,
    Expression<int>? volunteerId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (serviceConfigId != null) 'service_config_id': serviceConfigId,
      if (positionId != null) 'position_id': positionId,
      if (volunteerId != null) 'volunteer_id': volunteerId,
    });
  }

  ScheduleEntriesCompanion copyWith({
    Value<int>? id,
    Value<String>? date,
    Value<int>? serviceConfigId,
    Value<int>? positionId,
    Value<int?>? volunteerId,
  }) {
    return ScheduleEntriesCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      serviceConfigId: serviceConfigId ?? this.serviceConfigId,
      positionId: positionId ?? this.positionId,
      volunteerId: volunteerId ?? this.volunteerId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (serviceConfigId.present) {
      map['service_config_id'] = Variable<int>(serviceConfigId.value);
    }
    if (positionId.present) {
      map['position_id'] = Variable<int>(positionId.value);
    }
    if (volunteerId.present) {
      map['volunteer_id'] = Variable<int>(volunteerId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ScheduleEntriesCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('serviceConfigId: $serviceConfigId, ')
          ..write('positionId: $positionId, ')
          ..write('volunteerId: $volunteerId')
          ..write(')'))
        .toString();
  }
}

class $ManualDatesTable extends ManualDates
    with TableInfo<$ManualDatesTable, ManualDate> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ManualDatesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  @override
  List<GeneratedColumn> get $columns => [id, date];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'manual_dates';
  @override
  VerificationContext validateIntegrity(
    Insertable<ManualDate> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ManualDate map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ManualDate(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      date:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}date'],
          )!,
    );
  }

  @override
  $ManualDatesTable createAlias(String alias) {
    return $ManualDatesTable(attachedDatabase, alias);
  }
}

class ManualDate extends DataClass implements Insertable<ManualDate> {
  final int id;
  final String date;
  const ManualDate({required this.id, required this.date});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date'] = Variable<String>(date);
    return map;
  }

  ManualDatesCompanion toCompanion(bool nullToAbsent) {
    return ManualDatesCompanion(id: Value(id), date: Value(date));
  }

  factory ManualDate.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ManualDate(
      id: serializer.fromJson<int>(json['id']),
      date: serializer.fromJson<String>(json['date']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'date': serializer.toJson<String>(date),
    };
  }

  ManualDate copyWith({int? id, String? date}) =>
      ManualDate(id: id ?? this.id, date: date ?? this.date);
  ManualDate copyWithCompanion(ManualDatesCompanion data) {
    return ManualDate(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ManualDate(')
          ..write('id: $id, ')
          ..write('date: $date')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, date);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ManualDate && other.id == this.id && other.date == this.date);
}

class ManualDatesCompanion extends UpdateCompanion<ManualDate> {
  final Value<int> id;
  final Value<String> date;
  const ManualDatesCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
  });
  ManualDatesCompanion.insert({
    this.id = const Value.absent(),
    required String date,
  }) : date = Value(date);
  static Insertable<ManualDate> custom({
    Expression<int>? id,
    Expression<String>? date,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
    });
  }

  ManualDatesCompanion copyWith({Value<int>? id, Value<String>? date}) {
    return ManualDatesCompanion(id: id ?? this.id, date: date ?? this.date);
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ManualDatesCompanion(')
          ..write('id: $id, ')
          ..write('date: $date')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $VolunteersTable volunteers = $VolunteersTable(this);
  late final $ServiceConfigsTable serviceConfigs = $ServiceConfigsTable(this);
  late final $ServingPositionsTable servingPositions = $ServingPositionsTable(
    this,
  );
  late final $ScheduleEntriesTable scheduleEntries = $ScheduleEntriesTable(
    this,
  );
  late final $ManualDatesTable manualDates = $ManualDatesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    volunteers,
    serviceConfigs,
    servingPositions,
    scheduleEntries,
    manualDates,
  ];
}

typedef $$VolunteersTableCreateCompanionBuilder =
    VolunteersCompanion Function({
      Value<int> id,
      required String name,
      Value<String?> phone,
      Value<String?> email,
      Value<bool> isActive,
    });
typedef $$VolunteersTableUpdateCompanionBuilder =
    VolunteersCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String?> phone,
      Value<String?> email,
      Value<bool> isActive,
    });

class $$VolunteersTableFilterComposer
    extends Composer<_$AppDatabase, $VolunteersTable> {
  $$VolunteersTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );
}

class $$VolunteersTableOrderingComposer
    extends Composer<_$AppDatabase, $VolunteersTable> {
  $$VolunteersTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VolunteersTableAnnotationComposer
    extends Composer<_$AppDatabase, $VolunteersTable> {
  $$VolunteersTableAnnotationComposer({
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

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);
}

class $$VolunteersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VolunteersTable,
          Volunteer,
          $$VolunteersTableFilterComposer,
          $$VolunteersTableOrderingComposer,
          $$VolunteersTableAnnotationComposer,
          $$VolunteersTableCreateCompanionBuilder,
          $$VolunteersTableUpdateCompanionBuilder,
          (
            Volunteer,
            BaseReferences<_$AppDatabase, $VolunteersTable, Volunteer>,
          ),
          Volunteer,
          PrefetchHooks Function()
        > {
  $$VolunteersTableTableManager(_$AppDatabase db, $VolunteersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$VolunteersTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$VolunteersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$VolunteersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => VolunteersCompanion(
                id: id,
                name: name,
                phone: phone,
                email: email,
                isActive: isActive,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String?> phone = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => VolunteersCompanion.insert(
                id: id,
                name: name,
                phone: phone,
                email: email,
                isActive: isActive,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$VolunteersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VolunteersTable,
      Volunteer,
      $$VolunteersTableFilterComposer,
      $$VolunteersTableOrderingComposer,
      $$VolunteersTableAnnotationComposer,
      $$VolunteersTableCreateCompanionBuilder,
      $$VolunteersTableUpdateCompanionBuilder,
      (Volunteer, BaseReferences<_$AppDatabase, $VolunteersTable, Volunteer>),
      Volunteer,
      PrefetchHooks Function()
    >;
typedef $$ServiceConfigsTableCreateCompanionBuilder =
    ServiceConfigsCompanion Function({
      Value<int> id,
      required String name,
      required String time,
      Value<int> sortOrder,
    });
typedef $$ServiceConfigsTableUpdateCompanionBuilder =
    ServiceConfigsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> time,
      Value<int> sortOrder,
    });

final class $$ServiceConfigsTableReferences
    extends BaseReferences<_$AppDatabase, $ServiceConfigsTable, ServiceConfig> {
  $$ServiceConfigsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$ServingPositionsTable, List<ServingPosition>>
  _servingPositionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.servingPositions,
    aliasName: $_aliasNameGenerator(
      db.serviceConfigs.id,
      db.servingPositions.serviceConfigId,
    ),
  );

  $$ServingPositionsTableProcessedTableManager get servingPositionsRefs {
    final manager = $$ServingPositionsTableTableManager(
      $_db,
      $_db.servingPositions,
    ).filter((f) => f.serviceConfigId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _servingPositionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ScheduleEntriesTable, List<ScheduleEntry>>
  _scheduleEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.scheduleEntries,
    aliasName: $_aliasNameGenerator(
      db.serviceConfigs.id,
      db.scheduleEntries.serviceConfigId,
    ),
  );

  $$ScheduleEntriesTableProcessedTableManager get scheduleEntriesRefs {
    final manager = $$ScheduleEntriesTableTableManager(
      $_db,
      $_db.scheduleEntries,
    ).filter((f) => f.serviceConfigId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _scheduleEntriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ServiceConfigsTableFilterComposer
    extends Composer<_$AppDatabase, $ServiceConfigsTable> {
  $$ServiceConfigsTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get time => $composableBuilder(
    column: $table.time,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> servingPositionsRefs(
    Expression<bool> Function($$ServingPositionsTableFilterComposer f) f,
  ) {
    final $$ServingPositionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.servingPositions,
      getReferencedColumn: (t) => t.serviceConfigId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServingPositionsTableFilterComposer(
            $db: $db,
            $table: $db.servingPositions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> scheduleEntriesRefs(
    Expression<bool> Function($$ScheduleEntriesTableFilterComposer f) f,
  ) {
    final $$ScheduleEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.scheduleEntries,
      getReferencedColumn: (t) => t.serviceConfigId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScheduleEntriesTableFilterComposer(
            $db: $db,
            $table: $db.scheduleEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ServiceConfigsTableOrderingComposer
    extends Composer<_$AppDatabase, $ServiceConfigsTable> {
  $$ServiceConfigsTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get time => $composableBuilder(
    column: $table.time,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ServiceConfigsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ServiceConfigsTable> {
  $$ServiceConfigsTableAnnotationComposer({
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

  GeneratedColumn<String> get time =>
      $composableBuilder(column: $table.time, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  Expression<T> servingPositionsRefs<T extends Object>(
    Expression<T> Function($$ServingPositionsTableAnnotationComposer a) f,
  ) {
    final $$ServingPositionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.servingPositions,
      getReferencedColumn: (t) => t.serviceConfigId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServingPositionsTableAnnotationComposer(
            $db: $db,
            $table: $db.servingPositions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> scheduleEntriesRefs<T extends Object>(
    Expression<T> Function($$ScheduleEntriesTableAnnotationComposer a) f,
  ) {
    final $$ScheduleEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.scheduleEntries,
      getReferencedColumn: (t) => t.serviceConfigId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScheduleEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.scheduleEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ServiceConfigsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ServiceConfigsTable,
          ServiceConfig,
          $$ServiceConfigsTableFilterComposer,
          $$ServiceConfigsTableOrderingComposer,
          $$ServiceConfigsTableAnnotationComposer,
          $$ServiceConfigsTableCreateCompanionBuilder,
          $$ServiceConfigsTableUpdateCompanionBuilder,
          (ServiceConfig, $$ServiceConfigsTableReferences),
          ServiceConfig,
          PrefetchHooks Function({
            bool servingPositionsRefs,
            bool scheduleEntriesRefs,
          })
        > {
  $$ServiceConfigsTableTableManager(
    _$AppDatabase db,
    $ServiceConfigsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$ServiceConfigsTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () =>
                  $$ServiceConfigsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$ServiceConfigsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> time = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
              }) => ServiceConfigsCompanion(
                id: id,
                name: name,
                time: time,
                sortOrder: sortOrder,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String time,
                Value<int> sortOrder = const Value.absent(),
              }) => ServiceConfigsCompanion.insert(
                id: id,
                name: name,
                time: time,
                sortOrder: sortOrder,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          $$ServiceConfigsTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({
            servingPositionsRefs = false,
            scheduleEntriesRefs = false,
          }) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (servingPositionsRefs) db.servingPositions,
                if (scheduleEntriesRefs) db.scheduleEntries,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (servingPositionsRefs)
                    await $_getPrefetchedData<
                      ServiceConfig,
                      $ServiceConfigsTable,
                      ServingPosition
                    >(
                      currentTable: table,
                      referencedTable: $$ServiceConfigsTableReferences
                          ._servingPositionsRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$ServiceConfigsTableReferences(
                                db,
                                table,
                                p0,
                              ).servingPositionsRefs,
                      referencedItemsForCurrentItem:
                          (item, referencedItems) => referencedItems.where(
                            (e) => e.serviceConfigId == item.id,
                          ),
                      typedResults: items,
                    ),
                  if (scheduleEntriesRefs)
                    await $_getPrefetchedData<
                      ServiceConfig,
                      $ServiceConfigsTable,
                      ScheduleEntry
                    >(
                      currentTable: table,
                      referencedTable: $$ServiceConfigsTableReferences
                          ._scheduleEntriesRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$ServiceConfigsTableReferences(
                                db,
                                table,
                                p0,
                              ).scheduleEntriesRefs,
                      referencedItemsForCurrentItem:
                          (item, referencedItems) => referencedItems.where(
                            (e) => e.serviceConfigId == item.id,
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

typedef $$ServiceConfigsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ServiceConfigsTable,
      ServiceConfig,
      $$ServiceConfigsTableFilterComposer,
      $$ServiceConfigsTableOrderingComposer,
      $$ServiceConfigsTableAnnotationComposer,
      $$ServiceConfigsTableCreateCompanionBuilder,
      $$ServiceConfigsTableUpdateCompanionBuilder,
      (ServiceConfig, $$ServiceConfigsTableReferences),
      ServiceConfig,
      PrefetchHooks Function({
        bool servingPositionsRefs,
        bool scheduleEntriesRefs,
      })
    >;
typedef $$ServingPositionsTableCreateCompanionBuilder =
    ServingPositionsCompanion Function({
      Value<int> id,
      required int serviceConfigId,
      required String name,
      required String section,
      Value<int> sortOrder,
    });
typedef $$ServingPositionsTableUpdateCompanionBuilder =
    ServingPositionsCompanion Function({
      Value<int> id,
      Value<int> serviceConfigId,
      Value<String> name,
      Value<String> section,
      Value<int> sortOrder,
    });

final class $$ServingPositionsTableReferences
    extends
        BaseReferences<_$AppDatabase, $ServingPositionsTable, ServingPosition> {
  $$ServingPositionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ServiceConfigsTable _serviceConfigIdTable(_$AppDatabase db) =>
      db.serviceConfigs.createAlias(
        $_aliasNameGenerator(
          db.servingPositions.serviceConfigId,
          db.serviceConfigs.id,
        ),
      );

  $$ServiceConfigsTableProcessedTableManager get serviceConfigId {
    final $_column = $_itemColumn<int>('service_config_id')!;

    final manager = $$ServiceConfigsTableTableManager(
      $_db,
      $_db.serviceConfigs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_serviceConfigIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ScheduleEntriesTable, List<ScheduleEntry>>
  _scheduleEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.scheduleEntries,
    aliasName: $_aliasNameGenerator(
      db.servingPositions.id,
      db.scheduleEntries.positionId,
    ),
  );

  $$ScheduleEntriesTableProcessedTableManager get scheduleEntriesRefs {
    final manager = $$ScheduleEntriesTableTableManager(
      $_db,
      $_db.scheduleEntries,
    ).filter((f) => f.positionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _scheduleEntriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ServingPositionsTableFilterComposer
    extends Composer<_$AppDatabase, $ServingPositionsTable> {
  $$ServingPositionsTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get section => $composableBuilder(
    column: $table.section,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$ServiceConfigsTableFilterComposer get serviceConfigId {
    final $$ServiceConfigsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.serviceConfigId,
      referencedTable: $db.serviceConfigs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiceConfigsTableFilterComposer(
            $db: $db,
            $table: $db.serviceConfigs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> scheduleEntriesRefs(
    Expression<bool> Function($$ScheduleEntriesTableFilterComposer f) f,
  ) {
    final $$ScheduleEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.scheduleEntries,
      getReferencedColumn: (t) => t.positionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScheduleEntriesTableFilterComposer(
            $db: $db,
            $table: $db.scheduleEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ServingPositionsTableOrderingComposer
    extends Composer<_$AppDatabase, $ServingPositionsTable> {
  $$ServingPositionsTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get section => $composableBuilder(
    column: $table.section,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$ServiceConfigsTableOrderingComposer get serviceConfigId {
    final $$ServiceConfigsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.serviceConfigId,
      referencedTable: $db.serviceConfigs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiceConfigsTableOrderingComposer(
            $db: $db,
            $table: $db.serviceConfigs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ServingPositionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ServingPositionsTable> {
  $$ServingPositionsTableAnnotationComposer({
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

  GeneratedColumn<String> get section =>
      $composableBuilder(column: $table.section, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  $$ServiceConfigsTableAnnotationComposer get serviceConfigId {
    final $$ServiceConfigsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.serviceConfigId,
      referencedTable: $db.serviceConfigs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiceConfigsTableAnnotationComposer(
            $db: $db,
            $table: $db.serviceConfigs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> scheduleEntriesRefs<T extends Object>(
    Expression<T> Function($$ScheduleEntriesTableAnnotationComposer a) f,
  ) {
    final $$ScheduleEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.scheduleEntries,
      getReferencedColumn: (t) => t.positionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ScheduleEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.scheduleEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ServingPositionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ServingPositionsTable,
          ServingPosition,
          $$ServingPositionsTableFilterComposer,
          $$ServingPositionsTableOrderingComposer,
          $$ServingPositionsTableAnnotationComposer,
          $$ServingPositionsTableCreateCompanionBuilder,
          $$ServingPositionsTableUpdateCompanionBuilder,
          (ServingPosition, $$ServingPositionsTableReferences),
          ServingPosition,
          PrefetchHooks Function({
            bool serviceConfigId,
            bool scheduleEntriesRefs,
          })
        > {
  $$ServingPositionsTableTableManager(
    _$AppDatabase db,
    $ServingPositionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () =>
                  $$ServingPositionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$ServingPositionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$ServingPositionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> serviceConfigId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> section = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
              }) => ServingPositionsCompanion(
                id: id,
                serviceConfigId: serviceConfigId,
                name: name,
                section: section,
                sortOrder: sortOrder,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int serviceConfigId,
                required String name,
                required String section,
                Value<int> sortOrder = const Value.absent(),
              }) => ServingPositionsCompanion.insert(
                id: id,
                serviceConfigId: serviceConfigId,
                name: name,
                section: section,
                sortOrder: sortOrder,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          $$ServingPositionsTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({
            serviceConfigId = false,
            scheduleEntriesRefs = false,
          }) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (scheduleEntriesRefs) db.scheduleEntries,
              ],
              addJoins: <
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
                if (serviceConfigId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.serviceConfigId,
                            referencedTable: $$ServingPositionsTableReferences
                                ._serviceConfigIdTable(db),
                            referencedColumn:
                                $$ServingPositionsTableReferences
                                    ._serviceConfigIdTable(db)
                                    .id,
                          )
                          as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (scheduleEntriesRefs)
                    await $_getPrefetchedData<
                      ServingPosition,
                      $ServingPositionsTable,
                      ScheduleEntry
                    >(
                      currentTable: table,
                      referencedTable: $$ServingPositionsTableReferences
                          ._scheduleEntriesRefsTable(db),
                      managerFromTypedResult:
                          (p0) =>
                              $$ServingPositionsTableReferences(
                                db,
                                table,
                                p0,
                              ).scheduleEntriesRefs,
                      referencedItemsForCurrentItem:
                          (item, referencedItems) => referencedItems.where(
                            (e) => e.positionId == item.id,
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

typedef $$ServingPositionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ServingPositionsTable,
      ServingPosition,
      $$ServingPositionsTableFilterComposer,
      $$ServingPositionsTableOrderingComposer,
      $$ServingPositionsTableAnnotationComposer,
      $$ServingPositionsTableCreateCompanionBuilder,
      $$ServingPositionsTableUpdateCompanionBuilder,
      (ServingPosition, $$ServingPositionsTableReferences),
      ServingPosition,
      PrefetchHooks Function({bool serviceConfigId, bool scheduleEntriesRefs})
    >;
typedef $$ScheduleEntriesTableCreateCompanionBuilder =
    ScheduleEntriesCompanion Function({
      Value<int> id,
      required String date,
      required int serviceConfigId,
      required int positionId,
      Value<int?> volunteerId,
    });
typedef $$ScheduleEntriesTableUpdateCompanionBuilder =
    ScheduleEntriesCompanion Function({
      Value<int> id,
      Value<String> date,
      Value<int> serviceConfigId,
      Value<int> positionId,
      Value<int?> volunteerId,
    });

final class $$ScheduleEntriesTableReferences
    extends
        BaseReferences<_$AppDatabase, $ScheduleEntriesTable, ScheduleEntry> {
  $$ScheduleEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ServiceConfigsTable _serviceConfigIdTable(_$AppDatabase db) =>
      db.serviceConfigs.createAlias(
        $_aliasNameGenerator(
          db.scheduleEntries.serviceConfigId,
          db.serviceConfigs.id,
        ),
      );

  $$ServiceConfigsTableProcessedTableManager get serviceConfigId {
    final $_column = $_itemColumn<int>('service_config_id')!;

    final manager = $$ServiceConfigsTableTableManager(
      $_db,
      $_db.serviceConfigs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_serviceConfigIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ServingPositionsTable _positionIdTable(_$AppDatabase db) =>
      db.servingPositions.createAlias(
        $_aliasNameGenerator(
          db.scheduleEntries.positionId,
          db.servingPositions.id,
        ),
      );

  $$ServingPositionsTableProcessedTableManager get positionId {
    final $_column = $_itemColumn<int>('position_id')!;

    final manager = $$ServingPositionsTableTableManager(
      $_db,
      $_db.servingPositions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_positionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ScheduleEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $ScheduleEntriesTable> {
  $$ScheduleEntriesTableFilterComposer({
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

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get volunteerId => $composableBuilder(
    column: $table.volunteerId,
    builder: (column) => ColumnFilters(column),
  );

  $$ServiceConfigsTableFilterComposer get serviceConfigId {
    final $$ServiceConfigsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.serviceConfigId,
      referencedTable: $db.serviceConfigs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiceConfigsTableFilterComposer(
            $db: $db,
            $table: $db.serviceConfigs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ServingPositionsTableFilterComposer get positionId {
    final $$ServingPositionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.positionId,
      referencedTable: $db.servingPositions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServingPositionsTableFilterComposer(
            $db: $db,
            $table: $db.servingPositions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ScheduleEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $ScheduleEntriesTable> {
  $$ScheduleEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get volunteerId => $composableBuilder(
    column: $table.volunteerId,
    builder: (column) => ColumnOrderings(column),
  );

  $$ServiceConfigsTableOrderingComposer get serviceConfigId {
    final $$ServiceConfigsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.serviceConfigId,
      referencedTable: $db.serviceConfigs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiceConfigsTableOrderingComposer(
            $db: $db,
            $table: $db.serviceConfigs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ServingPositionsTableOrderingComposer get positionId {
    final $$ServingPositionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.positionId,
      referencedTable: $db.servingPositions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServingPositionsTableOrderingComposer(
            $db: $db,
            $table: $db.servingPositions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ScheduleEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ScheduleEntriesTable> {
  $$ScheduleEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<int> get volunteerId => $composableBuilder(
    column: $table.volunteerId,
    builder: (column) => column,
  );

  $$ServiceConfigsTableAnnotationComposer get serviceConfigId {
    final $$ServiceConfigsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.serviceConfigId,
      referencedTable: $db.serviceConfigs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiceConfigsTableAnnotationComposer(
            $db: $db,
            $table: $db.serviceConfigs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ServingPositionsTableAnnotationComposer get positionId {
    final $$ServingPositionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.positionId,
      referencedTable: $db.servingPositions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServingPositionsTableAnnotationComposer(
            $db: $db,
            $table: $db.servingPositions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ScheduleEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ScheduleEntriesTable,
          ScheduleEntry,
          $$ScheduleEntriesTableFilterComposer,
          $$ScheduleEntriesTableOrderingComposer,
          $$ScheduleEntriesTableAnnotationComposer,
          $$ScheduleEntriesTableCreateCompanionBuilder,
          $$ScheduleEntriesTableUpdateCompanionBuilder,
          (ScheduleEntry, $$ScheduleEntriesTableReferences),
          ScheduleEntry,
          PrefetchHooks Function({bool serviceConfigId, bool positionId})
        > {
  $$ScheduleEntriesTableTableManager(
    _$AppDatabase db,
    $ScheduleEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () =>
                  $$ScheduleEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$ScheduleEntriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$ScheduleEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<int> serviceConfigId = const Value.absent(),
                Value<int> positionId = const Value.absent(),
                Value<int?> volunteerId = const Value.absent(),
              }) => ScheduleEntriesCompanion(
                id: id,
                date: date,
                serviceConfigId: serviceConfigId,
                positionId: positionId,
                volunteerId: volunteerId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String date,
                required int serviceConfigId,
                required int positionId,
                Value<int?> volunteerId = const Value.absent(),
              }) => ScheduleEntriesCompanion.insert(
                id: id,
                date: date,
                serviceConfigId: serviceConfigId,
                positionId: positionId,
                volunteerId: volunteerId,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          $$ScheduleEntriesTableReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: ({
            serviceConfigId = false,
            positionId = false,
          }) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                if (serviceConfigId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.serviceConfigId,
                            referencedTable: $$ScheduleEntriesTableReferences
                                ._serviceConfigIdTable(db),
                            referencedColumn:
                                $$ScheduleEntriesTableReferences
                                    ._serviceConfigIdTable(db)
                                    .id,
                          )
                          as T;
                }
                if (positionId) {
                  state =
                      state.withJoin(
                            currentTable: table,
                            currentColumn: table.positionId,
                            referencedTable: $$ScheduleEntriesTableReferences
                                ._positionIdTable(db),
                            referencedColumn:
                                $$ScheduleEntriesTableReferences
                                    ._positionIdTable(db)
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

typedef $$ScheduleEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ScheduleEntriesTable,
      ScheduleEntry,
      $$ScheduleEntriesTableFilterComposer,
      $$ScheduleEntriesTableOrderingComposer,
      $$ScheduleEntriesTableAnnotationComposer,
      $$ScheduleEntriesTableCreateCompanionBuilder,
      $$ScheduleEntriesTableUpdateCompanionBuilder,
      (ScheduleEntry, $$ScheduleEntriesTableReferences),
      ScheduleEntry,
      PrefetchHooks Function({bool serviceConfigId, bool positionId})
    >;
typedef $$ManualDatesTableCreateCompanionBuilder =
    ManualDatesCompanion Function({Value<int> id, required String date});
typedef $$ManualDatesTableUpdateCompanionBuilder =
    ManualDatesCompanion Function({Value<int> id, Value<String> date});

class $$ManualDatesTableFilterComposer
    extends Composer<_$AppDatabase, $ManualDatesTable> {
  $$ManualDatesTableFilterComposer({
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

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ManualDatesTableOrderingComposer
    extends Composer<_$AppDatabase, $ManualDatesTable> {
  $$ManualDatesTableOrderingComposer({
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

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ManualDatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ManualDatesTable> {
  $$ManualDatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);
}

class $$ManualDatesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ManualDatesTable,
          ManualDate,
          $$ManualDatesTableFilterComposer,
          $$ManualDatesTableOrderingComposer,
          $$ManualDatesTableAnnotationComposer,
          $$ManualDatesTableCreateCompanionBuilder,
          $$ManualDatesTableUpdateCompanionBuilder,
          (
            ManualDate,
            BaseReferences<_$AppDatabase, $ManualDatesTable, ManualDate>,
          ),
          ManualDate,
          PrefetchHooks Function()
        > {
  $$ManualDatesTableTableManager(_$AppDatabase db, $ManualDatesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$ManualDatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$ManualDatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () =>
                  $$ManualDatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> date = const Value.absent(),
              }) => ManualDatesCompanion(id: id, date: date),
          createCompanionCallback:
              ({Value<int> id = const Value.absent(), required String date}) =>
                  ManualDatesCompanion.insert(id: id, date: date),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ManualDatesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ManualDatesTable,
      ManualDate,
      $$ManualDatesTableFilterComposer,
      $$ManualDatesTableOrderingComposer,
      $$ManualDatesTableAnnotationComposer,
      $$ManualDatesTableCreateCompanionBuilder,
      $$ManualDatesTableUpdateCompanionBuilder,
      (
        ManualDate,
        BaseReferences<_$AppDatabase, $ManualDatesTable, ManualDate>,
      ),
      ManualDate,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$VolunteersTableTableManager get volunteers =>
      $$VolunteersTableTableManager(_db, _db.volunteers);
  $$ServiceConfigsTableTableManager get serviceConfigs =>
      $$ServiceConfigsTableTableManager(_db, _db.serviceConfigs);
  $$ServingPositionsTableTableManager get servingPositions =>
      $$ServingPositionsTableTableManager(_db, _db.servingPositions);
  $$ScheduleEntriesTableTableManager get scheduleEntries =>
      $$ScheduleEntriesTableTableManager(_db, _db.scheduleEntries);
  $$ManualDatesTableTableManager get manualDates =>
      $$ManualDatesTableTableManager(_db, _db.manualDates);
}
