// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $RingDevicesTable extends RingDevices
    with TableInfo<$RingDevicesTable, RingDeviceRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RingDevicesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modelMeta = const VerificationMeta('model');
  @override
  late final GeneratedColumn<String> model = GeneratedColumn<String>(
    'model',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _firmwareMeta = const VerificationMeta(
    'firmware',
  );
  @override
  late final GeneratedColumn<String> firmware = GeneratedColumn<String>(
    'firmware',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pairedAtUtcMsMeta = const VerificationMeta(
    'pairedAtUtcMs',
  );
  @override
  late final GeneratedColumn<int> pairedAtUtcMs = GeneratedColumn<int>(
    'paired_at_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastSyncAtUtcMsMeta = const VerificationMeta(
    'lastSyncAtUtcMs',
  );
  @override
  late final GeneratedColumn<int> lastSyncAtUtcMs = GeneratedColumn<int>(
    'last_sync_at_utc_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _batteryPercentMeta = const VerificationMeta(
    'batteryPercent',
  );
  @override
  late final GeneratedColumn<int> batteryPercent = GeneratedColumn<int>(
    'battery_percent',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _batteryChargingMeta = const VerificationMeta(
    'batteryCharging',
  );
  @override
  late final GeneratedColumn<bool> batteryCharging = GeneratedColumn<bool>(
    'battery_charging',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("battery_charging" IN (0, 1))',
    ),
  );
  static const VerificationMeta _batteryAtUtcMsMeta = const VerificationMeta(
    'batteryAtUtcMs',
  );
  @override
  late final GeneratedColumn<int> batteryAtUtcMs = GeneratedColumn<int>(
    'battery_at_utc_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _unpairedAtUtcMsMeta = const VerificationMeta(
    'unpairedAtUtcMs',
  );
  @override
  late final GeneratedColumn<int> unpairedAtUtcMs = GeneratedColumn<int>(
    'unpaired_at_utc_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _autoHeartRateMeta = const VerificationMeta(
    'autoHeartRate',
  );
  @override
  late final GeneratedColumn<bool> autoHeartRate = GeneratedColumn<bool>(
    'auto_heart_rate',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("auto_heart_rate" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _autoSpo2Meta = const VerificationMeta(
    'autoSpo2',
  );
  @override
  late final GeneratedColumn<bool> autoSpo2 = GeneratedColumn<bool>(
    'auto_spo2',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("auto_spo2" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _autoStressMeta = const VerificationMeta(
    'autoStress',
  );
  @override
  late final GeneratedColumn<bool> autoStress = GeneratedColumn<bool>(
    'auto_stress',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("auto_stress" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _autoHrvMeta = const VerificationMeta(
    'autoHrv',
  );
  @override
  late final GeneratedColumn<bool> autoHrv = GeneratedColumn<bool>(
    'auto_hrv',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("auto_hrv" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    deviceId,
    name,
    model,
    firmware,
    pairedAtUtcMs,
    lastSyncAtUtcMs,
    batteryPercent,
    batteryCharging,
    batteryAtUtcMs,
    unpairedAtUtcMs,
    autoHeartRate,
    autoSpo2,
    autoStress,
    autoHrv,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ring_devices';
  @override
  VerificationContext validateIntegrity(
    Insertable<RingDeviceRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('model')) {
      context.handle(
        _modelMeta,
        model.isAcceptableOrUnknown(data['model']!, _modelMeta),
      );
    }
    if (data.containsKey('firmware')) {
      context.handle(
        _firmwareMeta,
        firmware.isAcceptableOrUnknown(data['firmware']!, _firmwareMeta),
      );
    }
    if (data.containsKey('paired_at_utc_ms')) {
      context.handle(
        _pairedAtUtcMsMeta,
        pairedAtUtcMs.isAcceptableOrUnknown(
          data['paired_at_utc_ms']!,
          _pairedAtUtcMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_pairedAtUtcMsMeta);
    }
    if (data.containsKey('last_sync_at_utc_ms')) {
      context.handle(
        _lastSyncAtUtcMsMeta,
        lastSyncAtUtcMs.isAcceptableOrUnknown(
          data['last_sync_at_utc_ms']!,
          _lastSyncAtUtcMsMeta,
        ),
      );
    }
    if (data.containsKey('battery_percent')) {
      context.handle(
        _batteryPercentMeta,
        batteryPercent.isAcceptableOrUnknown(
          data['battery_percent']!,
          _batteryPercentMeta,
        ),
      );
    }
    if (data.containsKey('battery_charging')) {
      context.handle(
        _batteryChargingMeta,
        batteryCharging.isAcceptableOrUnknown(
          data['battery_charging']!,
          _batteryChargingMeta,
        ),
      );
    }
    if (data.containsKey('battery_at_utc_ms')) {
      context.handle(
        _batteryAtUtcMsMeta,
        batteryAtUtcMs.isAcceptableOrUnknown(
          data['battery_at_utc_ms']!,
          _batteryAtUtcMsMeta,
        ),
      );
    }
    if (data.containsKey('unpaired_at_utc_ms')) {
      context.handle(
        _unpairedAtUtcMsMeta,
        unpairedAtUtcMs.isAcceptableOrUnknown(
          data['unpaired_at_utc_ms']!,
          _unpairedAtUtcMsMeta,
        ),
      );
    }
    if (data.containsKey('auto_heart_rate')) {
      context.handle(
        _autoHeartRateMeta,
        autoHeartRate.isAcceptableOrUnknown(
          data['auto_heart_rate']!,
          _autoHeartRateMeta,
        ),
      );
    }
    if (data.containsKey('auto_spo2')) {
      context.handle(
        _autoSpo2Meta,
        autoSpo2.isAcceptableOrUnknown(data['auto_spo2']!, _autoSpo2Meta),
      );
    }
    if (data.containsKey('auto_stress')) {
      context.handle(
        _autoStressMeta,
        autoStress.isAcceptableOrUnknown(data['auto_stress']!, _autoStressMeta),
      );
    }
    if (data.containsKey('auto_hrv')) {
      context.handle(
        _autoHrvMeta,
        autoHrv.isAcceptableOrUnknown(data['auto_hrv']!, _autoHrvMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {deviceId};
  @override
  RingDeviceRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RingDeviceRow(
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      model: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model'],
      ),
      firmware: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}firmware'],
      ),
      pairedAtUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}paired_at_utc_ms'],
      )!,
      lastSyncAtUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_sync_at_utc_ms'],
      ),
      batteryPercent: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}battery_percent'],
      ),
      batteryCharging: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}battery_charging'],
      ),
      batteryAtUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}battery_at_utc_ms'],
      ),
      unpairedAtUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unpaired_at_utc_ms'],
      ),
      autoHeartRate: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}auto_heart_rate'],
      )!,
      autoSpo2: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}auto_spo2'],
      )!,
      autoStress: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}auto_stress'],
      )!,
      autoHrv: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}auto_hrv'],
      )!,
    );
  }

  @override
  $RingDevicesTable createAlias(String alias) {
    return $RingDevicesTable(attachedDatabase, alias);
  }
}

class RingDeviceRow extends DataClass implements Insertable<RingDeviceRow> {
  final String deviceId;
  final String name;
  final String? model;
  final String? firmware;
  final int pairedAtUtcMs;
  final int? lastSyncAtUtcMs;
  final int? batteryPercent;
  final bool? batteryCharging;
  final int? batteryAtUtcMs;
  final int? unpairedAtUtcMs;
  final bool autoHeartRate;
  final bool autoSpo2;
  final bool autoStress;
  final bool autoHrv;
  const RingDeviceRow({
    required this.deviceId,
    required this.name,
    this.model,
    this.firmware,
    required this.pairedAtUtcMs,
    this.lastSyncAtUtcMs,
    this.batteryPercent,
    this.batteryCharging,
    this.batteryAtUtcMs,
    this.unpairedAtUtcMs,
    required this.autoHeartRate,
    required this.autoSpo2,
    required this.autoStress,
    required this.autoHrv,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['device_id'] = Variable<String>(deviceId);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || model != null) {
      map['model'] = Variable<String>(model);
    }
    if (!nullToAbsent || firmware != null) {
      map['firmware'] = Variable<String>(firmware);
    }
    map['paired_at_utc_ms'] = Variable<int>(pairedAtUtcMs);
    if (!nullToAbsent || lastSyncAtUtcMs != null) {
      map['last_sync_at_utc_ms'] = Variable<int>(lastSyncAtUtcMs);
    }
    if (!nullToAbsent || batteryPercent != null) {
      map['battery_percent'] = Variable<int>(batteryPercent);
    }
    if (!nullToAbsent || batteryCharging != null) {
      map['battery_charging'] = Variable<bool>(batteryCharging);
    }
    if (!nullToAbsent || batteryAtUtcMs != null) {
      map['battery_at_utc_ms'] = Variable<int>(batteryAtUtcMs);
    }
    if (!nullToAbsent || unpairedAtUtcMs != null) {
      map['unpaired_at_utc_ms'] = Variable<int>(unpairedAtUtcMs);
    }
    map['auto_heart_rate'] = Variable<bool>(autoHeartRate);
    map['auto_spo2'] = Variable<bool>(autoSpo2);
    map['auto_stress'] = Variable<bool>(autoStress);
    map['auto_hrv'] = Variable<bool>(autoHrv);
    return map;
  }

  RingDevicesCompanion toCompanion(bool nullToAbsent) {
    return RingDevicesCompanion(
      deviceId: Value(deviceId),
      name: Value(name),
      model: model == null && nullToAbsent
          ? const Value.absent()
          : Value(model),
      firmware: firmware == null && nullToAbsent
          ? const Value.absent()
          : Value(firmware),
      pairedAtUtcMs: Value(pairedAtUtcMs),
      lastSyncAtUtcMs: lastSyncAtUtcMs == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncAtUtcMs),
      batteryPercent: batteryPercent == null && nullToAbsent
          ? const Value.absent()
          : Value(batteryPercent),
      batteryCharging: batteryCharging == null && nullToAbsent
          ? const Value.absent()
          : Value(batteryCharging),
      batteryAtUtcMs: batteryAtUtcMs == null && nullToAbsent
          ? const Value.absent()
          : Value(batteryAtUtcMs),
      unpairedAtUtcMs: unpairedAtUtcMs == null && nullToAbsent
          ? const Value.absent()
          : Value(unpairedAtUtcMs),
      autoHeartRate: Value(autoHeartRate),
      autoSpo2: Value(autoSpo2),
      autoStress: Value(autoStress),
      autoHrv: Value(autoHrv),
    );
  }

  factory RingDeviceRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RingDeviceRow(
      deviceId: serializer.fromJson<String>(json['deviceId']),
      name: serializer.fromJson<String>(json['name']),
      model: serializer.fromJson<String?>(json['model']),
      firmware: serializer.fromJson<String?>(json['firmware']),
      pairedAtUtcMs: serializer.fromJson<int>(json['pairedAtUtcMs']),
      lastSyncAtUtcMs: serializer.fromJson<int?>(json['lastSyncAtUtcMs']),
      batteryPercent: serializer.fromJson<int?>(json['batteryPercent']),
      batteryCharging: serializer.fromJson<bool?>(json['batteryCharging']),
      batteryAtUtcMs: serializer.fromJson<int?>(json['batteryAtUtcMs']),
      unpairedAtUtcMs: serializer.fromJson<int?>(json['unpairedAtUtcMs']),
      autoHeartRate: serializer.fromJson<bool>(json['autoHeartRate']),
      autoSpo2: serializer.fromJson<bool>(json['autoSpo2']),
      autoStress: serializer.fromJson<bool>(json['autoStress']),
      autoHrv: serializer.fromJson<bool>(json['autoHrv']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'deviceId': serializer.toJson<String>(deviceId),
      'name': serializer.toJson<String>(name),
      'model': serializer.toJson<String?>(model),
      'firmware': serializer.toJson<String?>(firmware),
      'pairedAtUtcMs': serializer.toJson<int>(pairedAtUtcMs),
      'lastSyncAtUtcMs': serializer.toJson<int?>(lastSyncAtUtcMs),
      'batteryPercent': serializer.toJson<int?>(batteryPercent),
      'batteryCharging': serializer.toJson<bool?>(batteryCharging),
      'batteryAtUtcMs': serializer.toJson<int?>(batteryAtUtcMs),
      'unpairedAtUtcMs': serializer.toJson<int?>(unpairedAtUtcMs),
      'autoHeartRate': serializer.toJson<bool>(autoHeartRate),
      'autoSpo2': serializer.toJson<bool>(autoSpo2),
      'autoStress': serializer.toJson<bool>(autoStress),
      'autoHrv': serializer.toJson<bool>(autoHrv),
    };
  }

  RingDeviceRow copyWith({
    String? deviceId,
    String? name,
    Value<String?> model = const Value.absent(),
    Value<String?> firmware = const Value.absent(),
    int? pairedAtUtcMs,
    Value<int?> lastSyncAtUtcMs = const Value.absent(),
    Value<int?> batteryPercent = const Value.absent(),
    Value<bool?> batteryCharging = const Value.absent(),
    Value<int?> batteryAtUtcMs = const Value.absent(),
    Value<int?> unpairedAtUtcMs = const Value.absent(),
    bool? autoHeartRate,
    bool? autoSpo2,
    bool? autoStress,
    bool? autoHrv,
  }) => RingDeviceRow(
    deviceId: deviceId ?? this.deviceId,
    name: name ?? this.name,
    model: model.present ? model.value : this.model,
    firmware: firmware.present ? firmware.value : this.firmware,
    pairedAtUtcMs: pairedAtUtcMs ?? this.pairedAtUtcMs,
    lastSyncAtUtcMs: lastSyncAtUtcMs.present
        ? lastSyncAtUtcMs.value
        : this.lastSyncAtUtcMs,
    batteryPercent: batteryPercent.present
        ? batteryPercent.value
        : this.batteryPercent,
    batteryCharging: batteryCharging.present
        ? batteryCharging.value
        : this.batteryCharging,
    batteryAtUtcMs: batteryAtUtcMs.present
        ? batteryAtUtcMs.value
        : this.batteryAtUtcMs,
    unpairedAtUtcMs: unpairedAtUtcMs.present
        ? unpairedAtUtcMs.value
        : this.unpairedAtUtcMs,
    autoHeartRate: autoHeartRate ?? this.autoHeartRate,
    autoSpo2: autoSpo2 ?? this.autoSpo2,
    autoStress: autoStress ?? this.autoStress,
    autoHrv: autoHrv ?? this.autoHrv,
  );
  RingDeviceRow copyWithCompanion(RingDevicesCompanion data) {
    return RingDeviceRow(
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      name: data.name.present ? data.name.value : this.name,
      model: data.model.present ? data.model.value : this.model,
      firmware: data.firmware.present ? data.firmware.value : this.firmware,
      pairedAtUtcMs: data.pairedAtUtcMs.present
          ? data.pairedAtUtcMs.value
          : this.pairedAtUtcMs,
      lastSyncAtUtcMs: data.lastSyncAtUtcMs.present
          ? data.lastSyncAtUtcMs.value
          : this.lastSyncAtUtcMs,
      batteryPercent: data.batteryPercent.present
          ? data.batteryPercent.value
          : this.batteryPercent,
      batteryCharging: data.batteryCharging.present
          ? data.batteryCharging.value
          : this.batteryCharging,
      batteryAtUtcMs: data.batteryAtUtcMs.present
          ? data.batteryAtUtcMs.value
          : this.batteryAtUtcMs,
      unpairedAtUtcMs: data.unpairedAtUtcMs.present
          ? data.unpairedAtUtcMs.value
          : this.unpairedAtUtcMs,
      autoHeartRate: data.autoHeartRate.present
          ? data.autoHeartRate.value
          : this.autoHeartRate,
      autoSpo2: data.autoSpo2.present ? data.autoSpo2.value : this.autoSpo2,
      autoStress: data.autoStress.present
          ? data.autoStress.value
          : this.autoStress,
      autoHrv: data.autoHrv.present ? data.autoHrv.value : this.autoHrv,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RingDeviceRow(')
          ..write('deviceId: $deviceId, ')
          ..write('name: $name, ')
          ..write('model: $model, ')
          ..write('firmware: $firmware, ')
          ..write('pairedAtUtcMs: $pairedAtUtcMs, ')
          ..write('lastSyncAtUtcMs: $lastSyncAtUtcMs, ')
          ..write('batteryPercent: $batteryPercent, ')
          ..write('batteryCharging: $batteryCharging, ')
          ..write('batteryAtUtcMs: $batteryAtUtcMs, ')
          ..write('unpairedAtUtcMs: $unpairedAtUtcMs, ')
          ..write('autoHeartRate: $autoHeartRate, ')
          ..write('autoSpo2: $autoSpo2, ')
          ..write('autoStress: $autoStress, ')
          ..write('autoHrv: $autoHrv')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    deviceId,
    name,
    model,
    firmware,
    pairedAtUtcMs,
    lastSyncAtUtcMs,
    batteryPercent,
    batteryCharging,
    batteryAtUtcMs,
    unpairedAtUtcMs,
    autoHeartRate,
    autoSpo2,
    autoStress,
    autoHrv,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RingDeviceRow &&
          other.deviceId == this.deviceId &&
          other.name == this.name &&
          other.model == this.model &&
          other.firmware == this.firmware &&
          other.pairedAtUtcMs == this.pairedAtUtcMs &&
          other.lastSyncAtUtcMs == this.lastSyncAtUtcMs &&
          other.batteryPercent == this.batteryPercent &&
          other.batteryCharging == this.batteryCharging &&
          other.batteryAtUtcMs == this.batteryAtUtcMs &&
          other.unpairedAtUtcMs == this.unpairedAtUtcMs &&
          other.autoHeartRate == this.autoHeartRate &&
          other.autoSpo2 == this.autoSpo2 &&
          other.autoStress == this.autoStress &&
          other.autoHrv == this.autoHrv);
}

class RingDevicesCompanion extends UpdateCompanion<RingDeviceRow> {
  final Value<String> deviceId;
  final Value<String> name;
  final Value<String?> model;
  final Value<String?> firmware;
  final Value<int> pairedAtUtcMs;
  final Value<int?> lastSyncAtUtcMs;
  final Value<int?> batteryPercent;
  final Value<bool?> batteryCharging;
  final Value<int?> batteryAtUtcMs;
  final Value<int?> unpairedAtUtcMs;
  final Value<bool> autoHeartRate;
  final Value<bool> autoSpo2;
  final Value<bool> autoStress;
  final Value<bool> autoHrv;
  final Value<int> rowid;
  const RingDevicesCompanion({
    this.deviceId = const Value.absent(),
    this.name = const Value.absent(),
    this.model = const Value.absent(),
    this.firmware = const Value.absent(),
    this.pairedAtUtcMs = const Value.absent(),
    this.lastSyncAtUtcMs = const Value.absent(),
    this.batteryPercent = const Value.absent(),
    this.batteryCharging = const Value.absent(),
    this.batteryAtUtcMs = const Value.absent(),
    this.unpairedAtUtcMs = const Value.absent(),
    this.autoHeartRate = const Value.absent(),
    this.autoSpo2 = const Value.absent(),
    this.autoStress = const Value.absent(),
    this.autoHrv = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RingDevicesCompanion.insert({
    required String deviceId,
    required String name,
    this.model = const Value.absent(),
    this.firmware = const Value.absent(),
    required int pairedAtUtcMs,
    this.lastSyncAtUtcMs = const Value.absent(),
    this.batteryPercent = const Value.absent(),
    this.batteryCharging = const Value.absent(),
    this.batteryAtUtcMs = const Value.absent(),
    this.unpairedAtUtcMs = const Value.absent(),
    this.autoHeartRate = const Value.absent(),
    this.autoSpo2 = const Value.absent(),
    this.autoStress = const Value.absent(),
    this.autoHrv = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : deviceId = Value(deviceId),
       name = Value(name),
       pairedAtUtcMs = Value(pairedAtUtcMs);
  static Insertable<RingDeviceRow> custom({
    Expression<String>? deviceId,
    Expression<String>? name,
    Expression<String>? model,
    Expression<String>? firmware,
    Expression<int>? pairedAtUtcMs,
    Expression<int>? lastSyncAtUtcMs,
    Expression<int>? batteryPercent,
    Expression<bool>? batteryCharging,
    Expression<int>? batteryAtUtcMs,
    Expression<int>? unpairedAtUtcMs,
    Expression<bool>? autoHeartRate,
    Expression<bool>? autoSpo2,
    Expression<bool>? autoStress,
    Expression<bool>? autoHrv,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (deviceId != null) 'device_id': deviceId,
      if (name != null) 'name': name,
      if (model != null) 'model': model,
      if (firmware != null) 'firmware': firmware,
      if (pairedAtUtcMs != null) 'paired_at_utc_ms': pairedAtUtcMs,
      if (lastSyncAtUtcMs != null) 'last_sync_at_utc_ms': lastSyncAtUtcMs,
      if (batteryPercent != null) 'battery_percent': batteryPercent,
      if (batteryCharging != null) 'battery_charging': batteryCharging,
      if (batteryAtUtcMs != null) 'battery_at_utc_ms': batteryAtUtcMs,
      if (unpairedAtUtcMs != null) 'unpaired_at_utc_ms': unpairedAtUtcMs,
      if (autoHeartRate != null) 'auto_heart_rate': autoHeartRate,
      if (autoSpo2 != null) 'auto_spo2': autoSpo2,
      if (autoStress != null) 'auto_stress': autoStress,
      if (autoHrv != null) 'auto_hrv': autoHrv,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RingDevicesCompanion copyWith({
    Value<String>? deviceId,
    Value<String>? name,
    Value<String?>? model,
    Value<String?>? firmware,
    Value<int>? pairedAtUtcMs,
    Value<int?>? lastSyncAtUtcMs,
    Value<int?>? batteryPercent,
    Value<bool?>? batteryCharging,
    Value<int?>? batteryAtUtcMs,
    Value<int?>? unpairedAtUtcMs,
    Value<bool>? autoHeartRate,
    Value<bool>? autoSpo2,
    Value<bool>? autoStress,
    Value<bool>? autoHrv,
    Value<int>? rowid,
  }) {
    return RingDevicesCompanion(
      deviceId: deviceId ?? this.deviceId,
      name: name ?? this.name,
      model: model ?? this.model,
      firmware: firmware ?? this.firmware,
      pairedAtUtcMs: pairedAtUtcMs ?? this.pairedAtUtcMs,
      lastSyncAtUtcMs: lastSyncAtUtcMs ?? this.lastSyncAtUtcMs,
      batteryPercent: batteryPercent ?? this.batteryPercent,
      batteryCharging: batteryCharging ?? this.batteryCharging,
      batteryAtUtcMs: batteryAtUtcMs ?? this.batteryAtUtcMs,
      unpairedAtUtcMs: unpairedAtUtcMs ?? this.unpairedAtUtcMs,
      autoHeartRate: autoHeartRate ?? this.autoHeartRate,
      autoSpo2: autoSpo2 ?? this.autoSpo2,
      autoStress: autoStress ?? this.autoStress,
      autoHrv: autoHrv ?? this.autoHrv,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (model.present) {
      map['model'] = Variable<String>(model.value);
    }
    if (firmware.present) {
      map['firmware'] = Variable<String>(firmware.value);
    }
    if (pairedAtUtcMs.present) {
      map['paired_at_utc_ms'] = Variable<int>(pairedAtUtcMs.value);
    }
    if (lastSyncAtUtcMs.present) {
      map['last_sync_at_utc_ms'] = Variable<int>(lastSyncAtUtcMs.value);
    }
    if (batteryPercent.present) {
      map['battery_percent'] = Variable<int>(batteryPercent.value);
    }
    if (batteryCharging.present) {
      map['battery_charging'] = Variable<bool>(batteryCharging.value);
    }
    if (batteryAtUtcMs.present) {
      map['battery_at_utc_ms'] = Variable<int>(batteryAtUtcMs.value);
    }
    if (unpairedAtUtcMs.present) {
      map['unpaired_at_utc_ms'] = Variable<int>(unpairedAtUtcMs.value);
    }
    if (autoHeartRate.present) {
      map['auto_heart_rate'] = Variable<bool>(autoHeartRate.value);
    }
    if (autoSpo2.present) {
      map['auto_spo2'] = Variable<bool>(autoSpo2.value);
    }
    if (autoStress.present) {
      map['auto_stress'] = Variable<bool>(autoStress.value);
    }
    if (autoHrv.present) {
      map['auto_hrv'] = Variable<bool>(autoHrv.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RingDevicesCompanion(')
          ..write('deviceId: $deviceId, ')
          ..write('name: $name, ')
          ..write('model: $model, ')
          ..write('firmware: $firmware, ')
          ..write('pairedAtUtcMs: $pairedAtUtcMs, ')
          ..write('lastSyncAtUtcMs: $lastSyncAtUtcMs, ')
          ..write('batteryPercent: $batteryPercent, ')
          ..write('batteryCharging: $batteryCharging, ')
          ..write('batteryAtUtcMs: $batteryAtUtcMs, ')
          ..write('unpairedAtUtcMs: $unpairedAtUtcMs, ')
          ..write('autoHeartRate: $autoHeartRate, ')
          ..write('autoSpo2: $autoSpo2, ')
          ..write('autoStress: $autoStress, ')
          ..write('autoHrv: $autoHrv, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncCursorsTable extends SyncCursors
    with TableInfo<$SyncCursorsTable, SyncCursorRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncCursorsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES ring_devices (device_id)',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<RecordKind, String> kind =
      GeneratedColumn<String>(
        'kind',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<RecordKind>($SyncCursorsTable.$converterkind);
  static const VerificationMeta _cursorUtcMsMeta = const VerificationMeta(
    'cursorUtcMs',
  );
  @override
  late final GeneratedColumn<int> cursorUtcMs = GeneratedColumn<int>(
    'cursor_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtUtcMsMeta = const VerificationMeta(
    'updatedAtUtcMs',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtcMs = GeneratedColumn<int>(
    'updated_at_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    deviceId,
    kind,
    cursorUtcMs,
    updatedAtUtcMs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_cursors';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncCursorRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('cursor_utc_ms')) {
      context.handle(
        _cursorUtcMsMeta,
        cursorUtcMs.isAcceptableOrUnknown(
          data['cursor_utc_ms']!,
          _cursorUtcMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_cursorUtcMsMeta);
    }
    if (data.containsKey('updated_at_utc_ms')) {
      context.handle(
        _updatedAtUtcMsMeta,
        updatedAtUtcMs.isAcceptableOrUnknown(
          data['updated_at_utc_ms']!,
          _updatedAtUtcMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {deviceId, kind};
  @override
  SyncCursorRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncCursorRow(
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      kind: $SyncCursorsTable.$converterkind.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}kind'],
        )!,
      ),
      cursorUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cursor_utc_ms'],
      )!,
      updatedAtUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc_ms'],
      )!,
    );
  }

  @override
  $SyncCursorsTable createAlias(String alias) {
    return $SyncCursorsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<RecordKind, String, String> $converterkind =
      const EnumNameConverter<RecordKind>(RecordKind.values);
}

class SyncCursorRow extends DataClass implements Insertable<SyncCursorRow> {
  final String deviceId;
  final RecordKind kind;
  final int cursorUtcMs;
  final int updatedAtUtcMs;
  const SyncCursorRow({
    required this.deviceId,
    required this.kind,
    required this.cursorUtcMs,
    required this.updatedAtUtcMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['device_id'] = Variable<String>(deviceId);
    {
      map['kind'] = Variable<String>(
        $SyncCursorsTable.$converterkind.toSql(kind),
      );
    }
    map['cursor_utc_ms'] = Variable<int>(cursorUtcMs);
    map['updated_at_utc_ms'] = Variable<int>(updatedAtUtcMs);
    return map;
  }

  SyncCursorsCompanion toCompanion(bool nullToAbsent) {
    return SyncCursorsCompanion(
      deviceId: Value(deviceId),
      kind: Value(kind),
      cursorUtcMs: Value(cursorUtcMs),
      updatedAtUtcMs: Value(updatedAtUtcMs),
    );
  }

  factory SyncCursorRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncCursorRow(
      deviceId: serializer.fromJson<String>(json['deviceId']),
      kind: $SyncCursorsTable.$converterkind.fromJson(
        serializer.fromJson<String>(json['kind']),
      ),
      cursorUtcMs: serializer.fromJson<int>(json['cursorUtcMs']),
      updatedAtUtcMs: serializer.fromJson<int>(json['updatedAtUtcMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'deviceId': serializer.toJson<String>(deviceId),
      'kind': serializer.toJson<String>(
        $SyncCursorsTable.$converterkind.toJson(kind),
      ),
      'cursorUtcMs': serializer.toJson<int>(cursorUtcMs),
      'updatedAtUtcMs': serializer.toJson<int>(updatedAtUtcMs),
    };
  }

  SyncCursorRow copyWith({
    String? deviceId,
    RecordKind? kind,
    int? cursorUtcMs,
    int? updatedAtUtcMs,
  }) => SyncCursorRow(
    deviceId: deviceId ?? this.deviceId,
    kind: kind ?? this.kind,
    cursorUtcMs: cursorUtcMs ?? this.cursorUtcMs,
    updatedAtUtcMs: updatedAtUtcMs ?? this.updatedAtUtcMs,
  );
  SyncCursorRow copyWithCompanion(SyncCursorsCompanion data) {
    return SyncCursorRow(
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      kind: data.kind.present ? data.kind.value : this.kind,
      cursorUtcMs: data.cursorUtcMs.present
          ? data.cursorUtcMs.value
          : this.cursorUtcMs,
      updatedAtUtcMs: data.updatedAtUtcMs.present
          ? data.updatedAtUtcMs.value
          : this.updatedAtUtcMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncCursorRow(')
          ..write('deviceId: $deviceId, ')
          ..write('kind: $kind, ')
          ..write('cursorUtcMs: $cursorUtcMs, ')
          ..write('updatedAtUtcMs: $updatedAtUtcMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(deviceId, kind, cursorUtcMs, updatedAtUtcMs);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncCursorRow &&
          other.deviceId == this.deviceId &&
          other.kind == this.kind &&
          other.cursorUtcMs == this.cursorUtcMs &&
          other.updatedAtUtcMs == this.updatedAtUtcMs);
}

class SyncCursorsCompanion extends UpdateCompanion<SyncCursorRow> {
  final Value<String> deviceId;
  final Value<RecordKind> kind;
  final Value<int> cursorUtcMs;
  final Value<int> updatedAtUtcMs;
  final Value<int> rowid;
  const SyncCursorsCompanion({
    this.deviceId = const Value.absent(),
    this.kind = const Value.absent(),
    this.cursorUtcMs = const Value.absent(),
    this.updatedAtUtcMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncCursorsCompanion.insert({
    required String deviceId,
    required RecordKind kind,
    required int cursorUtcMs,
    required int updatedAtUtcMs,
    this.rowid = const Value.absent(),
  }) : deviceId = Value(deviceId),
       kind = Value(kind),
       cursorUtcMs = Value(cursorUtcMs),
       updatedAtUtcMs = Value(updatedAtUtcMs);
  static Insertable<SyncCursorRow> custom({
    Expression<String>? deviceId,
    Expression<String>? kind,
    Expression<int>? cursorUtcMs,
    Expression<int>? updatedAtUtcMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (deviceId != null) 'device_id': deviceId,
      if (kind != null) 'kind': kind,
      if (cursorUtcMs != null) 'cursor_utc_ms': cursorUtcMs,
      if (updatedAtUtcMs != null) 'updated_at_utc_ms': updatedAtUtcMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncCursorsCompanion copyWith({
    Value<String>? deviceId,
    Value<RecordKind>? kind,
    Value<int>? cursorUtcMs,
    Value<int>? updatedAtUtcMs,
    Value<int>? rowid,
  }) {
    return SyncCursorsCompanion(
      deviceId: deviceId ?? this.deviceId,
      kind: kind ?? this.kind,
      cursorUtcMs: cursorUtcMs ?? this.cursorUtcMs,
      updatedAtUtcMs: updatedAtUtcMs ?? this.updatedAtUtcMs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(
        $SyncCursorsTable.$converterkind.toSql(kind.value),
      );
    }
    if (cursorUtcMs.present) {
      map['cursor_utc_ms'] = Variable<int>(cursorUtcMs.value);
    }
    if (updatedAtUtcMs.present) {
      map['updated_at_utc_ms'] = Variable<int>(updatedAtUtcMs.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncCursorsCompanion(')
          ..write('deviceId: $deviceId, ')
          ..write('kind: $kind, ')
          ..write('cursorUtcMs: $cursorUtcMs, ')
          ..write('updatedAtUtcMs: $updatedAtUtcMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncLocksTable extends SyncLocks
    with TableInfo<$SyncLocksTable, SyncLockRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncLocksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ownerMeta = const VerificationMeta('owner');
  @override
  late final GeneratedColumn<String> owner = GeneratedColumn<String>(
    'owner',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _acquiredAtUtcMsMeta = const VerificationMeta(
    'acquiredAtUtcMs',
  );
  @override
  late final GeneratedColumn<int> acquiredAtUtcMs = GeneratedColumn<int>(
    'acquired_at_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expiresAtUtcMsMeta = const VerificationMeta(
    'expiresAtUtcMs',
  );
  @override
  late final GeneratedColumn<int> expiresAtUtcMs = GeneratedColumn<int>(
    'expires_at_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    name,
    owner,
    acquiredAtUtcMs,
    expiresAtUtcMs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_locks';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncLockRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('owner')) {
      context.handle(
        _ownerMeta,
        owner.isAcceptableOrUnknown(data['owner']!, _ownerMeta),
      );
    } else if (isInserting) {
      context.missing(_ownerMeta);
    }
    if (data.containsKey('acquired_at_utc_ms')) {
      context.handle(
        _acquiredAtUtcMsMeta,
        acquiredAtUtcMs.isAcceptableOrUnknown(
          data['acquired_at_utc_ms']!,
          _acquiredAtUtcMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_acquiredAtUtcMsMeta);
    }
    if (data.containsKey('expires_at_utc_ms')) {
      context.handle(
        _expiresAtUtcMsMeta,
        expiresAtUtcMs.isAcceptableOrUnknown(
          data['expires_at_utc_ms']!,
          _expiresAtUtcMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_expiresAtUtcMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {name};
  @override
  SyncLockRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncLockRow(
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      owner: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner'],
      )!,
      acquiredAtUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}acquired_at_utc_ms'],
      )!,
      expiresAtUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}expires_at_utc_ms'],
      )!,
    );
  }

  @override
  $SyncLocksTable createAlias(String alias) {
    return $SyncLocksTable(attachedDatabase, alias);
  }
}

class SyncLockRow extends DataClass implements Insertable<SyncLockRow> {
  final String name;
  final String owner;
  final int acquiredAtUtcMs;
  final int expiresAtUtcMs;
  const SyncLockRow({
    required this.name,
    required this.owner,
    required this.acquiredAtUtcMs,
    required this.expiresAtUtcMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['name'] = Variable<String>(name);
    map['owner'] = Variable<String>(owner);
    map['acquired_at_utc_ms'] = Variable<int>(acquiredAtUtcMs);
    map['expires_at_utc_ms'] = Variable<int>(expiresAtUtcMs);
    return map;
  }

  SyncLocksCompanion toCompanion(bool nullToAbsent) {
    return SyncLocksCompanion(
      name: Value(name),
      owner: Value(owner),
      acquiredAtUtcMs: Value(acquiredAtUtcMs),
      expiresAtUtcMs: Value(expiresAtUtcMs),
    );
  }

  factory SyncLockRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncLockRow(
      name: serializer.fromJson<String>(json['name']),
      owner: serializer.fromJson<String>(json['owner']),
      acquiredAtUtcMs: serializer.fromJson<int>(json['acquiredAtUtcMs']),
      expiresAtUtcMs: serializer.fromJson<int>(json['expiresAtUtcMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'name': serializer.toJson<String>(name),
      'owner': serializer.toJson<String>(owner),
      'acquiredAtUtcMs': serializer.toJson<int>(acquiredAtUtcMs),
      'expiresAtUtcMs': serializer.toJson<int>(expiresAtUtcMs),
    };
  }

  SyncLockRow copyWith({
    String? name,
    String? owner,
    int? acquiredAtUtcMs,
    int? expiresAtUtcMs,
  }) => SyncLockRow(
    name: name ?? this.name,
    owner: owner ?? this.owner,
    acquiredAtUtcMs: acquiredAtUtcMs ?? this.acquiredAtUtcMs,
    expiresAtUtcMs: expiresAtUtcMs ?? this.expiresAtUtcMs,
  );
  SyncLockRow copyWithCompanion(SyncLocksCompanion data) {
    return SyncLockRow(
      name: data.name.present ? data.name.value : this.name,
      owner: data.owner.present ? data.owner.value : this.owner,
      acquiredAtUtcMs: data.acquiredAtUtcMs.present
          ? data.acquiredAtUtcMs.value
          : this.acquiredAtUtcMs,
      expiresAtUtcMs: data.expiresAtUtcMs.present
          ? data.expiresAtUtcMs.value
          : this.expiresAtUtcMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncLockRow(')
          ..write('name: $name, ')
          ..write('owner: $owner, ')
          ..write('acquiredAtUtcMs: $acquiredAtUtcMs, ')
          ..write('expiresAtUtcMs: $expiresAtUtcMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(name, owner, acquiredAtUtcMs, expiresAtUtcMs);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncLockRow &&
          other.name == this.name &&
          other.owner == this.owner &&
          other.acquiredAtUtcMs == this.acquiredAtUtcMs &&
          other.expiresAtUtcMs == this.expiresAtUtcMs);
}

class SyncLocksCompanion extends UpdateCompanion<SyncLockRow> {
  final Value<String> name;
  final Value<String> owner;
  final Value<int> acquiredAtUtcMs;
  final Value<int> expiresAtUtcMs;
  final Value<int> rowid;
  const SyncLocksCompanion({
    this.name = const Value.absent(),
    this.owner = const Value.absent(),
    this.acquiredAtUtcMs = const Value.absent(),
    this.expiresAtUtcMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncLocksCompanion.insert({
    required String name,
    required String owner,
    required int acquiredAtUtcMs,
    required int expiresAtUtcMs,
    this.rowid = const Value.absent(),
  }) : name = Value(name),
       owner = Value(owner),
       acquiredAtUtcMs = Value(acquiredAtUtcMs),
       expiresAtUtcMs = Value(expiresAtUtcMs);
  static Insertable<SyncLockRow> custom({
    Expression<String>? name,
    Expression<String>? owner,
    Expression<int>? acquiredAtUtcMs,
    Expression<int>? expiresAtUtcMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (name != null) 'name': name,
      if (owner != null) 'owner': owner,
      if (acquiredAtUtcMs != null) 'acquired_at_utc_ms': acquiredAtUtcMs,
      if (expiresAtUtcMs != null) 'expires_at_utc_ms': expiresAtUtcMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncLocksCompanion copyWith({
    Value<String>? name,
    Value<String>? owner,
    Value<int>? acquiredAtUtcMs,
    Value<int>? expiresAtUtcMs,
    Value<int>? rowid,
  }) {
    return SyncLocksCompanion(
      name: name ?? this.name,
      owner: owner ?? this.owner,
      acquiredAtUtcMs: acquiredAtUtcMs ?? this.acquiredAtUtcMs,
      expiresAtUtcMs: expiresAtUtcMs ?? this.expiresAtUtcMs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (owner.present) {
      map['owner'] = Variable<String>(owner.value);
    }
    if (acquiredAtUtcMs.present) {
      map['acquired_at_utc_ms'] = Variable<int>(acquiredAtUtcMs.value);
    }
    if (expiresAtUtcMs.present) {
      map['expires_at_utc_ms'] = Variable<int>(expiresAtUtcMs.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncLocksCompanion(')
          ..write('name: $name, ')
          ..write('owner: $owner, ')
          ..write('acquiredAtUtcMs: $acquiredAtUtcMs, ')
          ..write('expiresAtUtcMs: $expiresAtUtcMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncRunsTable extends SyncRuns
    with TableInfo<$SyncRunsTable, SyncRunRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncRunsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES ring_devices (device_id)',
    ),
  );
  static const VerificationMeta _atUtcMsMeta = const VerificationMeta(
    'atUtcMs',
  );
  @override
  late final GeneratedColumn<int> atUtcMs = GeneratedColumn<int>(
    'at_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outcomeMeta = const VerificationMeta(
    'outcome',
  );
  @override
  late final GeneratedColumn<String> outcome = GeneratedColumn<String>(
    'outcome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindsMeta = const VerificationMeta('kinds');
  @override
  late final GeneratedColumn<String> kinds = GeneratedColumn<String>(
    'kinds',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _recordCountMeta = const VerificationMeta(
    'recordCount',
  );
  @override
  late final GeneratedColumn<int> recordCount = GeneratedColumn<int>(
    'record_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _batteryPercentMeta = const VerificationMeta(
    'batteryPercent',
  );
  @override
  late final GeneratedColumn<int> batteryPercent = GeneratedColumn<int>(
    'battery_percent',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _batteryChargingMeta = const VerificationMeta(
    'batteryCharging',
  );
  @override
  late final GeneratedColumn<bool> batteryCharging = GeneratedColumn<bool>(
    'battery_charging',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("battery_charging" IN (0, 1))',
    ),
  );
  static const VerificationMeta _failuresMeta = const VerificationMeta(
    'failures',
  );
  @override
  late final GeneratedColumn<String> failures = GeneratedColumn<String>(
    'failures',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _heartRateIntervalSeenMinutesMeta =
      const VerificationMeta('heartRateIntervalSeenMinutes');
  @override
  late final GeneratedColumn<int> heartRateIntervalSeenMinutes =
      GeneratedColumn<int>(
        'heart_rate_interval_seen_minutes',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    deviceId,
    atUtcMs,
    outcome,
    kinds,
    recordCount,
    batteryPercent,
    batteryCharging,
    failures,
    heartRateIntervalSeenMinutes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_runs';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncRunRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('at_utc_ms')) {
      context.handle(
        _atUtcMsMeta,
        atUtcMs.isAcceptableOrUnknown(data['at_utc_ms']!, _atUtcMsMeta),
      );
    } else if (isInserting) {
      context.missing(_atUtcMsMeta);
    }
    if (data.containsKey('outcome')) {
      context.handle(
        _outcomeMeta,
        outcome.isAcceptableOrUnknown(data['outcome']!, _outcomeMeta),
      );
    } else if (isInserting) {
      context.missing(_outcomeMeta);
    }
    if (data.containsKey('kinds')) {
      context.handle(
        _kindsMeta,
        kinds.isAcceptableOrUnknown(data['kinds']!, _kindsMeta),
      );
    }
    if (data.containsKey('record_count')) {
      context.handle(
        _recordCountMeta,
        recordCount.isAcceptableOrUnknown(
          data['record_count']!,
          _recordCountMeta,
        ),
      );
    }
    if (data.containsKey('battery_percent')) {
      context.handle(
        _batteryPercentMeta,
        batteryPercent.isAcceptableOrUnknown(
          data['battery_percent']!,
          _batteryPercentMeta,
        ),
      );
    }
    if (data.containsKey('battery_charging')) {
      context.handle(
        _batteryChargingMeta,
        batteryCharging.isAcceptableOrUnknown(
          data['battery_charging']!,
          _batteryChargingMeta,
        ),
      );
    }
    if (data.containsKey('failures')) {
      context.handle(
        _failuresMeta,
        failures.isAcceptableOrUnknown(data['failures']!, _failuresMeta),
      );
    }
    if (data.containsKey('heart_rate_interval_seen_minutes')) {
      context.handle(
        _heartRateIntervalSeenMinutesMeta,
        heartRateIntervalSeenMinutes.isAcceptableOrUnknown(
          data['heart_rate_interval_seen_minutes']!,
          _heartRateIntervalSeenMinutesMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncRunRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncRunRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      atUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}at_utc_ms'],
      )!,
      outcome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outcome'],
      )!,
      kinds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kinds'],
      )!,
      recordCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}record_count'],
      )!,
      batteryPercent: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}battery_percent'],
      ),
      batteryCharging: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}battery_charging'],
      ),
      failures: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}failures'],
      )!,
      heartRateIntervalSeenMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}heart_rate_interval_seen_minutes'],
      ),
    );
  }

  @override
  $SyncRunsTable createAlias(String alias) {
    return $SyncRunsTable(attachedDatabase, alias);
  }
}

class SyncRunRow extends DataClass implements Insertable<SyncRunRow> {
  final int id;
  final String deviceId;
  final int atUtcMs;
  final String outcome;
  final String kinds;
  final int recordCount;
  final int? batteryPercent;
  final bool? batteryCharging;
  final String failures;
  final int? heartRateIntervalSeenMinutes;
  const SyncRunRow({
    required this.id,
    required this.deviceId,
    required this.atUtcMs,
    required this.outcome,
    required this.kinds,
    required this.recordCount,
    this.batteryPercent,
    this.batteryCharging,
    required this.failures,
    this.heartRateIntervalSeenMinutes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['device_id'] = Variable<String>(deviceId);
    map['at_utc_ms'] = Variable<int>(atUtcMs);
    map['outcome'] = Variable<String>(outcome);
    map['kinds'] = Variable<String>(kinds);
    map['record_count'] = Variable<int>(recordCount);
    if (!nullToAbsent || batteryPercent != null) {
      map['battery_percent'] = Variable<int>(batteryPercent);
    }
    if (!nullToAbsent || batteryCharging != null) {
      map['battery_charging'] = Variable<bool>(batteryCharging);
    }
    map['failures'] = Variable<String>(failures);
    if (!nullToAbsent || heartRateIntervalSeenMinutes != null) {
      map['heart_rate_interval_seen_minutes'] = Variable<int>(
        heartRateIntervalSeenMinutes,
      );
    }
    return map;
  }

  SyncRunsCompanion toCompanion(bool nullToAbsent) {
    return SyncRunsCompanion(
      id: Value(id),
      deviceId: Value(deviceId),
      atUtcMs: Value(atUtcMs),
      outcome: Value(outcome),
      kinds: Value(kinds),
      recordCount: Value(recordCount),
      batteryPercent: batteryPercent == null && nullToAbsent
          ? const Value.absent()
          : Value(batteryPercent),
      batteryCharging: batteryCharging == null && nullToAbsent
          ? const Value.absent()
          : Value(batteryCharging),
      failures: Value(failures),
      heartRateIntervalSeenMinutes:
          heartRateIntervalSeenMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(heartRateIntervalSeenMinutes),
    );
  }

  factory SyncRunRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncRunRow(
      id: serializer.fromJson<int>(json['id']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      atUtcMs: serializer.fromJson<int>(json['atUtcMs']),
      outcome: serializer.fromJson<String>(json['outcome']),
      kinds: serializer.fromJson<String>(json['kinds']),
      recordCount: serializer.fromJson<int>(json['recordCount']),
      batteryPercent: serializer.fromJson<int?>(json['batteryPercent']),
      batteryCharging: serializer.fromJson<bool?>(json['batteryCharging']),
      failures: serializer.fromJson<String>(json['failures']),
      heartRateIntervalSeenMinutes: serializer.fromJson<int?>(
        json['heartRateIntervalSeenMinutes'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'deviceId': serializer.toJson<String>(deviceId),
      'atUtcMs': serializer.toJson<int>(atUtcMs),
      'outcome': serializer.toJson<String>(outcome),
      'kinds': serializer.toJson<String>(kinds),
      'recordCount': serializer.toJson<int>(recordCount),
      'batteryPercent': serializer.toJson<int?>(batteryPercent),
      'batteryCharging': serializer.toJson<bool?>(batteryCharging),
      'failures': serializer.toJson<String>(failures),
      'heartRateIntervalSeenMinutes': serializer.toJson<int?>(
        heartRateIntervalSeenMinutes,
      ),
    };
  }

  SyncRunRow copyWith({
    int? id,
    String? deviceId,
    int? atUtcMs,
    String? outcome,
    String? kinds,
    int? recordCount,
    Value<int?> batteryPercent = const Value.absent(),
    Value<bool?> batteryCharging = const Value.absent(),
    String? failures,
    Value<int?> heartRateIntervalSeenMinutes = const Value.absent(),
  }) => SyncRunRow(
    id: id ?? this.id,
    deviceId: deviceId ?? this.deviceId,
    atUtcMs: atUtcMs ?? this.atUtcMs,
    outcome: outcome ?? this.outcome,
    kinds: kinds ?? this.kinds,
    recordCount: recordCount ?? this.recordCount,
    batteryPercent: batteryPercent.present
        ? batteryPercent.value
        : this.batteryPercent,
    batteryCharging: batteryCharging.present
        ? batteryCharging.value
        : this.batteryCharging,
    failures: failures ?? this.failures,
    heartRateIntervalSeenMinutes: heartRateIntervalSeenMinutes.present
        ? heartRateIntervalSeenMinutes.value
        : this.heartRateIntervalSeenMinutes,
  );
  SyncRunRow copyWithCompanion(SyncRunsCompanion data) {
    return SyncRunRow(
      id: data.id.present ? data.id.value : this.id,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      atUtcMs: data.atUtcMs.present ? data.atUtcMs.value : this.atUtcMs,
      outcome: data.outcome.present ? data.outcome.value : this.outcome,
      kinds: data.kinds.present ? data.kinds.value : this.kinds,
      recordCount: data.recordCount.present
          ? data.recordCount.value
          : this.recordCount,
      batteryPercent: data.batteryPercent.present
          ? data.batteryPercent.value
          : this.batteryPercent,
      batteryCharging: data.batteryCharging.present
          ? data.batteryCharging.value
          : this.batteryCharging,
      failures: data.failures.present ? data.failures.value : this.failures,
      heartRateIntervalSeenMinutes: data.heartRateIntervalSeenMinutes.present
          ? data.heartRateIntervalSeenMinutes.value
          : this.heartRateIntervalSeenMinutes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncRunRow(')
          ..write('id: $id, ')
          ..write('deviceId: $deviceId, ')
          ..write('atUtcMs: $atUtcMs, ')
          ..write('outcome: $outcome, ')
          ..write('kinds: $kinds, ')
          ..write('recordCount: $recordCount, ')
          ..write('batteryPercent: $batteryPercent, ')
          ..write('batteryCharging: $batteryCharging, ')
          ..write('failures: $failures, ')
          ..write('heartRateIntervalSeenMinutes: $heartRateIntervalSeenMinutes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    deviceId,
    atUtcMs,
    outcome,
    kinds,
    recordCount,
    batteryPercent,
    batteryCharging,
    failures,
    heartRateIntervalSeenMinutes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncRunRow &&
          other.id == this.id &&
          other.deviceId == this.deviceId &&
          other.atUtcMs == this.atUtcMs &&
          other.outcome == this.outcome &&
          other.kinds == this.kinds &&
          other.recordCount == this.recordCount &&
          other.batteryPercent == this.batteryPercent &&
          other.batteryCharging == this.batteryCharging &&
          other.failures == this.failures &&
          other.heartRateIntervalSeenMinutes ==
              this.heartRateIntervalSeenMinutes);
}

class SyncRunsCompanion extends UpdateCompanion<SyncRunRow> {
  final Value<int> id;
  final Value<String> deviceId;
  final Value<int> atUtcMs;
  final Value<String> outcome;
  final Value<String> kinds;
  final Value<int> recordCount;
  final Value<int?> batteryPercent;
  final Value<bool?> batteryCharging;
  final Value<String> failures;
  final Value<int?> heartRateIntervalSeenMinutes;
  const SyncRunsCompanion({
    this.id = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.atUtcMs = const Value.absent(),
    this.outcome = const Value.absent(),
    this.kinds = const Value.absent(),
    this.recordCount = const Value.absent(),
    this.batteryPercent = const Value.absent(),
    this.batteryCharging = const Value.absent(),
    this.failures = const Value.absent(),
    this.heartRateIntervalSeenMinutes = const Value.absent(),
  });
  SyncRunsCompanion.insert({
    this.id = const Value.absent(),
    required String deviceId,
    required int atUtcMs,
    required String outcome,
    this.kinds = const Value.absent(),
    this.recordCount = const Value.absent(),
    this.batteryPercent = const Value.absent(),
    this.batteryCharging = const Value.absent(),
    this.failures = const Value.absent(),
    this.heartRateIntervalSeenMinutes = const Value.absent(),
  }) : deviceId = Value(deviceId),
       atUtcMs = Value(atUtcMs),
       outcome = Value(outcome);
  static Insertable<SyncRunRow> custom({
    Expression<int>? id,
    Expression<String>? deviceId,
    Expression<int>? atUtcMs,
    Expression<String>? outcome,
    Expression<String>? kinds,
    Expression<int>? recordCount,
    Expression<int>? batteryPercent,
    Expression<bool>? batteryCharging,
    Expression<String>? failures,
    Expression<int>? heartRateIntervalSeenMinutes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (deviceId != null) 'device_id': deviceId,
      if (atUtcMs != null) 'at_utc_ms': atUtcMs,
      if (outcome != null) 'outcome': outcome,
      if (kinds != null) 'kinds': kinds,
      if (recordCount != null) 'record_count': recordCount,
      if (batteryPercent != null) 'battery_percent': batteryPercent,
      if (batteryCharging != null) 'battery_charging': batteryCharging,
      if (failures != null) 'failures': failures,
      if (heartRateIntervalSeenMinutes != null)
        'heart_rate_interval_seen_minutes': heartRateIntervalSeenMinutes,
    });
  }

  SyncRunsCompanion copyWith({
    Value<int>? id,
    Value<String>? deviceId,
    Value<int>? atUtcMs,
    Value<String>? outcome,
    Value<String>? kinds,
    Value<int>? recordCount,
    Value<int?>? batteryPercent,
    Value<bool?>? batteryCharging,
    Value<String>? failures,
    Value<int?>? heartRateIntervalSeenMinutes,
  }) {
    return SyncRunsCompanion(
      id: id ?? this.id,
      deviceId: deviceId ?? this.deviceId,
      atUtcMs: atUtcMs ?? this.atUtcMs,
      outcome: outcome ?? this.outcome,
      kinds: kinds ?? this.kinds,
      recordCount: recordCount ?? this.recordCount,
      batteryPercent: batteryPercent ?? this.batteryPercent,
      batteryCharging: batteryCharging ?? this.batteryCharging,
      failures: failures ?? this.failures,
      heartRateIntervalSeenMinutes:
          heartRateIntervalSeenMinutes ?? this.heartRateIntervalSeenMinutes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (atUtcMs.present) {
      map['at_utc_ms'] = Variable<int>(atUtcMs.value);
    }
    if (outcome.present) {
      map['outcome'] = Variable<String>(outcome.value);
    }
    if (kinds.present) {
      map['kinds'] = Variable<String>(kinds.value);
    }
    if (recordCount.present) {
      map['record_count'] = Variable<int>(recordCount.value);
    }
    if (batteryPercent.present) {
      map['battery_percent'] = Variable<int>(batteryPercent.value);
    }
    if (batteryCharging.present) {
      map['battery_charging'] = Variable<bool>(batteryCharging.value);
    }
    if (failures.present) {
      map['failures'] = Variable<String>(failures.value);
    }
    if (heartRateIntervalSeenMinutes.present) {
      map['heart_rate_interval_seen_minutes'] = Variable<int>(
        heartRateIntervalSeenMinutes.value,
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncRunsCompanion(')
          ..write('id: $id, ')
          ..write('deviceId: $deviceId, ')
          ..write('atUtcMs: $atUtcMs, ')
          ..write('outcome: $outcome, ')
          ..write('kinds: $kinds, ')
          ..write('recordCount: $recordCount, ')
          ..write('batteryPercent: $batteryPercent, ')
          ..write('batteryCharging: $batteryCharging, ')
          ..write('failures: $failures, ')
          ..write('heartRateIntervalSeenMinutes: $heartRateIntervalSeenMinutes')
          ..write(')'))
        .toString();
  }
}

class $ActivityBucketsTable extends ActivityBuckets
    with TableInfo<$ActivityBucketsTable, ActivityBucketRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ActivityBucketsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES ring_devices (device_id)',
    ),
  );
  static const VerificationMeta _startUtcMsMeta = const VerificationMeta(
    'startUtcMs',
  );
  @override
  late final GeneratedColumn<int> startUtcMs = GeneratedColumn<int>(
    'start_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _offsetMinutesMeta = const VerificationMeta(
    'offsetMinutes',
  );
  @override
  late final GeneratedColumn<int> offsetMinutes = GeneratedColumn<int>(
    'offset_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationSecondsMeta = const VerificationMeta(
    'durationSeconds',
  );
  @override
  late final GeneratedColumn<int> durationSeconds = GeneratedColumn<int>(
    'duration_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stepsMeta = const VerificationMeta('steps');
  @override
  late final GeneratedColumn<int> steps = GeneratedColumn<int>(
    'steps',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _distanceMetersMeta = const VerificationMeta(
    'distanceMeters',
  );
  @override
  late final GeneratedColumn<int> distanceMeters = GeneratedColumn<int>(
    'distance_meters',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _activeKilocaloriesMeta =
      const VerificationMeta('activeKilocalories');
  @override
  late final GeneratedColumn<double> activeKilocalories =
      GeneratedColumn<double>(
        'active_kilocalories',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    deviceId,
    startUtcMs,
    offsetMinutes,
    durationSeconds,
    steps,
    distanceMeters,
    activeKilocalories,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'activity_buckets';
  @override
  VerificationContext validateIntegrity(
    Insertable<ActivityBucketRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('start_utc_ms')) {
      context.handle(
        _startUtcMsMeta,
        startUtcMs.isAcceptableOrUnknown(
          data['start_utc_ms']!,
          _startUtcMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startUtcMsMeta);
    }
    if (data.containsKey('offset_minutes')) {
      context.handle(
        _offsetMinutesMeta,
        offsetMinutes.isAcceptableOrUnknown(
          data['offset_minutes']!,
          _offsetMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_offsetMinutesMeta);
    }
    if (data.containsKey('duration_seconds')) {
      context.handle(
        _durationSecondsMeta,
        durationSeconds.isAcceptableOrUnknown(
          data['duration_seconds']!,
          _durationSecondsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_durationSecondsMeta);
    }
    if (data.containsKey('steps')) {
      context.handle(
        _stepsMeta,
        steps.isAcceptableOrUnknown(data['steps']!, _stepsMeta),
      );
    } else if (isInserting) {
      context.missing(_stepsMeta);
    }
    if (data.containsKey('distance_meters')) {
      context.handle(
        _distanceMetersMeta,
        distanceMeters.isAcceptableOrUnknown(
          data['distance_meters']!,
          _distanceMetersMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_distanceMetersMeta);
    }
    if (data.containsKey('active_kilocalories')) {
      context.handle(
        _activeKilocaloriesMeta,
        activeKilocalories.isAcceptableOrUnknown(
          data['active_kilocalories']!,
          _activeKilocaloriesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_activeKilocaloriesMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {deviceId, startUtcMs};
  @override
  ActivityBucketRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ActivityBucketRow(
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      startUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_utc_ms'],
      )!,
      offsetMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}offset_minutes'],
      )!,
      durationSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_seconds'],
      )!,
      steps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}steps'],
      )!,
      distanceMeters: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}distance_meters'],
      )!,
      activeKilocalories: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}active_kilocalories'],
      )!,
    );
  }

  @override
  $ActivityBucketsTable createAlias(String alias) {
    return $ActivityBucketsTable(attachedDatabase, alias);
  }
}

class ActivityBucketRow extends DataClass
    implements Insertable<ActivityBucketRow> {
  final String deviceId;
  final int startUtcMs;
  final int offsetMinutes;
  final int durationSeconds;
  final int steps;
  final int distanceMeters;
  final double activeKilocalories;
  const ActivityBucketRow({
    required this.deviceId,
    required this.startUtcMs,
    required this.offsetMinutes,
    required this.durationSeconds,
    required this.steps,
    required this.distanceMeters,
    required this.activeKilocalories,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['device_id'] = Variable<String>(deviceId);
    map['start_utc_ms'] = Variable<int>(startUtcMs);
    map['offset_minutes'] = Variable<int>(offsetMinutes);
    map['duration_seconds'] = Variable<int>(durationSeconds);
    map['steps'] = Variable<int>(steps);
    map['distance_meters'] = Variable<int>(distanceMeters);
    map['active_kilocalories'] = Variable<double>(activeKilocalories);
    return map;
  }

  ActivityBucketsCompanion toCompanion(bool nullToAbsent) {
    return ActivityBucketsCompanion(
      deviceId: Value(deviceId),
      startUtcMs: Value(startUtcMs),
      offsetMinutes: Value(offsetMinutes),
      durationSeconds: Value(durationSeconds),
      steps: Value(steps),
      distanceMeters: Value(distanceMeters),
      activeKilocalories: Value(activeKilocalories),
    );
  }

  factory ActivityBucketRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ActivityBucketRow(
      deviceId: serializer.fromJson<String>(json['deviceId']),
      startUtcMs: serializer.fromJson<int>(json['startUtcMs']),
      offsetMinutes: serializer.fromJson<int>(json['offsetMinutes']),
      durationSeconds: serializer.fromJson<int>(json['durationSeconds']),
      steps: serializer.fromJson<int>(json['steps']),
      distanceMeters: serializer.fromJson<int>(json['distanceMeters']),
      activeKilocalories: serializer.fromJson<double>(
        json['activeKilocalories'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'deviceId': serializer.toJson<String>(deviceId),
      'startUtcMs': serializer.toJson<int>(startUtcMs),
      'offsetMinutes': serializer.toJson<int>(offsetMinutes),
      'durationSeconds': serializer.toJson<int>(durationSeconds),
      'steps': serializer.toJson<int>(steps),
      'distanceMeters': serializer.toJson<int>(distanceMeters),
      'activeKilocalories': serializer.toJson<double>(activeKilocalories),
    };
  }

  ActivityBucketRow copyWith({
    String? deviceId,
    int? startUtcMs,
    int? offsetMinutes,
    int? durationSeconds,
    int? steps,
    int? distanceMeters,
    double? activeKilocalories,
  }) => ActivityBucketRow(
    deviceId: deviceId ?? this.deviceId,
    startUtcMs: startUtcMs ?? this.startUtcMs,
    offsetMinutes: offsetMinutes ?? this.offsetMinutes,
    durationSeconds: durationSeconds ?? this.durationSeconds,
    steps: steps ?? this.steps,
    distanceMeters: distanceMeters ?? this.distanceMeters,
    activeKilocalories: activeKilocalories ?? this.activeKilocalories,
  );
  ActivityBucketRow copyWithCompanion(ActivityBucketsCompanion data) {
    return ActivityBucketRow(
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      startUtcMs: data.startUtcMs.present
          ? data.startUtcMs.value
          : this.startUtcMs,
      offsetMinutes: data.offsetMinutes.present
          ? data.offsetMinutes.value
          : this.offsetMinutes,
      durationSeconds: data.durationSeconds.present
          ? data.durationSeconds.value
          : this.durationSeconds,
      steps: data.steps.present ? data.steps.value : this.steps,
      distanceMeters: data.distanceMeters.present
          ? data.distanceMeters.value
          : this.distanceMeters,
      activeKilocalories: data.activeKilocalories.present
          ? data.activeKilocalories.value
          : this.activeKilocalories,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ActivityBucketRow(')
          ..write('deviceId: $deviceId, ')
          ..write('startUtcMs: $startUtcMs, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('steps: $steps, ')
          ..write('distanceMeters: $distanceMeters, ')
          ..write('activeKilocalories: $activeKilocalories')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    deviceId,
    startUtcMs,
    offsetMinutes,
    durationSeconds,
    steps,
    distanceMeters,
    activeKilocalories,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ActivityBucketRow &&
          other.deviceId == this.deviceId &&
          other.startUtcMs == this.startUtcMs &&
          other.offsetMinutes == this.offsetMinutes &&
          other.durationSeconds == this.durationSeconds &&
          other.steps == this.steps &&
          other.distanceMeters == this.distanceMeters &&
          other.activeKilocalories == this.activeKilocalories);
}

class ActivityBucketsCompanion extends UpdateCompanion<ActivityBucketRow> {
  final Value<String> deviceId;
  final Value<int> startUtcMs;
  final Value<int> offsetMinutes;
  final Value<int> durationSeconds;
  final Value<int> steps;
  final Value<int> distanceMeters;
  final Value<double> activeKilocalories;
  final Value<int> rowid;
  const ActivityBucketsCompanion({
    this.deviceId = const Value.absent(),
    this.startUtcMs = const Value.absent(),
    this.offsetMinutes = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.steps = const Value.absent(),
    this.distanceMeters = const Value.absent(),
    this.activeKilocalories = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ActivityBucketsCompanion.insert({
    required String deviceId,
    required int startUtcMs,
    required int offsetMinutes,
    required int durationSeconds,
    required int steps,
    required int distanceMeters,
    required double activeKilocalories,
    this.rowid = const Value.absent(),
  }) : deviceId = Value(deviceId),
       startUtcMs = Value(startUtcMs),
       offsetMinutes = Value(offsetMinutes),
       durationSeconds = Value(durationSeconds),
       steps = Value(steps),
       distanceMeters = Value(distanceMeters),
       activeKilocalories = Value(activeKilocalories);
  static Insertable<ActivityBucketRow> custom({
    Expression<String>? deviceId,
    Expression<int>? startUtcMs,
    Expression<int>? offsetMinutes,
    Expression<int>? durationSeconds,
    Expression<int>? steps,
    Expression<int>? distanceMeters,
    Expression<double>? activeKilocalories,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (deviceId != null) 'device_id': deviceId,
      if (startUtcMs != null) 'start_utc_ms': startUtcMs,
      if (offsetMinutes != null) 'offset_minutes': offsetMinutes,
      if (durationSeconds != null) 'duration_seconds': durationSeconds,
      if (steps != null) 'steps': steps,
      if (distanceMeters != null) 'distance_meters': distanceMeters,
      if (activeKilocalories != null) 'active_kilocalories': activeKilocalories,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ActivityBucketsCompanion copyWith({
    Value<String>? deviceId,
    Value<int>? startUtcMs,
    Value<int>? offsetMinutes,
    Value<int>? durationSeconds,
    Value<int>? steps,
    Value<int>? distanceMeters,
    Value<double>? activeKilocalories,
    Value<int>? rowid,
  }) {
    return ActivityBucketsCompanion(
      deviceId: deviceId ?? this.deviceId,
      startUtcMs: startUtcMs ?? this.startUtcMs,
      offsetMinutes: offsetMinutes ?? this.offsetMinutes,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      steps: steps ?? this.steps,
      distanceMeters: distanceMeters ?? this.distanceMeters,
      activeKilocalories: activeKilocalories ?? this.activeKilocalories,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (startUtcMs.present) {
      map['start_utc_ms'] = Variable<int>(startUtcMs.value);
    }
    if (offsetMinutes.present) {
      map['offset_minutes'] = Variable<int>(offsetMinutes.value);
    }
    if (durationSeconds.present) {
      map['duration_seconds'] = Variable<int>(durationSeconds.value);
    }
    if (steps.present) {
      map['steps'] = Variable<int>(steps.value);
    }
    if (distanceMeters.present) {
      map['distance_meters'] = Variable<int>(distanceMeters.value);
    }
    if (activeKilocalories.present) {
      map['active_kilocalories'] = Variable<double>(activeKilocalories.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ActivityBucketsCompanion(')
          ..write('deviceId: $deviceId, ')
          ..write('startUtcMs: $startUtcMs, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('steps: $steps, ')
          ..write('distanceMeters: $distanceMeters, ')
          ..write('activeKilocalories: $activeKilocalories, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HrSamplesTable extends HrSamples
    with TableInfo<$HrSamplesTable, HrSampleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HrSamplesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES ring_devices (device_id)',
    ),
  );
  static const VerificationMeta _atUtcMsMeta = const VerificationMeta(
    'atUtcMs',
  );
  @override
  late final GeneratedColumn<int> atUtcMs = GeneratedColumn<int>(
    'at_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _offsetMinutesMeta = const VerificationMeta(
    'offsetMinutes',
  );
  @override
  late final GeneratedColumn<int> offsetMinutes = GeneratedColumn<int>(
    'offset_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bpmMeta = const VerificationMeta('bpm');
  @override
  late final GeneratedColumn<int> bpm = GeneratedColumn<int>(
    'bpm',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [deviceId, atUtcMs, offsetMinutes, bpm];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hr_samples';
  @override
  VerificationContext validateIntegrity(
    Insertable<HrSampleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('at_utc_ms')) {
      context.handle(
        _atUtcMsMeta,
        atUtcMs.isAcceptableOrUnknown(data['at_utc_ms']!, _atUtcMsMeta),
      );
    } else if (isInserting) {
      context.missing(_atUtcMsMeta);
    }
    if (data.containsKey('offset_minutes')) {
      context.handle(
        _offsetMinutesMeta,
        offsetMinutes.isAcceptableOrUnknown(
          data['offset_minutes']!,
          _offsetMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_offsetMinutesMeta);
    }
    if (data.containsKey('bpm')) {
      context.handle(
        _bpmMeta,
        bpm.isAcceptableOrUnknown(data['bpm']!, _bpmMeta),
      );
    } else if (isInserting) {
      context.missing(_bpmMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {deviceId, atUtcMs};
  @override
  HrSampleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HrSampleRow(
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      atUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}at_utc_ms'],
      )!,
      offsetMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}offset_minutes'],
      )!,
      bpm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bpm'],
      )!,
    );
  }

  @override
  $HrSamplesTable createAlias(String alias) {
    return $HrSamplesTable(attachedDatabase, alias);
  }
}

class HrSampleRow extends DataClass implements Insertable<HrSampleRow> {
  final String deviceId;
  final int atUtcMs;
  final int offsetMinutes;
  final int bpm;
  const HrSampleRow({
    required this.deviceId,
    required this.atUtcMs,
    required this.offsetMinutes,
    required this.bpm,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['device_id'] = Variable<String>(deviceId);
    map['at_utc_ms'] = Variable<int>(atUtcMs);
    map['offset_minutes'] = Variable<int>(offsetMinutes);
    map['bpm'] = Variable<int>(bpm);
    return map;
  }

  HrSamplesCompanion toCompanion(bool nullToAbsent) {
    return HrSamplesCompanion(
      deviceId: Value(deviceId),
      atUtcMs: Value(atUtcMs),
      offsetMinutes: Value(offsetMinutes),
      bpm: Value(bpm),
    );
  }

  factory HrSampleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HrSampleRow(
      deviceId: serializer.fromJson<String>(json['deviceId']),
      atUtcMs: serializer.fromJson<int>(json['atUtcMs']),
      offsetMinutes: serializer.fromJson<int>(json['offsetMinutes']),
      bpm: serializer.fromJson<int>(json['bpm']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'deviceId': serializer.toJson<String>(deviceId),
      'atUtcMs': serializer.toJson<int>(atUtcMs),
      'offsetMinutes': serializer.toJson<int>(offsetMinutes),
      'bpm': serializer.toJson<int>(bpm),
    };
  }

  HrSampleRow copyWith({
    String? deviceId,
    int? atUtcMs,
    int? offsetMinutes,
    int? bpm,
  }) => HrSampleRow(
    deviceId: deviceId ?? this.deviceId,
    atUtcMs: atUtcMs ?? this.atUtcMs,
    offsetMinutes: offsetMinutes ?? this.offsetMinutes,
    bpm: bpm ?? this.bpm,
  );
  HrSampleRow copyWithCompanion(HrSamplesCompanion data) {
    return HrSampleRow(
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      atUtcMs: data.atUtcMs.present ? data.atUtcMs.value : this.atUtcMs,
      offsetMinutes: data.offsetMinutes.present
          ? data.offsetMinutes.value
          : this.offsetMinutes,
      bpm: data.bpm.present ? data.bpm.value : this.bpm,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HrSampleRow(')
          ..write('deviceId: $deviceId, ')
          ..write('atUtcMs: $atUtcMs, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('bpm: $bpm')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(deviceId, atUtcMs, offsetMinutes, bpm);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HrSampleRow &&
          other.deviceId == this.deviceId &&
          other.atUtcMs == this.atUtcMs &&
          other.offsetMinutes == this.offsetMinutes &&
          other.bpm == this.bpm);
}

class HrSamplesCompanion extends UpdateCompanion<HrSampleRow> {
  final Value<String> deviceId;
  final Value<int> atUtcMs;
  final Value<int> offsetMinutes;
  final Value<int> bpm;
  final Value<int> rowid;
  const HrSamplesCompanion({
    this.deviceId = const Value.absent(),
    this.atUtcMs = const Value.absent(),
    this.offsetMinutes = const Value.absent(),
    this.bpm = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HrSamplesCompanion.insert({
    required String deviceId,
    required int atUtcMs,
    required int offsetMinutes,
    required int bpm,
    this.rowid = const Value.absent(),
  }) : deviceId = Value(deviceId),
       atUtcMs = Value(atUtcMs),
       offsetMinutes = Value(offsetMinutes),
       bpm = Value(bpm);
  static Insertable<HrSampleRow> custom({
    Expression<String>? deviceId,
    Expression<int>? atUtcMs,
    Expression<int>? offsetMinutes,
    Expression<int>? bpm,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (deviceId != null) 'device_id': deviceId,
      if (atUtcMs != null) 'at_utc_ms': atUtcMs,
      if (offsetMinutes != null) 'offset_minutes': offsetMinutes,
      if (bpm != null) 'bpm': bpm,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HrSamplesCompanion copyWith({
    Value<String>? deviceId,
    Value<int>? atUtcMs,
    Value<int>? offsetMinutes,
    Value<int>? bpm,
    Value<int>? rowid,
  }) {
    return HrSamplesCompanion(
      deviceId: deviceId ?? this.deviceId,
      atUtcMs: atUtcMs ?? this.atUtcMs,
      offsetMinutes: offsetMinutes ?? this.offsetMinutes,
      bpm: bpm ?? this.bpm,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (atUtcMs.present) {
      map['at_utc_ms'] = Variable<int>(atUtcMs.value);
    }
    if (offsetMinutes.present) {
      map['offset_minutes'] = Variable<int>(offsetMinutes.value);
    }
    if (bpm.present) {
      map['bpm'] = Variable<int>(bpm.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HrSamplesCompanion(')
          ..write('deviceId: $deviceId, ')
          ..write('atUtcMs: $atUtcMs, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('bpm: $bpm, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $Spo2SamplesTable extends Spo2Samples
    with TableInfo<$Spo2SamplesTable, Spo2SampleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $Spo2SamplesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES ring_devices (device_id)',
    ),
  );
  static const VerificationMeta _atUtcMsMeta = const VerificationMeta(
    'atUtcMs',
  );
  @override
  late final GeneratedColumn<int> atUtcMs = GeneratedColumn<int>(
    'at_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _offsetMinutesMeta = const VerificationMeta(
    'offsetMinutes',
  );
  @override
  late final GeneratedColumn<int> offsetMinutes = GeneratedColumn<int>(
    'offset_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _percentMeta = const VerificationMeta(
    'percent',
  );
  @override
  late final GeneratedColumn<int> percent = GeneratedColumn<int>(
    'percent',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    deviceId,
    atUtcMs,
    offsetMinutes,
    percent,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'spo2_samples';
  @override
  VerificationContext validateIntegrity(
    Insertable<Spo2SampleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('at_utc_ms')) {
      context.handle(
        _atUtcMsMeta,
        atUtcMs.isAcceptableOrUnknown(data['at_utc_ms']!, _atUtcMsMeta),
      );
    } else if (isInserting) {
      context.missing(_atUtcMsMeta);
    }
    if (data.containsKey('offset_minutes')) {
      context.handle(
        _offsetMinutesMeta,
        offsetMinutes.isAcceptableOrUnknown(
          data['offset_minutes']!,
          _offsetMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_offsetMinutesMeta);
    }
    if (data.containsKey('percent')) {
      context.handle(
        _percentMeta,
        percent.isAcceptableOrUnknown(data['percent']!, _percentMeta),
      );
    } else if (isInserting) {
      context.missing(_percentMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {deviceId, atUtcMs};
  @override
  Spo2SampleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Spo2SampleRow(
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      atUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}at_utc_ms'],
      )!,
      offsetMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}offset_minutes'],
      )!,
      percent: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}percent'],
      )!,
    );
  }

  @override
  $Spo2SamplesTable createAlias(String alias) {
    return $Spo2SamplesTable(attachedDatabase, alias);
  }
}

class Spo2SampleRow extends DataClass implements Insertable<Spo2SampleRow> {
  final String deviceId;
  final int atUtcMs;
  final int offsetMinutes;
  final int percent;
  const Spo2SampleRow({
    required this.deviceId,
    required this.atUtcMs,
    required this.offsetMinutes,
    required this.percent,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['device_id'] = Variable<String>(deviceId);
    map['at_utc_ms'] = Variable<int>(atUtcMs);
    map['offset_minutes'] = Variable<int>(offsetMinutes);
    map['percent'] = Variable<int>(percent);
    return map;
  }

  Spo2SamplesCompanion toCompanion(bool nullToAbsent) {
    return Spo2SamplesCompanion(
      deviceId: Value(deviceId),
      atUtcMs: Value(atUtcMs),
      offsetMinutes: Value(offsetMinutes),
      percent: Value(percent),
    );
  }

  factory Spo2SampleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Spo2SampleRow(
      deviceId: serializer.fromJson<String>(json['deviceId']),
      atUtcMs: serializer.fromJson<int>(json['atUtcMs']),
      offsetMinutes: serializer.fromJson<int>(json['offsetMinutes']),
      percent: serializer.fromJson<int>(json['percent']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'deviceId': serializer.toJson<String>(deviceId),
      'atUtcMs': serializer.toJson<int>(atUtcMs),
      'offsetMinutes': serializer.toJson<int>(offsetMinutes),
      'percent': serializer.toJson<int>(percent),
    };
  }

  Spo2SampleRow copyWith({
    String? deviceId,
    int? atUtcMs,
    int? offsetMinutes,
    int? percent,
  }) => Spo2SampleRow(
    deviceId: deviceId ?? this.deviceId,
    atUtcMs: atUtcMs ?? this.atUtcMs,
    offsetMinutes: offsetMinutes ?? this.offsetMinutes,
    percent: percent ?? this.percent,
  );
  Spo2SampleRow copyWithCompanion(Spo2SamplesCompanion data) {
    return Spo2SampleRow(
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      atUtcMs: data.atUtcMs.present ? data.atUtcMs.value : this.atUtcMs,
      offsetMinutes: data.offsetMinutes.present
          ? data.offsetMinutes.value
          : this.offsetMinutes,
      percent: data.percent.present ? data.percent.value : this.percent,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Spo2SampleRow(')
          ..write('deviceId: $deviceId, ')
          ..write('atUtcMs: $atUtcMs, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('percent: $percent')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(deviceId, atUtcMs, offsetMinutes, percent);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Spo2SampleRow &&
          other.deviceId == this.deviceId &&
          other.atUtcMs == this.atUtcMs &&
          other.offsetMinutes == this.offsetMinutes &&
          other.percent == this.percent);
}

class Spo2SamplesCompanion extends UpdateCompanion<Spo2SampleRow> {
  final Value<String> deviceId;
  final Value<int> atUtcMs;
  final Value<int> offsetMinutes;
  final Value<int> percent;
  final Value<int> rowid;
  const Spo2SamplesCompanion({
    this.deviceId = const Value.absent(),
    this.atUtcMs = const Value.absent(),
    this.offsetMinutes = const Value.absent(),
    this.percent = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  Spo2SamplesCompanion.insert({
    required String deviceId,
    required int atUtcMs,
    required int offsetMinutes,
    required int percent,
    this.rowid = const Value.absent(),
  }) : deviceId = Value(deviceId),
       atUtcMs = Value(atUtcMs),
       offsetMinutes = Value(offsetMinutes),
       percent = Value(percent);
  static Insertable<Spo2SampleRow> custom({
    Expression<String>? deviceId,
    Expression<int>? atUtcMs,
    Expression<int>? offsetMinutes,
    Expression<int>? percent,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (deviceId != null) 'device_id': deviceId,
      if (atUtcMs != null) 'at_utc_ms': atUtcMs,
      if (offsetMinutes != null) 'offset_minutes': offsetMinutes,
      if (percent != null) 'percent': percent,
      if (rowid != null) 'rowid': rowid,
    });
  }

  Spo2SamplesCompanion copyWith({
    Value<String>? deviceId,
    Value<int>? atUtcMs,
    Value<int>? offsetMinutes,
    Value<int>? percent,
    Value<int>? rowid,
  }) {
    return Spo2SamplesCompanion(
      deviceId: deviceId ?? this.deviceId,
      atUtcMs: atUtcMs ?? this.atUtcMs,
      offsetMinutes: offsetMinutes ?? this.offsetMinutes,
      percent: percent ?? this.percent,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (atUtcMs.present) {
      map['at_utc_ms'] = Variable<int>(atUtcMs.value);
    }
    if (offsetMinutes.present) {
      map['offset_minutes'] = Variable<int>(offsetMinutes.value);
    }
    if (percent.present) {
      map['percent'] = Variable<int>(percent.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('Spo2SamplesCompanion(')
          ..write('deviceId: $deviceId, ')
          ..write('atUtcMs: $atUtcMs, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('percent: $percent, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StressSamplesTable extends StressSamples
    with TableInfo<$StressSamplesTable, StressSampleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StressSamplesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES ring_devices (device_id)',
    ),
  );
  static const VerificationMeta _atUtcMsMeta = const VerificationMeta(
    'atUtcMs',
  );
  @override
  late final GeneratedColumn<int> atUtcMs = GeneratedColumn<int>(
    'at_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _offsetMinutesMeta = const VerificationMeta(
    'offsetMinutes',
  );
  @override
  late final GeneratedColumn<int> offsetMinutes = GeneratedColumn<int>(
    'offset_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  @override
  late final GeneratedColumn<int> level = GeneratedColumn<int>(
    'level',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    deviceId,
    atUtcMs,
    offsetMinutes,
    level,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'stress_samples';
  @override
  VerificationContext validateIntegrity(
    Insertable<StressSampleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('at_utc_ms')) {
      context.handle(
        _atUtcMsMeta,
        atUtcMs.isAcceptableOrUnknown(data['at_utc_ms']!, _atUtcMsMeta),
      );
    } else if (isInserting) {
      context.missing(_atUtcMsMeta);
    }
    if (data.containsKey('offset_minutes')) {
      context.handle(
        _offsetMinutesMeta,
        offsetMinutes.isAcceptableOrUnknown(
          data['offset_minutes']!,
          _offsetMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_offsetMinutesMeta);
    }
    if (data.containsKey('level')) {
      context.handle(
        _levelMeta,
        level.isAcceptableOrUnknown(data['level']!, _levelMeta),
      );
    } else if (isInserting) {
      context.missing(_levelMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {deviceId, atUtcMs};
  @override
  StressSampleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StressSampleRow(
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      atUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}at_utc_ms'],
      )!,
      offsetMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}offset_minutes'],
      )!,
      level: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}level'],
      )!,
    );
  }

  @override
  $StressSamplesTable createAlias(String alias) {
    return $StressSamplesTable(attachedDatabase, alias);
  }
}

class StressSampleRow extends DataClass implements Insertable<StressSampleRow> {
  final String deviceId;
  final int atUtcMs;
  final int offsetMinutes;
  final int level;
  const StressSampleRow({
    required this.deviceId,
    required this.atUtcMs,
    required this.offsetMinutes,
    required this.level,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['device_id'] = Variable<String>(deviceId);
    map['at_utc_ms'] = Variable<int>(atUtcMs);
    map['offset_minutes'] = Variable<int>(offsetMinutes);
    map['level'] = Variable<int>(level);
    return map;
  }

  StressSamplesCompanion toCompanion(bool nullToAbsent) {
    return StressSamplesCompanion(
      deviceId: Value(deviceId),
      atUtcMs: Value(atUtcMs),
      offsetMinutes: Value(offsetMinutes),
      level: Value(level),
    );
  }

  factory StressSampleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StressSampleRow(
      deviceId: serializer.fromJson<String>(json['deviceId']),
      atUtcMs: serializer.fromJson<int>(json['atUtcMs']),
      offsetMinutes: serializer.fromJson<int>(json['offsetMinutes']),
      level: serializer.fromJson<int>(json['level']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'deviceId': serializer.toJson<String>(deviceId),
      'atUtcMs': serializer.toJson<int>(atUtcMs),
      'offsetMinutes': serializer.toJson<int>(offsetMinutes),
      'level': serializer.toJson<int>(level),
    };
  }

  StressSampleRow copyWith({
    String? deviceId,
    int? atUtcMs,
    int? offsetMinutes,
    int? level,
  }) => StressSampleRow(
    deviceId: deviceId ?? this.deviceId,
    atUtcMs: atUtcMs ?? this.atUtcMs,
    offsetMinutes: offsetMinutes ?? this.offsetMinutes,
    level: level ?? this.level,
  );
  StressSampleRow copyWithCompanion(StressSamplesCompanion data) {
    return StressSampleRow(
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      atUtcMs: data.atUtcMs.present ? data.atUtcMs.value : this.atUtcMs,
      offsetMinutes: data.offsetMinutes.present
          ? data.offsetMinutes.value
          : this.offsetMinutes,
      level: data.level.present ? data.level.value : this.level,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StressSampleRow(')
          ..write('deviceId: $deviceId, ')
          ..write('atUtcMs: $atUtcMs, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('level: $level')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(deviceId, atUtcMs, offsetMinutes, level);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StressSampleRow &&
          other.deviceId == this.deviceId &&
          other.atUtcMs == this.atUtcMs &&
          other.offsetMinutes == this.offsetMinutes &&
          other.level == this.level);
}

class StressSamplesCompanion extends UpdateCompanion<StressSampleRow> {
  final Value<String> deviceId;
  final Value<int> atUtcMs;
  final Value<int> offsetMinutes;
  final Value<int> level;
  final Value<int> rowid;
  const StressSamplesCompanion({
    this.deviceId = const Value.absent(),
    this.atUtcMs = const Value.absent(),
    this.offsetMinutes = const Value.absent(),
    this.level = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StressSamplesCompanion.insert({
    required String deviceId,
    required int atUtcMs,
    required int offsetMinutes,
    required int level,
    this.rowid = const Value.absent(),
  }) : deviceId = Value(deviceId),
       atUtcMs = Value(atUtcMs),
       offsetMinutes = Value(offsetMinutes),
       level = Value(level);
  static Insertable<StressSampleRow> custom({
    Expression<String>? deviceId,
    Expression<int>? atUtcMs,
    Expression<int>? offsetMinutes,
    Expression<int>? level,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (deviceId != null) 'device_id': deviceId,
      if (atUtcMs != null) 'at_utc_ms': atUtcMs,
      if (offsetMinutes != null) 'offset_minutes': offsetMinutes,
      if (level != null) 'level': level,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StressSamplesCompanion copyWith({
    Value<String>? deviceId,
    Value<int>? atUtcMs,
    Value<int>? offsetMinutes,
    Value<int>? level,
    Value<int>? rowid,
  }) {
    return StressSamplesCompanion(
      deviceId: deviceId ?? this.deviceId,
      atUtcMs: atUtcMs ?? this.atUtcMs,
      offsetMinutes: offsetMinutes ?? this.offsetMinutes,
      level: level ?? this.level,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (atUtcMs.present) {
      map['at_utc_ms'] = Variable<int>(atUtcMs.value);
    }
    if (offsetMinutes.present) {
      map['offset_minutes'] = Variable<int>(offsetMinutes.value);
    }
    if (level.present) {
      map['level'] = Variable<int>(level.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StressSamplesCompanion(')
          ..write('deviceId: $deviceId, ')
          ..write('atUtcMs: $atUtcMs, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('level: $level, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HrvSamplesTable extends HrvSamples
    with TableInfo<$HrvSamplesTable, HrvSampleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HrvSamplesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES ring_devices (device_id)',
    ),
  );
  static const VerificationMeta _atUtcMsMeta = const VerificationMeta(
    'atUtcMs',
  );
  @override
  late final GeneratedColumn<int> atUtcMs = GeneratedColumn<int>(
    'at_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _offsetMinutesMeta = const VerificationMeta(
    'offsetMinutes',
  );
  @override
  late final GeneratedColumn<int> offsetMinutes = GeneratedColumn<int>(
    'offset_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _millisecondsMeta = const VerificationMeta(
    'milliseconds',
  );
  @override
  late final GeneratedColumn<int> milliseconds = GeneratedColumn<int>(
    'milliseconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    deviceId,
    atUtcMs,
    offsetMinutes,
    milliseconds,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hrv_samples';
  @override
  VerificationContext validateIntegrity(
    Insertable<HrvSampleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('at_utc_ms')) {
      context.handle(
        _atUtcMsMeta,
        atUtcMs.isAcceptableOrUnknown(data['at_utc_ms']!, _atUtcMsMeta),
      );
    } else if (isInserting) {
      context.missing(_atUtcMsMeta);
    }
    if (data.containsKey('offset_minutes')) {
      context.handle(
        _offsetMinutesMeta,
        offsetMinutes.isAcceptableOrUnknown(
          data['offset_minutes']!,
          _offsetMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_offsetMinutesMeta);
    }
    if (data.containsKey('milliseconds')) {
      context.handle(
        _millisecondsMeta,
        milliseconds.isAcceptableOrUnknown(
          data['milliseconds']!,
          _millisecondsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_millisecondsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {deviceId, atUtcMs};
  @override
  HrvSampleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HrvSampleRow(
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      atUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}at_utc_ms'],
      )!,
      offsetMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}offset_minutes'],
      )!,
      milliseconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}milliseconds'],
      )!,
    );
  }

  @override
  $HrvSamplesTable createAlias(String alias) {
    return $HrvSamplesTable(attachedDatabase, alias);
  }
}

class HrvSampleRow extends DataClass implements Insertable<HrvSampleRow> {
  final String deviceId;
  final int atUtcMs;
  final int offsetMinutes;
  final int milliseconds;
  const HrvSampleRow({
    required this.deviceId,
    required this.atUtcMs,
    required this.offsetMinutes,
    required this.milliseconds,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['device_id'] = Variable<String>(deviceId);
    map['at_utc_ms'] = Variable<int>(atUtcMs);
    map['offset_minutes'] = Variable<int>(offsetMinutes);
    map['milliseconds'] = Variable<int>(milliseconds);
    return map;
  }

  HrvSamplesCompanion toCompanion(bool nullToAbsent) {
    return HrvSamplesCompanion(
      deviceId: Value(deviceId),
      atUtcMs: Value(atUtcMs),
      offsetMinutes: Value(offsetMinutes),
      milliseconds: Value(milliseconds),
    );
  }

  factory HrvSampleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HrvSampleRow(
      deviceId: serializer.fromJson<String>(json['deviceId']),
      atUtcMs: serializer.fromJson<int>(json['atUtcMs']),
      offsetMinutes: serializer.fromJson<int>(json['offsetMinutes']),
      milliseconds: serializer.fromJson<int>(json['milliseconds']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'deviceId': serializer.toJson<String>(deviceId),
      'atUtcMs': serializer.toJson<int>(atUtcMs),
      'offsetMinutes': serializer.toJson<int>(offsetMinutes),
      'milliseconds': serializer.toJson<int>(milliseconds),
    };
  }

  HrvSampleRow copyWith({
    String? deviceId,
    int? atUtcMs,
    int? offsetMinutes,
    int? milliseconds,
  }) => HrvSampleRow(
    deviceId: deviceId ?? this.deviceId,
    atUtcMs: atUtcMs ?? this.atUtcMs,
    offsetMinutes: offsetMinutes ?? this.offsetMinutes,
    milliseconds: milliseconds ?? this.milliseconds,
  );
  HrvSampleRow copyWithCompanion(HrvSamplesCompanion data) {
    return HrvSampleRow(
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      atUtcMs: data.atUtcMs.present ? data.atUtcMs.value : this.atUtcMs,
      offsetMinutes: data.offsetMinutes.present
          ? data.offsetMinutes.value
          : this.offsetMinutes,
      milliseconds: data.milliseconds.present
          ? data.milliseconds.value
          : this.milliseconds,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HrvSampleRow(')
          ..write('deviceId: $deviceId, ')
          ..write('atUtcMs: $atUtcMs, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('milliseconds: $milliseconds')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(deviceId, atUtcMs, offsetMinutes, milliseconds);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HrvSampleRow &&
          other.deviceId == this.deviceId &&
          other.atUtcMs == this.atUtcMs &&
          other.offsetMinutes == this.offsetMinutes &&
          other.milliseconds == this.milliseconds);
}

class HrvSamplesCompanion extends UpdateCompanion<HrvSampleRow> {
  final Value<String> deviceId;
  final Value<int> atUtcMs;
  final Value<int> offsetMinutes;
  final Value<int> milliseconds;
  final Value<int> rowid;
  const HrvSamplesCompanion({
    this.deviceId = const Value.absent(),
    this.atUtcMs = const Value.absent(),
    this.offsetMinutes = const Value.absent(),
    this.milliseconds = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HrvSamplesCompanion.insert({
    required String deviceId,
    required int atUtcMs,
    required int offsetMinutes,
    required int milliseconds,
    this.rowid = const Value.absent(),
  }) : deviceId = Value(deviceId),
       atUtcMs = Value(atUtcMs),
       offsetMinutes = Value(offsetMinutes),
       milliseconds = Value(milliseconds);
  static Insertable<HrvSampleRow> custom({
    Expression<String>? deviceId,
    Expression<int>? atUtcMs,
    Expression<int>? offsetMinutes,
    Expression<int>? milliseconds,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (deviceId != null) 'device_id': deviceId,
      if (atUtcMs != null) 'at_utc_ms': atUtcMs,
      if (offsetMinutes != null) 'offset_minutes': offsetMinutes,
      if (milliseconds != null) 'milliseconds': milliseconds,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HrvSamplesCompanion copyWith({
    Value<String>? deviceId,
    Value<int>? atUtcMs,
    Value<int>? offsetMinutes,
    Value<int>? milliseconds,
    Value<int>? rowid,
  }) {
    return HrvSamplesCompanion(
      deviceId: deviceId ?? this.deviceId,
      atUtcMs: atUtcMs ?? this.atUtcMs,
      offsetMinutes: offsetMinutes ?? this.offsetMinutes,
      milliseconds: milliseconds ?? this.milliseconds,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (atUtcMs.present) {
      map['at_utc_ms'] = Variable<int>(atUtcMs.value);
    }
    if (offsetMinutes.present) {
      map['offset_minutes'] = Variable<int>(offsetMinutes.value);
    }
    if (milliseconds.present) {
      map['milliseconds'] = Variable<int>(milliseconds.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HrvSamplesCompanion(')
          ..write('deviceId: $deviceId, ')
          ..write('atUtcMs: $atUtcMs, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('milliseconds: $milliseconds, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SleepSessionsTable extends SleepSessions
    with TableInfo<$SleepSessionsTable, SleepSessionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SleepSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES ring_devices (device_id)',
    ),
  );
  static const VerificationMeta _startUtcMsMeta = const VerificationMeta(
    'startUtcMs',
  );
  @override
  late final GeneratedColumn<int> startUtcMs = GeneratedColumn<int>(
    'start_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endUtcMsMeta = const VerificationMeta(
    'endUtcMs',
  );
  @override
  late final GeneratedColumn<int> endUtcMs = GeneratedColumn<int>(
    'end_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _offsetMinutesMeta = const VerificationMeta(
    'offsetMinutes',
  );
  @override
  late final GeneratedColumn<int> offsetMinutes = GeneratedColumn<int>(
    'offset_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    deviceId,
    startUtcMs,
    endUtcMs,
    offsetMinutes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sleep_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<SleepSessionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('start_utc_ms')) {
      context.handle(
        _startUtcMsMeta,
        startUtcMs.isAcceptableOrUnknown(
          data['start_utc_ms']!,
          _startUtcMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startUtcMsMeta);
    }
    if (data.containsKey('end_utc_ms')) {
      context.handle(
        _endUtcMsMeta,
        endUtcMs.isAcceptableOrUnknown(data['end_utc_ms']!, _endUtcMsMeta),
      );
    } else if (isInserting) {
      context.missing(_endUtcMsMeta);
    }
    if (data.containsKey('offset_minutes')) {
      context.handle(
        _offsetMinutesMeta,
        offsetMinutes.isAcceptableOrUnknown(
          data['offset_minutes']!,
          _offsetMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_offsetMinutesMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {deviceId, startUtcMs};
  @override
  SleepSessionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SleepSessionRow(
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      startUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_utc_ms'],
      )!,
      endUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_utc_ms'],
      )!,
      offsetMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}offset_minutes'],
      )!,
    );
  }

  @override
  $SleepSessionsTable createAlias(String alias) {
    return $SleepSessionsTable(attachedDatabase, alias);
  }
}

class SleepSessionRow extends DataClass implements Insertable<SleepSessionRow> {
  final String deviceId;
  final int startUtcMs;
  final int endUtcMs;
  final int offsetMinutes;
  const SleepSessionRow({
    required this.deviceId,
    required this.startUtcMs,
    required this.endUtcMs,
    required this.offsetMinutes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['device_id'] = Variable<String>(deviceId);
    map['start_utc_ms'] = Variable<int>(startUtcMs);
    map['end_utc_ms'] = Variable<int>(endUtcMs);
    map['offset_minutes'] = Variable<int>(offsetMinutes);
    return map;
  }

  SleepSessionsCompanion toCompanion(bool nullToAbsent) {
    return SleepSessionsCompanion(
      deviceId: Value(deviceId),
      startUtcMs: Value(startUtcMs),
      endUtcMs: Value(endUtcMs),
      offsetMinutes: Value(offsetMinutes),
    );
  }

  factory SleepSessionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SleepSessionRow(
      deviceId: serializer.fromJson<String>(json['deviceId']),
      startUtcMs: serializer.fromJson<int>(json['startUtcMs']),
      endUtcMs: serializer.fromJson<int>(json['endUtcMs']),
      offsetMinutes: serializer.fromJson<int>(json['offsetMinutes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'deviceId': serializer.toJson<String>(deviceId),
      'startUtcMs': serializer.toJson<int>(startUtcMs),
      'endUtcMs': serializer.toJson<int>(endUtcMs),
      'offsetMinutes': serializer.toJson<int>(offsetMinutes),
    };
  }

  SleepSessionRow copyWith({
    String? deviceId,
    int? startUtcMs,
    int? endUtcMs,
    int? offsetMinutes,
  }) => SleepSessionRow(
    deviceId: deviceId ?? this.deviceId,
    startUtcMs: startUtcMs ?? this.startUtcMs,
    endUtcMs: endUtcMs ?? this.endUtcMs,
    offsetMinutes: offsetMinutes ?? this.offsetMinutes,
  );
  SleepSessionRow copyWithCompanion(SleepSessionsCompanion data) {
    return SleepSessionRow(
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      startUtcMs: data.startUtcMs.present
          ? data.startUtcMs.value
          : this.startUtcMs,
      endUtcMs: data.endUtcMs.present ? data.endUtcMs.value : this.endUtcMs,
      offsetMinutes: data.offsetMinutes.present
          ? data.offsetMinutes.value
          : this.offsetMinutes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SleepSessionRow(')
          ..write('deviceId: $deviceId, ')
          ..write('startUtcMs: $startUtcMs, ')
          ..write('endUtcMs: $endUtcMs, ')
          ..write('offsetMinutes: $offsetMinutes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(deviceId, startUtcMs, endUtcMs, offsetMinutes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SleepSessionRow &&
          other.deviceId == this.deviceId &&
          other.startUtcMs == this.startUtcMs &&
          other.endUtcMs == this.endUtcMs &&
          other.offsetMinutes == this.offsetMinutes);
}

class SleepSessionsCompanion extends UpdateCompanion<SleepSessionRow> {
  final Value<String> deviceId;
  final Value<int> startUtcMs;
  final Value<int> endUtcMs;
  final Value<int> offsetMinutes;
  final Value<int> rowid;
  const SleepSessionsCompanion({
    this.deviceId = const Value.absent(),
    this.startUtcMs = const Value.absent(),
    this.endUtcMs = const Value.absent(),
    this.offsetMinutes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SleepSessionsCompanion.insert({
    required String deviceId,
    required int startUtcMs,
    required int endUtcMs,
    required int offsetMinutes,
    this.rowid = const Value.absent(),
  }) : deviceId = Value(deviceId),
       startUtcMs = Value(startUtcMs),
       endUtcMs = Value(endUtcMs),
       offsetMinutes = Value(offsetMinutes);
  static Insertable<SleepSessionRow> custom({
    Expression<String>? deviceId,
    Expression<int>? startUtcMs,
    Expression<int>? endUtcMs,
    Expression<int>? offsetMinutes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (deviceId != null) 'device_id': deviceId,
      if (startUtcMs != null) 'start_utc_ms': startUtcMs,
      if (endUtcMs != null) 'end_utc_ms': endUtcMs,
      if (offsetMinutes != null) 'offset_minutes': offsetMinutes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SleepSessionsCompanion copyWith({
    Value<String>? deviceId,
    Value<int>? startUtcMs,
    Value<int>? endUtcMs,
    Value<int>? offsetMinutes,
    Value<int>? rowid,
  }) {
    return SleepSessionsCompanion(
      deviceId: deviceId ?? this.deviceId,
      startUtcMs: startUtcMs ?? this.startUtcMs,
      endUtcMs: endUtcMs ?? this.endUtcMs,
      offsetMinutes: offsetMinutes ?? this.offsetMinutes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (startUtcMs.present) {
      map['start_utc_ms'] = Variable<int>(startUtcMs.value);
    }
    if (endUtcMs.present) {
      map['end_utc_ms'] = Variable<int>(endUtcMs.value);
    }
    if (offsetMinutes.present) {
      map['offset_minutes'] = Variable<int>(offsetMinutes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SleepSessionsCompanion(')
          ..write('deviceId: $deviceId, ')
          ..write('startUtcMs: $startUtcMs, ')
          ..write('endUtcMs: $endUtcMs, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SleepSegmentsTable extends SleepSegments
    with TableInfo<$SleepSegmentsTable, SleepSegmentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SleepSegmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES ring_devices (device_id)',
    ),
  );
  static const VerificationMeta _startUtcMsMeta = const VerificationMeta(
    'startUtcMs',
  );
  @override
  late final GeneratedColumn<int> startUtcMs = GeneratedColumn<int>(
    'start_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endUtcMsMeta = const VerificationMeta(
    'endUtcMs',
  );
  @override
  late final GeneratedColumn<int> endUtcMs = GeneratedColumn<int>(
    'end_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _offsetMinutesMeta = const VerificationMeta(
    'offsetMinutes',
  );
  @override
  late final GeneratedColumn<int> offsetMinutes = GeneratedColumn<int>(
    'offset_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<SleepStage, String> stage =
      GeneratedColumn<String>(
        'stage',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<SleepStage>($SleepSegmentsTable.$converterstage);
  static const VerificationMeta _sessionStartUtcMsMeta = const VerificationMeta(
    'sessionStartUtcMs',
  );
  @override
  late final GeneratedColumn<int> sessionStartUtcMs = GeneratedColumn<int>(
    'session_start_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    deviceId,
    startUtcMs,
    endUtcMs,
    offsetMinutes,
    stage,
    sessionStartUtcMs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sleep_segments';
  @override
  VerificationContext validateIntegrity(
    Insertable<SleepSegmentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('start_utc_ms')) {
      context.handle(
        _startUtcMsMeta,
        startUtcMs.isAcceptableOrUnknown(
          data['start_utc_ms']!,
          _startUtcMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startUtcMsMeta);
    }
    if (data.containsKey('end_utc_ms')) {
      context.handle(
        _endUtcMsMeta,
        endUtcMs.isAcceptableOrUnknown(data['end_utc_ms']!, _endUtcMsMeta),
      );
    } else if (isInserting) {
      context.missing(_endUtcMsMeta);
    }
    if (data.containsKey('offset_minutes')) {
      context.handle(
        _offsetMinutesMeta,
        offsetMinutes.isAcceptableOrUnknown(
          data['offset_minutes']!,
          _offsetMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_offsetMinutesMeta);
    }
    if (data.containsKey('session_start_utc_ms')) {
      context.handle(
        _sessionStartUtcMsMeta,
        sessionStartUtcMs.isAcceptableOrUnknown(
          data['session_start_utc_ms']!,
          _sessionStartUtcMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sessionStartUtcMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {deviceId, startUtcMs};
  @override
  SleepSegmentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SleepSegmentRow(
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      startUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_utc_ms'],
      )!,
      endUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_utc_ms'],
      )!,
      offsetMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}offset_minutes'],
      )!,
      stage: $SleepSegmentsTable.$converterstage.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}stage'],
        )!,
      ),
      sessionStartUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}session_start_utc_ms'],
      )!,
    );
  }

  @override
  $SleepSegmentsTable createAlias(String alias) {
    return $SleepSegmentsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<SleepStage, String, String> $converterstage =
      const EnumNameConverter<SleepStage>(SleepStage.values);
}

class SleepSegmentRow extends DataClass implements Insertable<SleepSegmentRow> {
  final String deviceId;
  final int startUtcMs;
  final int endUtcMs;
  final int offsetMinutes;
  final SleepStage stage;
  final int sessionStartUtcMs;
  const SleepSegmentRow({
    required this.deviceId,
    required this.startUtcMs,
    required this.endUtcMs,
    required this.offsetMinutes,
    required this.stage,
    required this.sessionStartUtcMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['device_id'] = Variable<String>(deviceId);
    map['start_utc_ms'] = Variable<int>(startUtcMs);
    map['end_utc_ms'] = Variable<int>(endUtcMs);
    map['offset_minutes'] = Variable<int>(offsetMinutes);
    {
      map['stage'] = Variable<String>(
        $SleepSegmentsTable.$converterstage.toSql(stage),
      );
    }
    map['session_start_utc_ms'] = Variable<int>(sessionStartUtcMs);
    return map;
  }

  SleepSegmentsCompanion toCompanion(bool nullToAbsent) {
    return SleepSegmentsCompanion(
      deviceId: Value(deviceId),
      startUtcMs: Value(startUtcMs),
      endUtcMs: Value(endUtcMs),
      offsetMinutes: Value(offsetMinutes),
      stage: Value(stage),
      sessionStartUtcMs: Value(sessionStartUtcMs),
    );
  }

  factory SleepSegmentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SleepSegmentRow(
      deviceId: serializer.fromJson<String>(json['deviceId']),
      startUtcMs: serializer.fromJson<int>(json['startUtcMs']),
      endUtcMs: serializer.fromJson<int>(json['endUtcMs']),
      offsetMinutes: serializer.fromJson<int>(json['offsetMinutes']),
      stage: $SleepSegmentsTable.$converterstage.fromJson(
        serializer.fromJson<String>(json['stage']),
      ),
      sessionStartUtcMs: serializer.fromJson<int>(json['sessionStartUtcMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'deviceId': serializer.toJson<String>(deviceId),
      'startUtcMs': serializer.toJson<int>(startUtcMs),
      'endUtcMs': serializer.toJson<int>(endUtcMs),
      'offsetMinutes': serializer.toJson<int>(offsetMinutes),
      'stage': serializer.toJson<String>(
        $SleepSegmentsTable.$converterstage.toJson(stage),
      ),
      'sessionStartUtcMs': serializer.toJson<int>(sessionStartUtcMs),
    };
  }

  SleepSegmentRow copyWith({
    String? deviceId,
    int? startUtcMs,
    int? endUtcMs,
    int? offsetMinutes,
    SleepStage? stage,
    int? sessionStartUtcMs,
  }) => SleepSegmentRow(
    deviceId: deviceId ?? this.deviceId,
    startUtcMs: startUtcMs ?? this.startUtcMs,
    endUtcMs: endUtcMs ?? this.endUtcMs,
    offsetMinutes: offsetMinutes ?? this.offsetMinutes,
    stage: stage ?? this.stage,
    sessionStartUtcMs: sessionStartUtcMs ?? this.sessionStartUtcMs,
  );
  SleepSegmentRow copyWithCompanion(SleepSegmentsCompanion data) {
    return SleepSegmentRow(
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      startUtcMs: data.startUtcMs.present
          ? data.startUtcMs.value
          : this.startUtcMs,
      endUtcMs: data.endUtcMs.present ? data.endUtcMs.value : this.endUtcMs,
      offsetMinutes: data.offsetMinutes.present
          ? data.offsetMinutes.value
          : this.offsetMinutes,
      stage: data.stage.present ? data.stage.value : this.stage,
      sessionStartUtcMs: data.sessionStartUtcMs.present
          ? data.sessionStartUtcMs.value
          : this.sessionStartUtcMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SleepSegmentRow(')
          ..write('deviceId: $deviceId, ')
          ..write('startUtcMs: $startUtcMs, ')
          ..write('endUtcMs: $endUtcMs, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('stage: $stage, ')
          ..write('sessionStartUtcMs: $sessionStartUtcMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    deviceId,
    startUtcMs,
    endUtcMs,
    offsetMinutes,
    stage,
    sessionStartUtcMs,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SleepSegmentRow &&
          other.deviceId == this.deviceId &&
          other.startUtcMs == this.startUtcMs &&
          other.endUtcMs == this.endUtcMs &&
          other.offsetMinutes == this.offsetMinutes &&
          other.stage == this.stage &&
          other.sessionStartUtcMs == this.sessionStartUtcMs);
}

class SleepSegmentsCompanion extends UpdateCompanion<SleepSegmentRow> {
  final Value<String> deviceId;
  final Value<int> startUtcMs;
  final Value<int> endUtcMs;
  final Value<int> offsetMinutes;
  final Value<SleepStage> stage;
  final Value<int> sessionStartUtcMs;
  final Value<int> rowid;
  const SleepSegmentsCompanion({
    this.deviceId = const Value.absent(),
    this.startUtcMs = const Value.absent(),
    this.endUtcMs = const Value.absent(),
    this.offsetMinutes = const Value.absent(),
    this.stage = const Value.absent(),
    this.sessionStartUtcMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SleepSegmentsCompanion.insert({
    required String deviceId,
    required int startUtcMs,
    required int endUtcMs,
    required int offsetMinutes,
    required SleepStage stage,
    required int sessionStartUtcMs,
    this.rowid = const Value.absent(),
  }) : deviceId = Value(deviceId),
       startUtcMs = Value(startUtcMs),
       endUtcMs = Value(endUtcMs),
       offsetMinutes = Value(offsetMinutes),
       stage = Value(stage),
       sessionStartUtcMs = Value(sessionStartUtcMs);
  static Insertable<SleepSegmentRow> custom({
    Expression<String>? deviceId,
    Expression<int>? startUtcMs,
    Expression<int>? endUtcMs,
    Expression<int>? offsetMinutes,
    Expression<String>? stage,
    Expression<int>? sessionStartUtcMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (deviceId != null) 'device_id': deviceId,
      if (startUtcMs != null) 'start_utc_ms': startUtcMs,
      if (endUtcMs != null) 'end_utc_ms': endUtcMs,
      if (offsetMinutes != null) 'offset_minutes': offsetMinutes,
      if (stage != null) 'stage': stage,
      if (sessionStartUtcMs != null) 'session_start_utc_ms': sessionStartUtcMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SleepSegmentsCompanion copyWith({
    Value<String>? deviceId,
    Value<int>? startUtcMs,
    Value<int>? endUtcMs,
    Value<int>? offsetMinutes,
    Value<SleepStage>? stage,
    Value<int>? sessionStartUtcMs,
    Value<int>? rowid,
  }) {
    return SleepSegmentsCompanion(
      deviceId: deviceId ?? this.deviceId,
      startUtcMs: startUtcMs ?? this.startUtcMs,
      endUtcMs: endUtcMs ?? this.endUtcMs,
      offsetMinutes: offsetMinutes ?? this.offsetMinutes,
      stage: stage ?? this.stage,
      sessionStartUtcMs: sessionStartUtcMs ?? this.sessionStartUtcMs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (startUtcMs.present) {
      map['start_utc_ms'] = Variable<int>(startUtcMs.value);
    }
    if (endUtcMs.present) {
      map['end_utc_ms'] = Variable<int>(endUtcMs.value);
    }
    if (offsetMinutes.present) {
      map['offset_minutes'] = Variable<int>(offsetMinutes.value);
    }
    if (stage.present) {
      map['stage'] = Variable<String>(
        $SleepSegmentsTable.$converterstage.toSql(stage.value),
      );
    }
    if (sessionStartUtcMs.present) {
      map['session_start_utc_ms'] = Variable<int>(sessionStartUtcMs.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SleepSegmentsCompanion(')
          ..write('deviceId: $deviceId, ')
          ..write('startUtcMs: $startUtcMs, ')
          ..write('endUtcMs: $endUtcMs, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('stage: $stage, ')
          ..write('sessionStartUtcMs: $sessionStartUtcMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WorkoutsTable extends Workouts
    with TableInfo<$WorkoutsTable, WorkoutRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkoutsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _clientIdMeta = const VerificationMeta(
    'clientId',
  );
  @override
  late final GeneratedColumn<String> clientId = GeneratedColumn<String>(
    'client_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _activityTypeMeta = const VerificationMeta(
    'activityType',
  );
  @override
  late final GeneratedColumn<String> activityType = GeneratedColumn<String>(
    'activity_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startUtcMsMeta = const VerificationMeta(
    'startUtcMs',
  );
  @override
  late final GeneratedColumn<int> startUtcMs = GeneratedColumn<int>(
    'start_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endUtcMsMeta = const VerificationMeta(
    'endUtcMs',
  );
  @override
  late final GeneratedColumn<int> endUtcMs = GeneratedColumn<int>(
    'end_utc_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _offsetMinutesMeta = const VerificationMeta(
    'offsetMinutes',
  );
  @override
  late final GeneratedColumn<int> offsetMinutes = GeneratedColumn<int>(
    'offset_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _distanceMetersMeta = const VerificationMeta(
    'distanceMeters',
  );
  @override
  late final GeneratedColumn<double> distanceMeters = GeneratedColumn<double>(
    'distance_meters',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _activeKilocaloriesMeta =
      const VerificationMeta('activeKilocalories');
  @override
  late final GeneratedColumn<double> activeKilocalories =
      GeneratedColumn<double>(
        'active_kilocalories',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _elapsedMsMeta = const VerificationMeta(
    'elapsedMs',
  );
  @override
  late final GeneratedColumn<int> elapsedMs = GeneratedColumn<int>(
    'elapsed_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _averageHeartRateMeta = const VerificationMeta(
    'averageHeartRate',
  );
  @override
  late final GeneratedColumn<int> averageHeartRate = GeneratedColumn<int>(
    'average_heart_rate',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _maxHeartRateMeta = const VerificationMeta(
    'maxHeartRate',
  );
  @override
  late final GeneratedColumn<int> maxHeartRate = GeneratedColumn<int>(
    'max_heart_rate',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _effortRatingMeta = const VerificationMeta(
    'effortRating',
  );
  @override
  late final GeneratedColumn<int> effortRating = GeneratedColumn<int>(
    'effort_rating',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _checkpointUtcMsMeta = const VerificationMeta(
    'checkpointUtcMs',
  );
  @override
  late final GeneratedColumn<int> checkpointUtcMs = GeneratedColumn<int>(
    'checkpoint_utc_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(workoutSourceRecorded),
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    clientId,
    activityType,
    deviceId,
    startUtcMs,
    endUtcMs,
    offsetMinutes,
    distanceMeters,
    activeKilocalories,
    elapsedMs,
    averageHeartRate,
    maxHeartRate,
    effortRating,
    checkpointUtcMs,
    source,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workouts';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkoutRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('client_id')) {
      context.handle(
        _clientIdMeta,
        clientId.isAcceptableOrUnknown(data['client_id']!, _clientIdMeta),
      );
    } else if (isInserting) {
      context.missing(_clientIdMeta);
    }
    if (data.containsKey('activity_type')) {
      context.handle(
        _activityTypeMeta,
        activityType.isAcceptableOrUnknown(
          data['activity_type']!,
          _activityTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_activityTypeMeta);
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('start_utc_ms')) {
      context.handle(
        _startUtcMsMeta,
        startUtcMs.isAcceptableOrUnknown(
          data['start_utc_ms']!,
          _startUtcMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startUtcMsMeta);
    }
    if (data.containsKey('end_utc_ms')) {
      context.handle(
        _endUtcMsMeta,
        endUtcMs.isAcceptableOrUnknown(data['end_utc_ms']!, _endUtcMsMeta),
      );
    }
    if (data.containsKey('offset_minutes')) {
      context.handle(
        _offsetMinutesMeta,
        offsetMinutes.isAcceptableOrUnknown(
          data['offset_minutes']!,
          _offsetMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_offsetMinutesMeta);
    }
    if (data.containsKey('distance_meters')) {
      context.handle(
        _distanceMetersMeta,
        distanceMeters.isAcceptableOrUnknown(
          data['distance_meters']!,
          _distanceMetersMeta,
        ),
      );
    }
    if (data.containsKey('active_kilocalories')) {
      context.handle(
        _activeKilocaloriesMeta,
        activeKilocalories.isAcceptableOrUnknown(
          data['active_kilocalories']!,
          _activeKilocaloriesMeta,
        ),
      );
    }
    if (data.containsKey('elapsed_ms')) {
      context.handle(
        _elapsedMsMeta,
        elapsedMs.isAcceptableOrUnknown(data['elapsed_ms']!, _elapsedMsMeta),
      );
    }
    if (data.containsKey('average_heart_rate')) {
      context.handle(
        _averageHeartRateMeta,
        averageHeartRate.isAcceptableOrUnknown(
          data['average_heart_rate']!,
          _averageHeartRateMeta,
        ),
      );
    }
    if (data.containsKey('max_heart_rate')) {
      context.handle(
        _maxHeartRateMeta,
        maxHeartRate.isAcceptableOrUnknown(
          data['max_heart_rate']!,
          _maxHeartRateMeta,
        ),
      );
    }
    if (data.containsKey('effort_rating')) {
      context.handle(
        _effortRatingMeta,
        effortRating.isAcceptableOrUnknown(
          data['effort_rating']!,
          _effortRatingMeta,
        ),
      );
    }
    if (data.containsKey('checkpoint_utc_ms')) {
      context.handle(
        _checkpointUtcMsMeta,
        checkpointUtcMs.isAcceptableOrUnknown(
          data['checkpoint_utc_ms']!,
          _checkpointUtcMsMeta,
        ),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkoutRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      clientId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_id'],
      )!,
      activityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}activity_type'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      startUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_utc_ms'],
      )!,
      endUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_utc_ms'],
      ),
      offsetMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}offset_minutes'],
      )!,
      distanceMeters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}distance_meters'],
      ),
      activeKilocalories: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}active_kilocalories'],
      ),
      elapsedMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}elapsed_ms'],
      ),
      averageHeartRate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}average_heart_rate'],
      ),
      maxHeartRate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}max_heart_rate'],
      ),
      effortRating: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}effort_rating'],
      ),
      checkpointUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}checkpoint_utc_ms'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
    );
  }

  @override
  $WorkoutsTable createAlias(String alias) {
    return $WorkoutsTable(attachedDatabase, alias);
  }
}

class WorkoutRow extends DataClass implements Insertable<WorkoutRow> {
  final int id;
  final String clientId;
  final String activityType;
  final String? deviceId;
  final int startUtcMs;
  final int? endUtcMs;
  final int offsetMinutes;
  final double? distanceMeters;
  final double? activeKilocalories;
  final int? elapsedMs;
  final int? averageHeartRate;
  final int? maxHeartRate;
  final int? effortRating;
  final int? checkpointUtcMs;
  final String source;
  final String? note;
  const WorkoutRow({
    required this.id,
    required this.clientId,
    required this.activityType,
    this.deviceId,
    required this.startUtcMs,
    this.endUtcMs,
    required this.offsetMinutes,
    this.distanceMeters,
    this.activeKilocalories,
    this.elapsedMs,
    this.averageHeartRate,
    this.maxHeartRate,
    this.effortRating,
    this.checkpointUtcMs,
    required this.source,
    this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['client_id'] = Variable<String>(clientId);
    map['activity_type'] = Variable<String>(activityType);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['start_utc_ms'] = Variable<int>(startUtcMs);
    if (!nullToAbsent || endUtcMs != null) {
      map['end_utc_ms'] = Variable<int>(endUtcMs);
    }
    map['offset_minutes'] = Variable<int>(offsetMinutes);
    if (!nullToAbsent || distanceMeters != null) {
      map['distance_meters'] = Variable<double>(distanceMeters);
    }
    if (!nullToAbsent || activeKilocalories != null) {
      map['active_kilocalories'] = Variable<double>(activeKilocalories);
    }
    if (!nullToAbsent || elapsedMs != null) {
      map['elapsed_ms'] = Variable<int>(elapsedMs);
    }
    if (!nullToAbsent || averageHeartRate != null) {
      map['average_heart_rate'] = Variable<int>(averageHeartRate);
    }
    if (!nullToAbsent || maxHeartRate != null) {
      map['max_heart_rate'] = Variable<int>(maxHeartRate);
    }
    if (!nullToAbsent || effortRating != null) {
      map['effort_rating'] = Variable<int>(effortRating);
    }
    if (!nullToAbsent || checkpointUtcMs != null) {
      map['checkpoint_utc_ms'] = Variable<int>(checkpointUtcMs);
    }
    map['source'] = Variable<String>(source);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  WorkoutsCompanion toCompanion(bool nullToAbsent) {
    return WorkoutsCompanion(
      id: Value(id),
      clientId: Value(clientId),
      activityType: Value(activityType),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      startUtcMs: Value(startUtcMs),
      endUtcMs: endUtcMs == null && nullToAbsent
          ? const Value.absent()
          : Value(endUtcMs),
      offsetMinutes: Value(offsetMinutes),
      distanceMeters: distanceMeters == null && nullToAbsent
          ? const Value.absent()
          : Value(distanceMeters),
      activeKilocalories: activeKilocalories == null && nullToAbsent
          ? const Value.absent()
          : Value(activeKilocalories),
      elapsedMs: elapsedMs == null && nullToAbsent
          ? const Value.absent()
          : Value(elapsedMs),
      averageHeartRate: averageHeartRate == null && nullToAbsent
          ? const Value.absent()
          : Value(averageHeartRate),
      maxHeartRate: maxHeartRate == null && nullToAbsent
          ? const Value.absent()
          : Value(maxHeartRate),
      effortRating: effortRating == null && nullToAbsent
          ? const Value.absent()
          : Value(effortRating),
      checkpointUtcMs: checkpointUtcMs == null && nullToAbsent
          ? const Value.absent()
          : Value(checkpointUtcMs),
      source: Value(source),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory WorkoutRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutRow(
      id: serializer.fromJson<int>(json['id']),
      clientId: serializer.fromJson<String>(json['clientId']),
      activityType: serializer.fromJson<String>(json['activityType']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      startUtcMs: serializer.fromJson<int>(json['startUtcMs']),
      endUtcMs: serializer.fromJson<int?>(json['endUtcMs']),
      offsetMinutes: serializer.fromJson<int>(json['offsetMinutes']),
      distanceMeters: serializer.fromJson<double?>(json['distanceMeters']),
      activeKilocalories: serializer.fromJson<double?>(
        json['activeKilocalories'],
      ),
      elapsedMs: serializer.fromJson<int?>(json['elapsedMs']),
      averageHeartRate: serializer.fromJson<int?>(json['averageHeartRate']),
      maxHeartRate: serializer.fromJson<int?>(json['maxHeartRate']),
      effortRating: serializer.fromJson<int?>(json['effortRating']),
      checkpointUtcMs: serializer.fromJson<int?>(json['checkpointUtcMs']),
      source: serializer.fromJson<String>(json['source']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'clientId': serializer.toJson<String>(clientId),
      'activityType': serializer.toJson<String>(activityType),
      'deviceId': serializer.toJson<String?>(deviceId),
      'startUtcMs': serializer.toJson<int>(startUtcMs),
      'endUtcMs': serializer.toJson<int?>(endUtcMs),
      'offsetMinutes': serializer.toJson<int>(offsetMinutes),
      'distanceMeters': serializer.toJson<double?>(distanceMeters),
      'activeKilocalories': serializer.toJson<double?>(activeKilocalories),
      'elapsedMs': serializer.toJson<int?>(elapsedMs),
      'averageHeartRate': serializer.toJson<int?>(averageHeartRate),
      'maxHeartRate': serializer.toJson<int?>(maxHeartRate),
      'effortRating': serializer.toJson<int?>(effortRating),
      'checkpointUtcMs': serializer.toJson<int?>(checkpointUtcMs),
      'source': serializer.toJson<String>(source),
      'note': serializer.toJson<String?>(note),
    };
  }

  WorkoutRow copyWith({
    int? id,
    String? clientId,
    String? activityType,
    Value<String?> deviceId = const Value.absent(),
    int? startUtcMs,
    Value<int?> endUtcMs = const Value.absent(),
    int? offsetMinutes,
    Value<double?> distanceMeters = const Value.absent(),
    Value<double?> activeKilocalories = const Value.absent(),
    Value<int?> elapsedMs = const Value.absent(),
    Value<int?> averageHeartRate = const Value.absent(),
    Value<int?> maxHeartRate = const Value.absent(),
    Value<int?> effortRating = const Value.absent(),
    Value<int?> checkpointUtcMs = const Value.absent(),
    String? source,
    Value<String?> note = const Value.absent(),
  }) => WorkoutRow(
    id: id ?? this.id,
    clientId: clientId ?? this.clientId,
    activityType: activityType ?? this.activityType,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    startUtcMs: startUtcMs ?? this.startUtcMs,
    endUtcMs: endUtcMs.present ? endUtcMs.value : this.endUtcMs,
    offsetMinutes: offsetMinutes ?? this.offsetMinutes,
    distanceMeters: distanceMeters.present
        ? distanceMeters.value
        : this.distanceMeters,
    activeKilocalories: activeKilocalories.present
        ? activeKilocalories.value
        : this.activeKilocalories,
    elapsedMs: elapsedMs.present ? elapsedMs.value : this.elapsedMs,
    averageHeartRate: averageHeartRate.present
        ? averageHeartRate.value
        : this.averageHeartRate,
    maxHeartRate: maxHeartRate.present ? maxHeartRate.value : this.maxHeartRate,
    effortRating: effortRating.present ? effortRating.value : this.effortRating,
    checkpointUtcMs: checkpointUtcMs.present
        ? checkpointUtcMs.value
        : this.checkpointUtcMs,
    source: source ?? this.source,
    note: note.present ? note.value : this.note,
  );
  WorkoutRow copyWithCompanion(WorkoutsCompanion data) {
    return WorkoutRow(
      id: data.id.present ? data.id.value : this.id,
      clientId: data.clientId.present ? data.clientId.value : this.clientId,
      activityType: data.activityType.present
          ? data.activityType.value
          : this.activityType,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      startUtcMs: data.startUtcMs.present
          ? data.startUtcMs.value
          : this.startUtcMs,
      endUtcMs: data.endUtcMs.present ? data.endUtcMs.value : this.endUtcMs,
      offsetMinutes: data.offsetMinutes.present
          ? data.offsetMinutes.value
          : this.offsetMinutes,
      distanceMeters: data.distanceMeters.present
          ? data.distanceMeters.value
          : this.distanceMeters,
      activeKilocalories: data.activeKilocalories.present
          ? data.activeKilocalories.value
          : this.activeKilocalories,
      elapsedMs: data.elapsedMs.present ? data.elapsedMs.value : this.elapsedMs,
      averageHeartRate: data.averageHeartRate.present
          ? data.averageHeartRate.value
          : this.averageHeartRate,
      maxHeartRate: data.maxHeartRate.present
          ? data.maxHeartRate.value
          : this.maxHeartRate,
      effortRating: data.effortRating.present
          ? data.effortRating.value
          : this.effortRating,
      checkpointUtcMs: data.checkpointUtcMs.present
          ? data.checkpointUtcMs.value
          : this.checkpointUtcMs,
      source: data.source.present ? data.source.value : this.source,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutRow(')
          ..write('id: $id, ')
          ..write('clientId: $clientId, ')
          ..write('activityType: $activityType, ')
          ..write('deviceId: $deviceId, ')
          ..write('startUtcMs: $startUtcMs, ')
          ..write('endUtcMs: $endUtcMs, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('distanceMeters: $distanceMeters, ')
          ..write('activeKilocalories: $activeKilocalories, ')
          ..write('elapsedMs: $elapsedMs, ')
          ..write('averageHeartRate: $averageHeartRate, ')
          ..write('maxHeartRate: $maxHeartRate, ')
          ..write('effortRating: $effortRating, ')
          ..write('checkpointUtcMs: $checkpointUtcMs, ')
          ..write('source: $source, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    clientId,
    activityType,
    deviceId,
    startUtcMs,
    endUtcMs,
    offsetMinutes,
    distanceMeters,
    activeKilocalories,
    elapsedMs,
    averageHeartRate,
    maxHeartRate,
    effortRating,
    checkpointUtcMs,
    source,
    note,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutRow &&
          other.id == this.id &&
          other.clientId == this.clientId &&
          other.activityType == this.activityType &&
          other.deviceId == this.deviceId &&
          other.startUtcMs == this.startUtcMs &&
          other.endUtcMs == this.endUtcMs &&
          other.offsetMinutes == this.offsetMinutes &&
          other.distanceMeters == this.distanceMeters &&
          other.activeKilocalories == this.activeKilocalories &&
          other.elapsedMs == this.elapsedMs &&
          other.averageHeartRate == this.averageHeartRate &&
          other.maxHeartRate == this.maxHeartRate &&
          other.effortRating == this.effortRating &&
          other.checkpointUtcMs == this.checkpointUtcMs &&
          other.source == this.source &&
          other.note == this.note);
}

class WorkoutsCompanion extends UpdateCompanion<WorkoutRow> {
  final Value<int> id;
  final Value<String> clientId;
  final Value<String> activityType;
  final Value<String?> deviceId;
  final Value<int> startUtcMs;
  final Value<int?> endUtcMs;
  final Value<int> offsetMinutes;
  final Value<double?> distanceMeters;
  final Value<double?> activeKilocalories;
  final Value<int?> elapsedMs;
  final Value<int?> averageHeartRate;
  final Value<int?> maxHeartRate;
  final Value<int?> effortRating;
  final Value<int?> checkpointUtcMs;
  final Value<String> source;
  final Value<String?> note;
  const WorkoutsCompanion({
    this.id = const Value.absent(),
    this.clientId = const Value.absent(),
    this.activityType = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.startUtcMs = const Value.absent(),
    this.endUtcMs = const Value.absent(),
    this.offsetMinutes = const Value.absent(),
    this.distanceMeters = const Value.absent(),
    this.activeKilocalories = const Value.absent(),
    this.elapsedMs = const Value.absent(),
    this.averageHeartRate = const Value.absent(),
    this.maxHeartRate = const Value.absent(),
    this.effortRating = const Value.absent(),
    this.checkpointUtcMs = const Value.absent(),
    this.source = const Value.absent(),
    this.note = const Value.absent(),
  });
  WorkoutsCompanion.insert({
    this.id = const Value.absent(),
    required String clientId,
    required String activityType,
    this.deviceId = const Value.absent(),
    required int startUtcMs,
    this.endUtcMs = const Value.absent(),
    required int offsetMinutes,
    this.distanceMeters = const Value.absent(),
    this.activeKilocalories = const Value.absent(),
    this.elapsedMs = const Value.absent(),
    this.averageHeartRate = const Value.absent(),
    this.maxHeartRate = const Value.absent(),
    this.effortRating = const Value.absent(),
    this.checkpointUtcMs = const Value.absent(),
    this.source = const Value.absent(),
    this.note = const Value.absent(),
  }) : clientId = Value(clientId),
       activityType = Value(activityType),
       startUtcMs = Value(startUtcMs),
       offsetMinutes = Value(offsetMinutes);
  static Insertable<WorkoutRow> custom({
    Expression<int>? id,
    Expression<String>? clientId,
    Expression<String>? activityType,
    Expression<String>? deviceId,
    Expression<int>? startUtcMs,
    Expression<int>? endUtcMs,
    Expression<int>? offsetMinutes,
    Expression<double>? distanceMeters,
    Expression<double>? activeKilocalories,
    Expression<int>? elapsedMs,
    Expression<int>? averageHeartRate,
    Expression<int>? maxHeartRate,
    Expression<int>? effortRating,
    Expression<int>? checkpointUtcMs,
    Expression<String>? source,
    Expression<String>? note,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (clientId != null) 'client_id': clientId,
      if (activityType != null) 'activity_type': activityType,
      if (deviceId != null) 'device_id': deviceId,
      if (startUtcMs != null) 'start_utc_ms': startUtcMs,
      if (endUtcMs != null) 'end_utc_ms': endUtcMs,
      if (offsetMinutes != null) 'offset_minutes': offsetMinutes,
      if (distanceMeters != null) 'distance_meters': distanceMeters,
      if (activeKilocalories != null) 'active_kilocalories': activeKilocalories,
      if (elapsedMs != null) 'elapsed_ms': elapsedMs,
      if (averageHeartRate != null) 'average_heart_rate': averageHeartRate,
      if (maxHeartRate != null) 'max_heart_rate': maxHeartRate,
      if (effortRating != null) 'effort_rating': effortRating,
      if (checkpointUtcMs != null) 'checkpoint_utc_ms': checkpointUtcMs,
      if (source != null) 'source': source,
      if (note != null) 'note': note,
    });
  }

  WorkoutsCompanion copyWith({
    Value<int>? id,
    Value<String>? clientId,
    Value<String>? activityType,
    Value<String?>? deviceId,
    Value<int>? startUtcMs,
    Value<int?>? endUtcMs,
    Value<int>? offsetMinutes,
    Value<double?>? distanceMeters,
    Value<double?>? activeKilocalories,
    Value<int?>? elapsedMs,
    Value<int?>? averageHeartRate,
    Value<int?>? maxHeartRate,
    Value<int?>? effortRating,
    Value<int?>? checkpointUtcMs,
    Value<String>? source,
    Value<String?>? note,
  }) {
    return WorkoutsCompanion(
      id: id ?? this.id,
      clientId: clientId ?? this.clientId,
      activityType: activityType ?? this.activityType,
      deviceId: deviceId ?? this.deviceId,
      startUtcMs: startUtcMs ?? this.startUtcMs,
      endUtcMs: endUtcMs ?? this.endUtcMs,
      offsetMinutes: offsetMinutes ?? this.offsetMinutes,
      distanceMeters: distanceMeters ?? this.distanceMeters,
      activeKilocalories: activeKilocalories ?? this.activeKilocalories,
      elapsedMs: elapsedMs ?? this.elapsedMs,
      averageHeartRate: averageHeartRate ?? this.averageHeartRate,
      maxHeartRate: maxHeartRate ?? this.maxHeartRate,
      effortRating: effortRating ?? this.effortRating,
      checkpointUtcMs: checkpointUtcMs ?? this.checkpointUtcMs,
      source: source ?? this.source,
      note: note ?? this.note,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (clientId.present) {
      map['client_id'] = Variable<String>(clientId.value);
    }
    if (activityType.present) {
      map['activity_type'] = Variable<String>(activityType.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (startUtcMs.present) {
      map['start_utc_ms'] = Variable<int>(startUtcMs.value);
    }
    if (endUtcMs.present) {
      map['end_utc_ms'] = Variable<int>(endUtcMs.value);
    }
    if (offsetMinutes.present) {
      map['offset_minutes'] = Variable<int>(offsetMinutes.value);
    }
    if (distanceMeters.present) {
      map['distance_meters'] = Variable<double>(distanceMeters.value);
    }
    if (activeKilocalories.present) {
      map['active_kilocalories'] = Variable<double>(activeKilocalories.value);
    }
    if (elapsedMs.present) {
      map['elapsed_ms'] = Variable<int>(elapsedMs.value);
    }
    if (averageHeartRate.present) {
      map['average_heart_rate'] = Variable<int>(averageHeartRate.value);
    }
    if (maxHeartRate.present) {
      map['max_heart_rate'] = Variable<int>(maxHeartRate.value);
    }
    if (effortRating.present) {
      map['effort_rating'] = Variable<int>(effortRating.value);
    }
    if (checkpointUtcMs.present) {
      map['checkpoint_utc_ms'] = Variable<int>(checkpointUtcMs.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutsCompanion(')
          ..write('id: $id, ')
          ..write('clientId: $clientId, ')
          ..write('activityType: $activityType, ')
          ..write('deviceId: $deviceId, ')
          ..write('startUtcMs: $startUtcMs, ')
          ..write('endUtcMs: $endUtcMs, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('distanceMeters: $distanceMeters, ')
          ..write('activeKilocalories: $activeKilocalories, ')
          ..write('elapsedMs: $elapsedMs, ')
          ..write('averageHeartRate: $averageHeartRate, ')
          ..write('maxHeartRate: $maxHeartRate, ')
          ..write('effortRating: $effortRating, ')
          ..write('checkpointUtcMs: $checkpointUtcMs, ')
          ..write('source: $source, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }
}

class $WorkoutHrSamplesTable extends WorkoutHrSamples
    with TableInfo<$WorkoutHrSamplesTable, WorkoutHrSampleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkoutHrSamplesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _workoutIdMeta = const VerificationMeta(
    'workoutId',
  );
  @override
  late final GeneratedColumn<int> workoutId = GeneratedColumn<int>(
    'workout_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES workouts (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _atUtcMsMeta = const VerificationMeta(
    'atUtcMs',
  );
  @override
  late final GeneratedColumn<int> atUtcMs = GeneratedColumn<int>(
    'at_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _offsetMinutesMeta = const VerificationMeta(
    'offsetMinutes',
  );
  @override
  late final GeneratedColumn<int> offsetMinutes = GeneratedColumn<int>(
    'offset_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bpmMeta = const VerificationMeta('bpm');
  @override
  late final GeneratedColumn<int> bpm = GeneratedColumn<int>(
    'bpm',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    workoutId,
    atUtcMs,
    offsetMinutes,
    bpm,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workout_hr_samples';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkoutHrSampleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('workout_id')) {
      context.handle(
        _workoutIdMeta,
        workoutId.isAcceptableOrUnknown(data['workout_id']!, _workoutIdMeta),
      );
    } else if (isInserting) {
      context.missing(_workoutIdMeta);
    }
    if (data.containsKey('at_utc_ms')) {
      context.handle(
        _atUtcMsMeta,
        atUtcMs.isAcceptableOrUnknown(data['at_utc_ms']!, _atUtcMsMeta),
      );
    } else if (isInserting) {
      context.missing(_atUtcMsMeta);
    }
    if (data.containsKey('offset_minutes')) {
      context.handle(
        _offsetMinutesMeta,
        offsetMinutes.isAcceptableOrUnknown(
          data['offset_minutes']!,
          _offsetMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_offsetMinutesMeta);
    }
    if (data.containsKey('bpm')) {
      context.handle(
        _bpmMeta,
        bpm.isAcceptableOrUnknown(data['bpm']!, _bpmMeta),
      );
    } else if (isInserting) {
      context.missing(_bpmMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {workoutId, atUtcMs};
  @override
  WorkoutHrSampleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutHrSampleRow(
      workoutId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}workout_id'],
      )!,
      atUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}at_utc_ms'],
      )!,
      offsetMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}offset_minutes'],
      )!,
      bpm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bpm'],
      )!,
    );
  }

  @override
  $WorkoutHrSamplesTable createAlias(String alias) {
    return $WorkoutHrSamplesTable(attachedDatabase, alias);
  }
}

class WorkoutHrSampleRow extends DataClass
    implements Insertable<WorkoutHrSampleRow> {
  final int workoutId;
  final int atUtcMs;
  final int offsetMinutes;
  final int bpm;
  const WorkoutHrSampleRow({
    required this.workoutId,
    required this.atUtcMs,
    required this.offsetMinutes,
    required this.bpm,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['workout_id'] = Variable<int>(workoutId);
    map['at_utc_ms'] = Variable<int>(atUtcMs);
    map['offset_minutes'] = Variable<int>(offsetMinutes);
    map['bpm'] = Variable<int>(bpm);
    return map;
  }

  WorkoutHrSamplesCompanion toCompanion(bool nullToAbsent) {
    return WorkoutHrSamplesCompanion(
      workoutId: Value(workoutId),
      atUtcMs: Value(atUtcMs),
      offsetMinutes: Value(offsetMinutes),
      bpm: Value(bpm),
    );
  }

  factory WorkoutHrSampleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutHrSampleRow(
      workoutId: serializer.fromJson<int>(json['workoutId']),
      atUtcMs: serializer.fromJson<int>(json['atUtcMs']),
      offsetMinutes: serializer.fromJson<int>(json['offsetMinutes']),
      bpm: serializer.fromJson<int>(json['bpm']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'workoutId': serializer.toJson<int>(workoutId),
      'atUtcMs': serializer.toJson<int>(atUtcMs),
      'offsetMinutes': serializer.toJson<int>(offsetMinutes),
      'bpm': serializer.toJson<int>(bpm),
    };
  }

  WorkoutHrSampleRow copyWith({
    int? workoutId,
    int? atUtcMs,
    int? offsetMinutes,
    int? bpm,
  }) => WorkoutHrSampleRow(
    workoutId: workoutId ?? this.workoutId,
    atUtcMs: atUtcMs ?? this.atUtcMs,
    offsetMinutes: offsetMinutes ?? this.offsetMinutes,
    bpm: bpm ?? this.bpm,
  );
  WorkoutHrSampleRow copyWithCompanion(WorkoutHrSamplesCompanion data) {
    return WorkoutHrSampleRow(
      workoutId: data.workoutId.present ? data.workoutId.value : this.workoutId,
      atUtcMs: data.atUtcMs.present ? data.atUtcMs.value : this.atUtcMs,
      offsetMinutes: data.offsetMinutes.present
          ? data.offsetMinutes.value
          : this.offsetMinutes,
      bpm: data.bpm.present ? data.bpm.value : this.bpm,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutHrSampleRow(')
          ..write('workoutId: $workoutId, ')
          ..write('atUtcMs: $atUtcMs, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('bpm: $bpm')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(workoutId, atUtcMs, offsetMinutes, bpm);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutHrSampleRow &&
          other.workoutId == this.workoutId &&
          other.atUtcMs == this.atUtcMs &&
          other.offsetMinutes == this.offsetMinutes &&
          other.bpm == this.bpm);
}

class WorkoutHrSamplesCompanion extends UpdateCompanion<WorkoutHrSampleRow> {
  final Value<int> workoutId;
  final Value<int> atUtcMs;
  final Value<int> offsetMinutes;
  final Value<int> bpm;
  final Value<int> rowid;
  const WorkoutHrSamplesCompanion({
    this.workoutId = const Value.absent(),
    this.atUtcMs = const Value.absent(),
    this.offsetMinutes = const Value.absent(),
    this.bpm = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkoutHrSamplesCompanion.insert({
    required int workoutId,
    required int atUtcMs,
    required int offsetMinutes,
    required int bpm,
    this.rowid = const Value.absent(),
  }) : workoutId = Value(workoutId),
       atUtcMs = Value(atUtcMs),
       offsetMinutes = Value(offsetMinutes),
       bpm = Value(bpm);
  static Insertable<WorkoutHrSampleRow> custom({
    Expression<int>? workoutId,
    Expression<int>? atUtcMs,
    Expression<int>? offsetMinutes,
    Expression<int>? bpm,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (workoutId != null) 'workout_id': workoutId,
      if (atUtcMs != null) 'at_utc_ms': atUtcMs,
      if (offsetMinutes != null) 'offset_minutes': offsetMinutes,
      if (bpm != null) 'bpm': bpm,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkoutHrSamplesCompanion copyWith({
    Value<int>? workoutId,
    Value<int>? atUtcMs,
    Value<int>? offsetMinutes,
    Value<int>? bpm,
    Value<int>? rowid,
  }) {
    return WorkoutHrSamplesCompanion(
      workoutId: workoutId ?? this.workoutId,
      atUtcMs: atUtcMs ?? this.atUtcMs,
      offsetMinutes: offsetMinutes ?? this.offsetMinutes,
      bpm: bpm ?? this.bpm,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (workoutId.present) {
      map['workout_id'] = Variable<int>(workoutId.value);
    }
    if (atUtcMs.present) {
      map['at_utc_ms'] = Variable<int>(atUtcMs.value);
    }
    if (offsetMinutes.present) {
      map['offset_minutes'] = Variable<int>(offsetMinutes.value);
    }
    if (bpm.present) {
      map['bpm'] = Variable<int>(bpm.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutHrSamplesCompanion(')
          ..write('workoutId: $workoutId, ')
          ..write('atUtcMs: $atUtcMs, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('bpm: $bpm, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WorkoutRoutePointsTable extends WorkoutRoutePoints
    with TableInfo<$WorkoutRoutePointsTable, WorkoutRoutePointRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkoutRoutePointsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _workoutIdMeta = const VerificationMeta(
    'workoutId',
  );
  @override
  late final GeneratedColumn<int> workoutId = GeneratedColumn<int>(
    'workout_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES workouts (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _atUtcMsMeta = const VerificationMeta(
    'atUtcMs',
  );
  @override
  late final GeneratedColumn<int> atUtcMs = GeneratedColumn<int>(
    'at_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _offsetMinutesMeta = const VerificationMeta(
    'offsetMinutes',
  );
  @override
  late final GeneratedColumn<int> offsetMinutes = GeneratedColumn<int>(
    'offset_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _altitudeMetersMeta = const VerificationMeta(
    'altitudeMeters',
  );
  @override
  late final GeneratedColumn<double> altitudeMeters = GeneratedColumn<double>(
    'altitude_meters',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _accuracyMetersMeta = const VerificationMeta(
    'accuracyMeters',
  );
  @override
  late final GeneratedColumn<double> accuracyMeters = GeneratedColumn<double>(
    'accuracy_meters',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    workoutId,
    atUtcMs,
    offsetMinutes,
    latitude,
    longitude,
    altitudeMeters,
    accuracyMeters,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workout_route_points';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkoutRoutePointRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('workout_id')) {
      context.handle(
        _workoutIdMeta,
        workoutId.isAcceptableOrUnknown(data['workout_id']!, _workoutIdMeta),
      );
    } else if (isInserting) {
      context.missing(_workoutIdMeta);
    }
    if (data.containsKey('at_utc_ms')) {
      context.handle(
        _atUtcMsMeta,
        atUtcMs.isAcceptableOrUnknown(data['at_utc_ms']!, _atUtcMsMeta),
      );
    } else if (isInserting) {
      context.missing(_atUtcMsMeta);
    }
    if (data.containsKey('offset_minutes')) {
      context.handle(
        _offsetMinutesMeta,
        offsetMinutes.isAcceptableOrUnknown(
          data['offset_minutes']!,
          _offsetMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_offsetMinutesMeta);
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_latitudeMeta);
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_longitudeMeta);
    }
    if (data.containsKey('altitude_meters')) {
      context.handle(
        _altitudeMetersMeta,
        altitudeMeters.isAcceptableOrUnknown(
          data['altitude_meters']!,
          _altitudeMetersMeta,
        ),
      );
    }
    if (data.containsKey('accuracy_meters')) {
      context.handle(
        _accuracyMetersMeta,
        accuracyMeters.isAcceptableOrUnknown(
          data['accuracy_meters']!,
          _accuracyMetersMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {workoutId, atUtcMs};
  @override
  WorkoutRoutePointRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutRoutePointRow(
      workoutId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}workout_id'],
      )!,
      atUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}at_utc_ms'],
      )!,
      offsetMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}offset_minutes'],
      )!,
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      )!,
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      )!,
      altitudeMeters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}altitude_meters'],
      ),
      accuracyMeters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}accuracy_meters'],
      ),
    );
  }

  @override
  $WorkoutRoutePointsTable createAlias(String alias) {
    return $WorkoutRoutePointsTable(attachedDatabase, alias);
  }
}

class WorkoutRoutePointRow extends DataClass
    implements Insertable<WorkoutRoutePointRow> {
  final int workoutId;
  final int atUtcMs;
  final int offsetMinutes;
  final double latitude;
  final double longitude;
  final double? altitudeMeters;
  final double? accuracyMeters;
  const WorkoutRoutePointRow({
    required this.workoutId,
    required this.atUtcMs,
    required this.offsetMinutes,
    required this.latitude,
    required this.longitude,
    this.altitudeMeters,
    this.accuracyMeters,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['workout_id'] = Variable<int>(workoutId);
    map['at_utc_ms'] = Variable<int>(atUtcMs);
    map['offset_minutes'] = Variable<int>(offsetMinutes);
    map['latitude'] = Variable<double>(latitude);
    map['longitude'] = Variable<double>(longitude);
    if (!nullToAbsent || altitudeMeters != null) {
      map['altitude_meters'] = Variable<double>(altitudeMeters);
    }
    if (!nullToAbsent || accuracyMeters != null) {
      map['accuracy_meters'] = Variable<double>(accuracyMeters);
    }
    return map;
  }

  WorkoutRoutePointsCompanion toCompanion(bool nullToAbsent) {
    return WorkoutRoutePointsCompanion(
      workoutId: Value(workoutId),
      atUtcMs: Value(atUtcMs),
      offsetMinutes: Value(offsetMinutes),
      latitude: Value(latitude),
      longitude: Value(longitude),
      altitudeMeters: altitudeMeters == null && nullToAbsent
          ? const Value.absent()
          : Value(altitudeMeters),
      accuracyMeters: accuracyMeters == null && nullToAbsent
          ? const Value.absent()
          : Value(accuracyMeters),
    );
  }

  factory WorkoutRoutePointRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutRoutePointRow(
      workoutId: serializer.fromJson<int>(json['workoutId']),
      atUtcMs: serializer.fromJson<int>(json['atUtcMs']),
      offsetMinutes: serializer.fromJson<int>(json['offsetMinutes']),
      latitude: serializer.fromJson<double>(json['latitude']),
      longitude: serializer.fromJson<double>(json['longitude']),
      altitudeMeters: serializer.fromJson<double?>(json['altitudeMeters']),
      accuracyMeters: serializer.fromJson<double?>(json['accuracyMeters']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'workoutId': serializer.toJson<int>(workoutId),
      'atUtcMs': serializer.toJson<int>(atUtcMs),
      'offsetMinutes': serializer.toJson<int>(offsetMinutes),
      'latitude': serializer.toJson<double>(latitude),
      'longitude': serializer.toJson<double>(longitude),
      'altitudeMeters': serializer.toJson<double?>(altitudeMeters),
      'accuracyMeters': serializer.toJson<double?>(accuracyMeters),
    };
  }

  WorkoutRoutePointRow copyWith({
    int? workoutId,
    int? atUtcMs,
    int? offsetMinutes,
    double? latitude,
    double? longitude,
    Value<double?> altitudeMeters = const Value.absent(),
    Value<double?> accuracyMeters = const Value.absent(),
  }) => WorkoutRoutePointRow(
    workoutId: workoutId ?? this.workoutId,
    atUtcMs: atUtcMs ?? this.atUtcMs,
    offsetMinutes: offsetMinutes ?? this.offsetMinutes,
    latitude: latitude ?? this.latitude,
    longitude: longitude ?? this.longitude,
    altitudeMeters: altitudeMeters.present
        ? altitudeMeters.value
        : this.altitudeMeters,
    accuracyMeters: accuracyMeters.present
        ? accuracyMeters.value
        : this.accuracyMeters,
  );
  WorkoutRoutePointRow copyWithCompanion(WorkoutRoutePointsCompanion data) {
    return WorkoutRoutePointRow(
      workoutId: data.workoutId.present ? data.workoutId.value : this.workoutId,
      atUtcMs: data.atUtcMs.present ? data.atUtcMs.value : this.atUtcMs,
      offsetMinutes: data.offsetMinutes.present
          ? data.offsetMinutes.value
          : this.offsetMinutes,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      altitudeMeters: data.altitudeMeters.present
          ? data.altitudeMeters.value
          : this.altitudeMeters,
      accuracyMeters: data.accuracyMeters.present
          ? data.accuracyMeters.value
          : this.accuracyMeters,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutRoutePointRow(')
          ..write('workoutId: $workoutId, ')
          ..write('atUtcMs: $atUtcMs, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('altitudeMeters: $altitudeMeters, ')
          ..write('accuracyMeters: $accuracyMeters')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    workoutId,
    atUtcMs,
    offsetMinutes,
    latitude,
    longitude,
    altitudeMeters,
    accuracyMeters,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutRoutePointRow &&
          other.workoutId == this.workoutId &&
          other.atUtcMs == this.atUtcMs &&
          other.offsetMinutes == this.offsetMinutes &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.altitudeMeters == this.altitudeMeters &&
          other.accuracyMeters == this.accuracyMeters);
}

class WorkoutRoutePointsCompanion
    extends UpdateCompanion<WorkoutRoutePointRow> {
  final Value<int> workoutId;
  final Value<int> atUtcMs;
  final Value<int> offsetMinutes;
  final Value<double> latitude;
  final Value<double> longitude;
  final Value<double?> altitudeMeters;
  final Value<double?> accuracyMeters;
  final Value<int> rowid;
  const WorkoutRoutePointsCompanion({
    this.workoutId = const Value.absent(),
    this.atUtcMs = const Value.absent(),
    this.offsetMinutes = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.altitudeMeters = const Value.absent(),
    this.accuracyMeters = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkoutRoutePointsCompanion.insert({
    required int workoutId,
    required int atUtcMs,
    required int offsetMinutes,
    required double latitude,
    required double longitude,
    this.altitudeMeters = const Value.absent(),
    this.accuracyMeters = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : workoutId = Value(workoutId),
       atUtcMs = Value(atUtcMs),
       offsetMinutes = Value(offsetMinutes),
       latitude = Value(latitude),
       longitude = Value(longitude);
  static Insertable<WorkoutRoutePointRow> custom({
    Expression<int>? workoutId,
    Expression<int>? atUtcMs,
    Expression<int>? offsetMinutes,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<double>? altitudeMeters,
    Expression<double>? accuracyMeters,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (workoutId != null) 'workout_id': workoutId,
      if (atUtcMs != null) 'at_utc_ms': atUtcMs,
      if (offsetMinutes != null) 'offset_minutes': offsetMinutes,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (altitudeMeters != null) 'altitude_meters': altitudeMeters,
      if (accuracyMeters != null) 'accuracy_meters': accuracyMeters,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkoutRoutePointsCompanion copyWith({
    Value<int>? workoutId,
    Value<int>? atUtcMs,
    Value<int>? offsetMinutes,
    Value<double>? latitude,
    Value<double>? longitude,
    Value<double?>? altitudeMeters,
    Value<double?>? accuracyMeters,
    Value<int>? rowid,
  }) {
    return WorkoutRoutePointsCompanion(
      workoutId: workoutId ?? this.workoutId,
      atUtcMs: atUtcMs ?? this.atUtcMs,
      offsetMinutes: offsetMinutes ?? this.offsetMinutes,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      altitudeMeters: altitudeMeters ?? this.altitudeMeters,
      accuracyMeters: accuracyMeters ?? this.accuracyMeters,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (workoutId.present) {
      map['workout_id'] = Variable<int>(workoutId.value);
    }
    if (atUtcMs.present) {
      map['at_utc_ms'] = Variable<int>(atUtcMs.value);
    }
    if (offsetMinutes.present) {
      map['offset_minutes'] = Variable<int>(offsetMinutes.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (altitudeMeters.present) {
      map['altitude_meters'] = Variable<double>(altitudeMeters.value);
    }
    if (accuracyMeters.present) {
      map['accuracy_meters'] = Variable<double>(accuracyMeters.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutRoutePointsCompanion(')
          ..write('workoutId: $workoutId, ')
          ..write('atUtcMs: $atUtcMs, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('altitudeMeters: $altitudeMeters, ')
          ..write('accuracyMeters: $accuracyMeters, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WorkoutPausesTable extends WorkoutPauses
    with TableInfo<$WorkoutPausesTable, WorkoutPauseRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkoutPausesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _workoutIdMeta = const VerificationMeta(
    'workoutId',
  );
  @override
  late final GeneratedColumn<int> workoutId = GeneratedColumn<int>(
    'workout_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES workouts (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _startUtcMsMeta = const VerificationMeta(
    'startUtcMs',
  );
  @override
  late final GeneratedColumn<int> startUtcMs = GeneratedColumn<int>(
    'start_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endUtcMsMeta = const VerificationMeta(
    'endUtcMs',
  );
  @override
  late final GeneratedColumn<int> endUtcMs = GeneratedColumn<int>(
    'end_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [workoutId, startUtcMs, endUtcMs];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workout_pauses';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkoutPauseRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('workout_id')) {
      context.handle(
        _workoutIdMeta,
        workoutId.isAcceptableOrUnknown(data['workout_id']!, _workoutIdMeta),
      );
    } else if (isInserting) {
      context.missing(_workoutIdMeta);
    }
    if (data.containsKey('start_utc_ms')) {
      context.handle(
        _startUtcMsMeta,
        startUtcMs.isAcceptableOrUnknown(
          data['start_utc_ms']!,
          _startUtcMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startUtcMsMeta);
    }
    if (data.containsKey('end_utc_ms')) {
      context.handle(
        _endUtcMsMeta,
        endUtcMs.isAcceptableOrUnknown(data['end_utc_ms']!, _endUtcMsMeta),
      );
    } else if (isInserting) {
      context.missing(_endUtcMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {workoutId, startUtcMs};
  @override
  WorkoutPauseRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutPauseRow(
      workoutId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}workout_id'],
      )!,
      startUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_utc_ms'],
      )!,
      endUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_utc_ms'],
      )!,
    );
  }

  @override
  $WorkoutPausesTable createAlias(String alias) {
    return $WorkoutPausesTable(attachedDatabase, alias);
  }
}

class WorkoutPauseRow extends DataClass implements Insertable<WorkoutPauseRow> {
  final int workoutId;
  final int startUtcMs;
  final int endUtcMs;
  const WorkoutPauseRow({
    required this.workoutId,
    required this.startUtcMs,
    required this.endUtcMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['workout_id'] = Variable<int>(workoutId);
    map['start_utc_ms'] = Variable<int>(startUtcMs);
    map['end_utc_ms'] = Variable<int>(endUtcMs);
    return map;
  }

  WorkoutPausesCompanion toCompanion(bool nullToAbsent) {
    return WorkoutPausesCompanion(
      workoutId: Value(workoutId),
      startUtcMs: Value(startUtcMs),
      endUtcMs: Value(endUtcMs),
    );
  }

  factory WorkoutPauseRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutPauseRow(
      workoutId: serializer.fromJson<int>(json['workoutId']),
      startUtcMs: serializer.fromJson<int>(json['startUtcMs']),
      endUtcMs: serializer.fromJson<int>(json['endUtcMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'workoutId': serializer.toJson<int>(workoutId),
      'startUtcMs': serializer.toJson<int>(startUtcMs),
      'endUtcMs': serializer.toJson<int>(endUtcMs),
    };
  }

  WorkoutPauseRow copyWith({int? workoutId, int? startUtcMs, int? endUtcMs}) =>
      WorkoutPauseRow(
        workoutId: workoutId ?? this.workoutId,
        startUtcMs: startUtcMs ?? this.startUtcMs,
        endUtcMs: endUtcMs ?? this.endUtcMs,
      );
  WorkoutPauseRow copyWithCompanion(WorkoutPausesCompanion data) {
    return WorkoutPauseRow(
      workoutId: data.workoutId.present ? data.workoutId.value : this.workoutId,
      startUtcMs: data.startUtcMs.present
          ? data.startUtcMs.value
          : this.startUtcMs,
      endUtcMs: data.endUtcMs.present ? data.endUtcMs.value : this.endUtcMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutPauseRow(')
          ..write('workoutId: $workoutId, ')
          ..write('startUtcMs: $startUtcMs, ')
          ..write('endUtcMs: $endUtcMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(workoutId, startUtcMs, endUtcMs);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutPauseRow &&
          other.workoutId == this.workoutId &&
          other.startUtcMs == this.startUtcMs &&
          other.endUtcMs == this.endUtcMs);
}

class WorkoutPausesCompanion extends UpdateCompanion<WorkoutPauseRow> {
  final Value<int> workoutId;
  final Value<int> startUtcMs;
  final Value<int> endUtcMs;
  final Value<int> rowid;
  const WorkoutPausesCompanion({
    this.workoutId = const Value.absent(),
    this.startUtcMs = const Value.absent(),
    this.endUtcMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkoutPausesCompanion.insert({
    required int workoutId,
    required int startUtcMs,
    required int endUtcMs,
    this.rowid = const Value.absent(),
  }) : workoutId = Value(workoutId),
       startUtcMs = Value(startUtcMs),
       endUtcMs = Value(endUtcMs);
  static Insertable<WorkoutPauseRow> custom({
    Expression<int>? workoutId,
    Expression<int>? startUtcMs,
    Expression<int>? endUtcMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (workoutId != null) 'workout_id': workoutId,
      if (startUtcMs != null) 'start_utc_ms': startUtcMs,
      if (endUtcMs != null) 'end_utc_ms': endUtcMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkoutPausesCompanion copyWith({
    Value<int>? workoutId,
    Value<int>? startUtcMs,
    Value<int>? endUtcMs,
    Value<int>? rowid,
  }) {
    return WorkoutPausesCompanion(
      workoutId: workoutId ?? this.workoutId,
      startUtcMs: startUtcMs ?? this.startUtcMs,
      endUtcMs: endUtcMs ?? this.endUtcMs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (workoutId.present) {
      map['workout_id'] = Variable<int>(workoutId.value);
    }
    if (startUtcMs.present) {
      map['start_utc_ms'] = Variable<int>(startUtcMs.value);
    }
    if (endUtcMs.present) {
      map['end_utc_ms'] = Variable<int>(endUtcMs.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutPausesCompanion(')
          ..write('workoutId: $workoutId, ')
          ..write('startUtcMs: $startUtcMs, ')
          ..write('endUtcMs: $endUtcMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HealthOutboxTable extends HealthOutbox
    with TableInfo<$HealthOutboxTable, HealthOutboxRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HealthOutboxTable(this.attachedDatabase, [this._alias]);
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
  @override
  late final GeneratedColumnWithTypeConverter<HealthRecordKind, String> kind =
      GeneratedColumn<String>(
        'kind',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<HealthRecordKind>($HealthOutboxTable.$converterkind);
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fromUtcMsMeta = const VerificationMeta(
    'fromUtcMs',
  );
  @override
  late final GeneratedColumn<int> fromUtcMs = GeneratedColumn<int>(
    'from_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _toUtcMsMeta = const VerificationMeta(
    'toUtcMs',
  );
  @override
  late final GeneratedColumn<int> toUtcMs = GeneratedColumn<int>(
    'to_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recordCountMeta = const VerificationMeta(
    'recordCount',
  );
  @override
  late final GeneratedColumn<int> recordCount = GeneratedColumn<int>(
    'record_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _enqueuedAtUtcMsMeta = const VerificationMeta(
    'enqueuedAtUtcMs',
  );
  @override
  late final GeneratedColumn<int> enqueuedAtUtcMs = GeneratedColumn<int>(
    'enqueued_at_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _attemptsMeta = const VerificationMeta(
    'attempts',
  );
  @override
  late final GeneratedColumn<int> attempts = GeneratedColumn<int>(
    'attempts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _completedAtUtcMsMeta = const VerificationMeta(
    'completedAtUtcMs',
  );
  @override
  late final GeneratedColumn<int> completedAtUtcMs = GeneratedColumn<int>(
    'completed_at_utc_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<OutboxStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: Constant(OutboxStatus.pending.name),
      ).withConverter<OutboxStatus>($HealthOutboxTable.$converterstatus);
  static const VerificationMeta _lastAttemptAtUtcMsMeta =
      const VerificationMeta('lastAttemptAtUtcMs');
  @override
  late final GeneratedColumn<int> lastAttemptAtUtcMs = GeneratedColumn<int>(
    'last_attempt_at_utc_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nextAttemptAtUtcMsMeta =
      const VerificationMeta('nextAttemptAtUtcMs');
  @override
  late final GeneratedColumn<int> nextAttemptAtUtcMs = GeneratedColumn<int>(
    'next_attempt_at_utc_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    kind,
    deviceId,
    fromUtcMs,
    toUtcMs,
    recordCount,
    enqueuedAtUtcMs,
    attempts,
    lastError,
    completedAtUtcMs,
    status,
    lastAttemptAtUtcMs,
    nextAttemptAtUtcMs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'health_outbox';
  @override
  VerificationContext validateIntegrity(
    Insertable<HealthOutboxRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('from_utc_ms')) {
      context.handle(
        _fromUtcMsMeta,
        fromUtcMs.isAcceptableOrUnknown(data['from_utc_ms']!, _fromUtcMsMeta),
      );
    } else if (isInserting) {
      context.missing(_fromUtcMsMeta);
    }
    if (data.containsKey('to_utc_ms')) {
      context.handle(
        _toUtcMsMeta,
        toUtcMs.isAcceptableOrUnknown(data['to_utc_ms']!, _toUtcMsMeta),
      );
    } else if (isInserting) {
      context.missing(_toUtcMsMeta);
    }
    if (data.containsKey('record_count')) {
      context.handle(
        _recordCountMeta,
        recordCount.isAcceptableOrUnknown(
          data['record_count']!,
          _recordCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_recordCountMeta);
    }
    if (data.containsKey('enqueued_at_utc_ms')) {
      context.handle(
        _enqueuedAtUtcMsMeta,
        enqueuedAtUtcMs.isAcceptableOrUnknown(
          data['enqueued_at_utc_ms']!,
          _enqueuedAtUtcMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_enqueuedAtUtcMsMeta);
    }
    if (data.containsKey('attempts')) {
      context.handle(
        _attemptsMeta,
        attempts.isAcceptableOrUnknown(data['attempts']!, _attemptsMeta),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    if (data.containsKey('completed_at_utc_ms')) {
      context.handle(
        _completedAtUtcMsMeta,
        completedAtUtcMs.isAcceptableOrUnknown(
          data['completed_at_utc_ms']!,
          _completedAtUtcMsMeta,
        ),
      );
    }
    if (data.containsKey('last_attempt_at_utc_ms')) {
      context.handle(
        _lastAttemptAtUtcMsMeta,
        lastAttemptAtUtcMs.isAcceptableOrUnknown(
          data['last_attempt_at_utc_ms']!,
          _lastAttemptAtUtcMsMeta,
        ),
      );
    }
    if (data.containsKey('next_attempt_at_utc_ms')) {
      context.handle(
        _nextAttemptAtUtcMsMeta,
        nextAttemptAtUtcMs.isAcceptableOrUnknown(
          data['next_attempt_at_utc_ms']!,
          _nextAttemptAtUtcMsMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HealthOutboxRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HealthOutboxRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      kind: $HealthOutboxTable.$converterkind.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}kind'],
        )!,
      ),
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      fromUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}from_utc_ms'],
      )!,
      toUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}to_utc_ms'],
      )!,
      recordCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}record_count'],
      )!,
      enqueuedAtUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}enqueued_at_utc_ms'],
      )!,
      attempts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attempts'],
      )!,
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
      completedAtUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}completed_at_utc_ms'],
      ),
      status: $HealthOutboxTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      lastAttemptAtUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_attempt_at_utc_ms'],
      ),
      nextAttemptAtUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}next_attempt_at_utc_ms'],
      ),
    );
  }

  @override
  $HealthOutboxTable createAlias(String alias) {
    return $HealthOutboxTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<HealthRecordKind, String, String> $converterkind =
      const EnumNameConverter<HealthRecordKind>(HealthRecordKind.values);
  static JsonTypeConverter2<OutboxStatus, String, String> $converterstatus =
      const EnumNameConverter<OutboxStatus>(OutboxStatus.values);
}

class HealthOutboxRow extends DataClass implements Insertable<HealthOutboxRow> {
  final int id;
  final HealthRecordKind kind;
  final String? deviceId;
  final int fromUtcMs;
  final int toUtcMs;
  final int recordCount;
  final int enqueuedAtUtcMs;
  final int attempts;
  final String? lastError;
  final int? completedAtUtcMs;
  final OutboxStatus status;
  final int? lastAttemptAtUtcMs;
  final int? nextAttemptAtUtcMs;
  const HealthOutboxRow({
    required this.id,
    required this.kind,
    this.deviceId,
    required this.fromUtcMs,
    required this.toUtcMs,
    required this.recordCount,
    required this.enqueuedAtUtcMs,
    required this.attempts,
    this.lastError,
    this.completedAtUtcMs,
    required this.status,
    this.lastAttemptAtUtcMs,
    this.nextAttemptAtUtcMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    {
      map['kind'] = Variable<String>(
        $HealthOutboxTable.$converterkind.toSql(kind),
      );
    }
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['from_utc_ms'] = Variable<int>(fromUtcMs);
    map['to_utc_ms'] = Variable<int>(toUtcMs);
    map['record_count'] = Variable<int>(recordCount);
    map['enqueued_at_utc_ms'] = Variable<int>(enqueuedAtUtcMs);
    map['attempts'] = Variable<int>(attempts);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    if (!nullToAbsent || completedAtUtcMs != null) {
      map['completed_at_utc_ms'] = Variable<int>(completedAtUtcMs);
    }
    {
      map['status'] = Variable<String>(
        $HealthOutboxTable.$converterstatus.toSql(status),
      );
    }
    if (!nullToAbsent || lastAttemptAtUtcMs != null) {
      map['last_attempt_at_utc_ms'] = Variable<int>(lastAttemptAtUtcMs);
    }
    if (!nullToAbsent || nextAttemptAtUtcMs != null) {
      map['next_attempt_at_utc_ms'] = Variable<int>(nextAttemptAtUtcMs);
    }
    return map;
  }

  HealthOutboxCompanion toCompanion(bool nullToAbsent) {
    return HealthOutboxCompanion(
      id: Value(id),
      kind: Value(kind),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      fromUtcMs: Value(fromUtcMs),
      toUtcMs: Value(toUtcMs),
      recordCount: Value(recordCount),
      enqueuedAtUtcMs: Value(enqueuedAtUtcMs),
      attempts: Value(attempts),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      completedAtUtcMs: completedAtUtcMs == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAtUtcMs),
      status: Value(status),
      lastAttemptAtUtcMs: lastAttemptAtUtcMs == null && nullToAbsent
          ? const Value.absent()
          : Value(lastAttemptAtUtcMs),
      nextAttemptAtUtcMs: nextAttemptAtUtcMs == null && nullToAbsent
          ? const Value.absent()
          : Value(nextAttemptAtUtcMs),
    );
  }

  factory HealthOutboxRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HealthOutboxRow(
      id: serializer.fromJson<int>(json['id']),
      kind: $HealthOutboxTable.$converterkind.fromJson(
        serializer.fromJson<String>(json['kind']),
      ),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      fromUtcMs: serializer.fromJson<int>(json['fromUtcMs']),
      toUtcMs: serializer.fromJson<int>(json['toUtcMs']),
      recordCount: serializer.fromJson<int>(json['recordCount']),
      enqueuedAtUtcMs: serializer.fromJson<int>(json['enqueuedAtUtcMs']),
      attempts: serializer.fromJson<int>(json['attempts']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      completedAtUtcMs: serializer.fromJson<int?>(json['completedAtUtcMs']),
      status: $HealthOutboxTable.$converterstatus.fromJson(
        serializer.fromJson<String>(json['status']),
      ),
      lastAttemptAtUtcMs: serializer.fromJson<int?>(json['lastAttemptAtUtcMs']),
      nextAttemptAtUtcMs: serializer.fromJson<int?>(json['nextAttemptAtUtcMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'kind': serializer.toJson<String>(
        $HealthOutboxTable.$converterkind.toJson(kind),
      ),
      'deviceId': serializer.toJson<String?>(deviceId),
      'fromUtcMs': serializer.toJson<int>(fromUtcMs),
      'toUtcMs': serializer.toJson<int>(toUtcMs),
      'recordCount': serializer.toJson<int>(recordCount),
      'enqueuedAtUtcMs': serializer.toJson<int>(enqueuedAtUtcMs),
      'attempts': serializer.toJson<int>(attempts),
      'lastError': serializer.toJson<String?>(lastError),
      'completedAtUtcMs': serializer.toJson<int?>(completedAtUtcMs),
      'status': serializer.toJson<String>(
        $HealthOutboxTable.$converterstatus.toJson(status),
      ),
      'lastAttemptAtUtcMs': serializer.toJson<int?>(lastAttemptAtUtcMs),
      'nextAttemptAtUtcMs': serializer.toJson<int?>(nextAttemptAtUtcMs),
    };
  }

  HealthOutboxRow copyWith({
    int? id,
    HealthRecordKind? kind,
    Value<String?> deviceId = const Value.absent(),
    int? fromUtcMs,
    int? toUtcMs,
    int? recordCount,
    int? enqueuedAtUtcMs,
    int? attempts,
    Value<String?> lastError = const Value.absent(),
    Value<int?> completedAtUtcMs = const Value.absent(),
    OutboxStatus? status,
    Value<int?> lastAttemptAtUtcMs = const Value.absent(),
    Value<int?> nextAttemptAtUtcMs = const Value.absent(),
  }) => HealthOutboxRow(
    id: id ?? this.id,
    kind: kind ?? this.kind,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    fromUtcMs: fromUtcMs ?? this.fromUtcMs,
    toUtcMs: toUtcMs ?? this.toUtcMs,
    recordCount: recordCount ?? this.recordCount,
    enqueuedAtUtcMs: enqueuedAtUtcMs ?? this.enqueuedAtUtcMs,
    attempts: attempts ?? this.attempts,
    lastError: lastError.present ? lastError.value : this.lastError,
    completedAtUtcMs: completedAtUtcMs.present
        ? completedAtUtcMs.value
        : this.completedAtUtcMs,
    status: status ?? this.status,
    lastAttemptAtUtcMs: lastAttemptAtUtcMs.present
        ? lastAttemptAtUtcMs.value
        : this.lastAttemptAtUtcMs,
    nextAttemptAtUtcMs: nextAttemptAtUtcMs.present
        ? nextAttemptAtUtcMs.value
        : this.nextAttemptAtUtcMs,
  );
  HealthOutboxRow copyWithCompanion(HealthOutboxCompanion data) {
    return HealthOutboxRow(
      id: data.id.present ? data.id.value : this.id,
      kind: data.kind.present ? data.kind.value : this.kind,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      fromUtcMs: data.fromUtcMs.present ? data.fromUtcMs.value : this.fromUtcMs,
      toUtcMs: data.toUtcMs.present ? data.toUtcMs.value : this.toUtcMs,
      recordCount: data.recordCount.present
          ? data.recordCount.value
          : this.recordCount,
      enqueuedAtUtcMs: data.enqueuedAtUtcMs.present
          ? data.enqueuedAtUtcMs.value
          : this.enqueuedAtUtcMs,
      attempts: data.attempts.present ? data.attempts.value : this.attempts,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      completedAtUtcMs: data.completedAtUtcMs.present
          ? data.completedAtUtcMs.value
          : this.completedAtUtcMs,
      status: data.status.present ? data.status.value : this.status,
      lastAttemptAtUtcMs: data.lastAttemptAtUtcMs.present
          ? data.lastAttemptAtUtcMs.value
          : this.lastAttemptAtUtcMs,
      nextAttemptAtUtcMs: data.nextAttemptAtUtcMs.present
          ? data.nextAttemptAtUtcMs.value
          : this.nextAttemptAtUtcMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HealthOutboxRow(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('deviceId: $deviceId, ')
          ..write('fromUtcMs: $fromUtcMs, ')
          ..write('toUtcMs: $toUtcMs, ')
          ..write('recordCount: $recordCount, ')
          ..write('enqueuedAtUtcMs: $enqueuedAtUtcMs, ')
          ..write('attempts: $attempts, ')
          ..write('lastError: $lastError, ')
          ..write('completedAtUtcMs: $completedAtUtcMs, ')
          ..write('status: $status, ')
          ..write('lastAttemptAtUtcMs: $lastAttemptAtUtcMs, ')
          ..write('nextAttemptAtUtcMs: $nextAttemptAtUtcMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    kind,
    deviceId,
    fromUtcMs,
    toUtcMs,
    recordCount,
    enqueuedAtUtcMs,
    attempts,
    lastError,
    completedAtUtcMs,
    status,
    lastAttemptAtUtcMs,
    nextAttemptAtUtcMs,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HealthOutboxRow &&
          other.id == this.id &&
          other.kind == this.kind &&
          other.deviceId == this.deviceId &&
          other.fromUtcMs == this.fromUtcMs &&
          other.toUtcMs == this.toUtcMs &&
          other.recordCount == this.recordCount &&
          other.enqueuedAtUtcMs == this.enqueuedAtUtcMs &&
          other.attempts == this.attempts &&
          other.lastError == this.lastError &&
          other.completedAtUtcMs == this.completedAtUtcMs &&
          other.status == this.status &&
          other.lastAttemptAtUtcMs == this.lastAttemptAtUtcMs &&
          other.nextAttemptAtUtcMs == this.nextAttemptAtUtcMs);
}

class HealthOutboxCompanion extends UpdateCompanion<HealthOutboxRow> {
  final Value<int> id;
  final Value<HealthRecordKind> kind;
  final Value<String?> deviceId;
  final Value<int> fromUtcMs;
  final Value<int> toUtcMs;
  final Value<int> recordCount;
  final Value<int> enqueuedAtUtcMs;
  final Value<int> attempts;
  final Value<String?> lastError;
  final Value<int?> completedAtUtcMs;
  final Value<OutboxStatus> status;
  final Value<int?> lastAttemptAtUtcMs;
  final Value<int?> nextAttemptAtUtcMs;
  const HealthOutboxCompanion({
    this.id = const Value.absent(),
    this.kind = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.fromUtcMs = const Value.absent(),
    this.toUtcMs = const Value.absent(),
    this.recordCount = const Value.absent(),
    this.enqueuedAtUtcMs = const Value.absent(),
    this.attempts = const Value.absent(),
    this.lastError = const Value.absent(),
    this.completedAtUtcMs = const Value.absent(),
    this.status = const Value.absent(),
    this.lastAttemptAtUtcMs = const Value.absent(),
    this.nextAttemptAtUtcMs = const Value.absent(),
  });
  HealthOutboxCompanion.insert({
    this.id = const Value.absent(),
    required HealthRecordKind kind,
    this.deviceId = const Value.absent(),
    required int fromUtcMs,
    required int toUtcMs,
    required int recordCount,
    required int enqueuedAtUtcMs,
    this.attempts = const Value.absent(),
    this.lastError = const Value.absent(),
    this.completedAtUtcMs = const Value.absent(),
    this.status = const Value.absent(),
    this.lastAttemptAtUtcMs = const Value.absent(),
    this.nextAttemptAtUtcMs = const Value.absent(),
  }) : kind = Value(kind),
       fromUtcMs = Value(fromUtcMs),
       toUtcMs = Value(toUtcMs),
       recordCount = Value(recordCount),
       enqueuedAtUtcMs = Value(enqueuedAtUtcMs);
  static Insertable<HealthOutboxRow> custom({
    Expression<int>? id,
    Expression<String>? kind,
    Expression<String>? deviceId,
    Expression<int>? fromUtcMs,
    Expression<int>? toUtcMs,
    Expression<int>? recordCount,
    Expression<int>? enqueuedAtUtcMs,
    Expression<int>? attempts,
    Expression<String>? lastError,
    Expression<int>? completedAtUtcMs,
    Expression<String>? status,
    Expression<int>? lastAttemptAtUtcMs,
    Expression<int>? nextAttemptAtUtcMs,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (kind != null) 'kind': kind,
      if (deviceId != null) 'device_id': deviceId,
      if (fromUtcMs != null) 'from_utc_ms': fromUtcMs,
      if (toUtcMs != null) 'to_utc_ms': toUtcMs,
      if (recordCount != null) 'record_count': recordCount,
      if (enqueuedAtUtcMs != null) 'enqueued_at_utc_ms': enqueuedAtUtcMs,
      if (attempts != null) 'attempts': attempts,
      if (lastError != null) 'last_error': lastError,
      if (completedAtUtcMs != null) 'completed_at_utc_ms': completedAtUtcMs,
      if (status != null) 'status': status,
      if (lastAttemptAtUtcMs != null)
        'last_attempt_at_utc_ms': lastAttemptAtUtcMs,
      if (nextAttemptAtUtcMs != null)
        'next_attempt_at_utc_ms': nextAttemptAtUtcMs,
    });
  }

  HealthOutboxCompanion copyWith({
    Value<int>? id,
    Value<HealthRecordKind>? kind,
    Value<String?>? deviceId,
    Value<int>? fromUtcMs,
    Value<int>? toUtcMs,
    Value<int>? recordCount,
    Value<int>? enqueuedAtUtcMs,
    Value<int>? attempts,
    Value<String?>? lastError,
    Value<int?>? completedAtUtcMs,
    Value<OutboxStatus>? status,
    Value<int?>? lastAttemptAtUtcMs,
    Value<int?>? nextAttemptAtUtcMs,
  }) {
    return HealthOutboxCompanion(
      id: id ?? this.id,
      kind: kind ?? this.kind,
      deviceId: deviceId ?? this.deviceId,
      fromUtcMs: fromUtcMs ?? this.fromUtcMs,
      toUtcMs: toUtcMs ?? this.toUtcMs,
      recordCount: recordCount ?? this.recordCount,
      enqueuedAtUtcMs: enqueuedAtUtcMs ?? this.enqueuedAtUtcMs,
      attempts: attempts ?? this.attempts,
      lastError: lastError ?? this.lastError,
      completedAtUtcMs: completedAtUtcMs ?? this.completedAtUtcMs,
      status: status ?? this.status,
      lastAttemptAtUtcMs: lastAttemptAtUtcMs ?? this.lastAttemptAtUtcMs,
      nextAttemptAtUtcMs: nextAttemptAtUtcMs ?? this.nextAttemptAtUtcMs,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(
        $HealthOutboxTable.$converterkind.toSql(kind.value),
      );
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (fromUtcMs.present) {
      map['from_utc_ms'] = Variable<int>(fromUtcMs.value);
    }
    if (toUtcMs.present) {
      map['to_utc_ms'] = Variable<int>(toUtcMs.value);
    }
    if (recordCount.present) {
      map['record_count'] = Variable<int>(recordCount.value);
    }
    if (enqueuedAtUtcMs.present) {
      map['enqueued_at_utc_ms'] = Variable<int>(enqueuedAtUtcMs.value);
    }
    if (attempts.present) {
      map['attempts'] = Variable<int>(attempts.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (completedAtUtcMs.present) {
      map['completed_at_utc_ms'] = Variable<int>(completedAtUtcMs.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $HealthOutboxTable.$converterstatus.toSql(status.value),
      );
    }
    if (lastAttemptAtUtcMs.present) {
      map['last_attempt_at_utc_ms'] = Variable<int>(lastAttemptAtUtcMs.value);
    }
    if (nextAttemptAtUtcMs.present) {
      map['next_attempt_at_utc_ms'] = Variable<int>(nextAttemptAtUtcMs.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HealthOutboxCompanion(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('deviceId: $deviceId, ')
          ..write('fromUtcMs: $fromUtcMs, ')
          ..write('toUtcMs: $toUtcMs, ')
          ..write('recordCount: $recordCount, ')
          ..write('enqueuedAtUtcMs: $enqueuedAtUtcMs, ')
          ..write('attempts: $attempts, ')
          ..write('lastError: $lastError, ')
          ..write('completedAtUtcMs: $completedAtUtcMs, ')
          ..write('status: $status, ')
          ..write('lastAttemptAtUtcMs: $lastAttemptAtUtcMs, ')
          ..write('nextAttemptAtUtcMs: $nextAttemptAtUtcMs')
          ..write(')'))
        .toString();
  }
}

class $SourcePrioritiesTable extends SourcePriorities
    with TableInfo<$SourcePrioritiesTable, SourcePriorityRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SourcePrioritiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _metricMeta = const VerificationMeta('metric');
  @override
  late final GeneratedColumn<String> metric = GeneratedColumn<String>(
    'metric',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _priorityMeta = const VerificationMeta(
    'priority',
  );
  @override
  late final GeneratedColumn<int> priority = GeneratedColumn<int>(
    'priority',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [metric, source, priority];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'source_priorities';
  @override
  VerificationContext validateIntegrity(
    Insertable<SourcePriorityRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('metric')) {
      context.handle(
        _metricMeta,
        metric.isAcceptableOrUnknown(data['metric']!, _metricMeta),
      );
    } else if (isInserting) {
      context.missing(_metricMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('priority')) {
      context.handle(
        _priorityMeta,
        priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta),
      );
    } else if (isInserting) {
      context.missing(_priorityMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {metric, source};
  @override
  SourcePriorityRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SourcePriorityRow(
      metric: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}metric'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      priority: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}priority'],
      )!,
    );
  }

  @override
  $SourcePrioritiesTable createAlias(String alias) {
    return $SourcePrioritiesTable(attachedDatabase, alias);
  }
}

class SourcePriorityRow extends DataClass
    implements Insertable<SourcePriorityRow> {
  final String metric;
  final String source;
  final int priority;
  const SourcePriorityRow({
    required this.metric,
    required this.source,
    required this.priority,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['metric'] = Variable<String>(metric);
    map['source'] = Variable<String>(source);
    map['priority'] = Variable<int>(priority);
    return map;
  }

  SourcePrioritiesCompanion toCompanion(bool nullToAbsent) {
    return SourcePrioritiesCompanion(
      metric: Value(metric),
      source: Value(source),
      priority: Value(priority),
    );
  }

  factory SourcePriorityRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SourcePriorityRow(
      metric: serializer.fromJson<String>(json['metric']),
      source: serializer.fromJson<String>(json['source']),
      priority: serializer.fromJson<int>(json['priority']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'metric': serializer.toJson<String>(metric),
      'source': serializer.toJson<String>(source),
      'priority': serializer.toJson<int>(priority),
    };
  }

  SourcePriorityRow copyWith({String? metric, String? source, int? priority}) =>
      SourcePriorityRow(
        metric: metric ?? this.metric,
        source: source ?? this.source,
        priority: priority ?? this.priority,
      );
  SourcePriorityRow copyWithCompanion(SourcePrioritiesCompanion data) {
    return SourcePriorityRow(
      metric: data.metric.present ? data.metric.value : this.metric,
      source: data.source.present ? data.source.value : this.source,
      priority: data.priority.present ? data.priority.value : this.priority,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SourcePriorityRow(')
          ..write('metric: $metric, ')
          ..write('source: $source, ')
          ..write('priority: $priority')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(metric, source, priority);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SourcePriorityRow &&
          other.metric == this.metric &&
          other.source == this.source &&
          other.priority == this.priority);
}

class SourcePrioritiesCompanion extends UpdateCompanion<SourcePriorityRow> {
  final Value<String> metric;
  final Value<String> source;
  final Value<int> priority;
  final Value<int> rowid;
  const SourcePrioritiesCompanion({
    this.metric = const Value.absent(),
    this.source = const Value.absent(),
    this.priority = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SourcePrioritiesCompanion.insert({
    required String metric,
    required String source,
    required int priority,
    this.rowid = const Value.absent(),
  }) : metric = Value(metric),
       source = Value(source),
       priority = Value(priority);
  static Insertable<SourcePriorityRow> custom({
    Expression<String>? metric,
    Expression<String>? source,
    Expression<int>? priority,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (metric != null) 'metric': metric,
      if (source != null) 'source': source,
      if (priority != null) 'priority': priority,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SourcePrioritiesCompanion copyWith({
    Value<String>? metric,
    Value<String>? source,
    Value<int>? priority,
    Value<int>? rowid,
  }) {
    return SourcePrioritiesCompanion(
      metric: metric ?? this.metric,
      source: source ?? this.source,
      priority: priority ?? this.priority,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (metric.present) {
      map['metric'] = Variable<String>(metric.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (priority.present) {
      map['priority'] = Variable<int>(priority.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SourcePrioritiesCompanion(')
          ..write('metric: $metric, ')
          ..write('source: $source, ')
          ..write('priority: $priority, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserProfileTable extends UserProfile
    with TableInfo<$UserProfileTable, UserProfileRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserProfileTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    check: () => const CustomExpression<bool>('id = 1'),
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _birthYearMeta = const VerificationMeta(
    'birthYear',
  );
  @override
  late final GeneratedColumn<int> birthYear = GeneratedColumn<int>(
    'birth_year',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sexMeta = const VerificationMeta('sex');
  @override
  late final GeneratedColumn<String> sex = GeneratedColumn<String>(
    'sex',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _heightCentimetersMeta = const VerificationMeta(
    'heightCentimeters',
  );
  @override
  late final GeneratedColumn<double> heightCentimeters =
      GeneratedColumn<double>(
        'height_centimeters',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _weightKilogramsMeta = const VerificationMeta(
    'weightKilograms',
  );
  @override
  late final GeneratedColumn<double> weightKilograms = GeneratedColumn<double>(
    'weight_kilograms',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _maxHeartRateMeta = const VerificationMeta(
    'maxHeartRate',
  );
  @override
  late final GeneratedColumn<int> maxHeartRate = GeneratedColumn<int>(
    'max_heart_rate',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dailyStepGoalMeta = const VerificationMeta(
    'dailyStepGoal',
  );
  @override
  late final GeneratedColumn<int> dailyStepGoal = GeneratedColumn<int>(
    'daily_step_goal',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtUtcMsMeta = const VerificationMeta(
    'updatedAtUtcMs',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtcMs = GeneratedColumn<int>(
    'updated_at_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    birthYear,
    sex,
    heightCentimeters,
    weightKilograms,
    maxHeartRate,
    dailyStepGoal,
    updatedAtUtcMs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_profile';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserProfileRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('birth_year')) {
      context.handle(
        _birthYearMeta,
        birthYear.isAcceptableOrUnknown(data['birth_year']!, _birthYearMeta),
      );
    }
    if (data.containsKey('sex')) {
      context.handle(
        _sexMeta,
        sex.isAcceptableOrUnknown(data['sex']!, _sexMeta),
      );
    }
    if (data.containsKey('height_centimeters')) {
      context.handle(
        _heightCentimetersMeta,
        heightCentimeters.isAcceptableOrUnknown(
          data['height_centimeters']!,
          _heightCentimetersMeta,
        ),
      );
    }
    if (data.containsKey('weight_kilograms')) {
      context.handle(
        _weightKilogramsMeta,
        weightKilograms.isAcceptableOrUnknown(
          data['weight_kilograms']!,
          _weightKilogramsMeta,
        ),
      );
    }
    if (data.containsKey('max_heart_rate')) {
      context.handle(
        _maxHeartRateMeta,
        maxHeartRate.isAcceptableOrUnknown(
          data['max_heart_rate']!,
          _maxHeartRateMeta,
        ),
      );
    }
    if (data.containsKey('daily_step_goal')) {
      context.handle(
        _dailyStepGoalMeta,
        dailyStepGoal.isAcceptableOrUnknown(
          data['daily_step_goal']!,
          _dailyStepGoalMeta,
        ),
      );
    }
    if (data.containsKey('updated_at_utc_ms')) {
      context.handle(
        _updatedAtUtcMsMeta,
        updatedAtUtcMs.isAcceptableOrUnknown(
          data['updated_at_utc_ms']!,
          _updatedAtUtcMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserProfileRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserProfileRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      birthYear: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}birth_year'],
      ),
      sex: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sex'],
      ),
      heightCentimeters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}height_centimeters'],
      ),
      weightKilograms: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight_kilograms'],
      ),
      maxHeartRate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}max_heart_rate'],
      ),
      dailyStepGoal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daily_step_goal'],
      ),
      updatedAtUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc_ms'],
      )!,
    );
  }

  @override
  $UserProfileTable createAlias(String alias) {
    return $UserProfileTable(attachedDatabase, alias);
  }
}

class UserProfileRow extends DataClass implements Insertable<UserProfileRow> {
  final int id;
  final int? birthYear;
  final String? sex;
  final double? heightCentimeters;
  final double? weightKilograms;
  final int? maxHeartRate;
  final int? dailyStepGoal;
  final int updatedAtUtcMs;
  const UserProfileRow({
    required this.id,
    this.birthYear,
    this.sex,
    this.heightCentimeters,
    this.weightKilograms,
    this.maxHeartRate,
    this.dailyStepGoal,
    required this.updatedAtUtcMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || birthYear != null) {
      map['birth_year'] = Variable<int>(birthYear);
    }
    if (!nullToAbsent || sex != null) {
      map['sex'] = Variable<String>(sex);
    }
    if (!nullToAbsent || heightCentimeters != null) {
      map['height_centimeters'] = Variable<double>(heightCentimeters);
    }
    if (!nullToAbsent || weightKilograms != null) {
      map['weight_kilograms'] = Variable<double>(weightKilograms);
    }
    if (!nullToAbsent || maxHeartRate != null) {
      map['max_heart_rate'] = Variable<int>(maxHeartRate);
    }
    if (!nullToAbsent || dailyStepGoal != null) {
      map['daily_step_goal'] = Variable<int>(dailyStepGoal);
    }
    map['updated_at_utc_ms'] = Variable<int>(updatedAtUtcMs);
    return map;
  }

  UserProfileCompanion toCompanion(bool nullToAbsent) {
    return UserProfileCompanion(
      id: Value(id),
      birthYear: birthYear == null && nullToAbsent
          ? const Value.absent()
          : Value(birthYear),
      sex: sex == null && nullToAbsent ? const Value.absent() : Value(sex),
      heightCentimeters: heightCentimeters == null && nullToAbsent
          ? const Value.absent()
          : Value(heightCentimeters),
      weightKilograms: weightKilograms == null && nullToAbsent
          ? const Value.absent()
          : Value(weightKilograms),
      maxHeartRate: maxHeartRate == null && nullToAbsent
          ? const Value.absent()
          : Value(maxHeartRate),
      dailyStepGoal: dailyStepGoal == null && nullToAbsent
          ? const Value.absent()
          : Value(dailyStepGoal),
      updatedAtUtcMs: Value(updatedAtUtcMs),
    );
  }

  factory UserProfileRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserProfileRow(
      id: serializer.fromJson<int>(json['id']),
      birthYear: serializer.fromJson<int?>(json['birthYear']),
      sex: serializer.fromJson<String?>(json['sex']),
      heightCentimeters: serializer.fromJson<double?>(
        json['heightCentimeters'],
      ),
      weightKilograms: serializer.fromJson<double?>(json['weightKilograms']),
      maxHeartRate: serializer.fromJson<int?>(json['maxHeartRate']),
      dailyStepGoal: serializer.fromJson<int?>(json['dailyStepGoal']),
      updatedAtUtcMs: serializer.fromJson<int>(json['updatedAtUtcMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'birthYear': serializer.toJson<int?>(birthYear),
      'sex': serializer.toJson<String?>(sex),
      'heightCentimeters': serializer.toJson<double?>(heightCentimeters),
      'weightKilograms': serializer.toJson<double?>(weightKilograms),
      'maxHeartRate': serializer.toJson<int?>(maxHeartRate),
      'dailyStepGoal': serializer.toJson<int?>(dailyStepGoal),
      'updatedAtUtcMs': serializer.toJson<int>(updatedAtUtcMs),
    };
  }

  UserProfileRow copyWith({
    int? id,
    Value<int?> birthYear = const Value.absent(),
    Value<String?> sex = const Value.absent(),
    Value<double?> heightCentimeters = const Value.absent(),
    Value<double?> weightKilograms = const Value.absent(),
    Value<int?> maxHeartRate = const Value.absent(),
    Value<int?> dailyStepGoal = const Value.absent(),
    int? updatedAtUtcMs,
  }) => UserProfileRow(
    id: id ?? this.id,
    birthYear: birthYear.present ? birthYear.value : this.birthYear,
    sex: sex.present ? sex.value : this.sex,
    heightCentimeters: heightCentimeters.present
        ? heightCentimeters.value
        : this.heightCentimeters,
    weightKilograms: weightKilograms.present
        ? weightKilograms.value
        : this.weightKilograms,
    maxHeartRate: maxHeartRate.present ? maxHeartRate.value : this.maxHeartRate,
    dailyStepGoal: dailyStepGoal.present
        ? dailyStepGoal.value
        : this.dailyStepGoal,
    updatedAtUtcMs: updatedAtUtcMs ?? this.updatedAtUtcMs,
  );
  UserProfileRow copyWithCompanion(UserProfileCompanion data) {
    return UserProfileRow(
      id: data.id.present ? data.id.value : this.id,
      birthYear: data.birthYear.present ? data.birthYear.value : this.birthYear,
      sex: data.sex.present ? data.sex.value : this.sex,
      heightCentimeters: data.heightCentimeters.present
          ? data.heightCentimeters.value
          : this.heightCentimeters,
      weightKilograms: data.weightKilograms.present
          ? data.weightKilograms.value
          : this.weightKilograms,
      maxHeartRate: data.maxHeartRate.present
          ? data.maxHeartRate.value
          : this.maxHeartRate,
      dailyStepGoal: data.dailyStepGoal.present
          ? data.dailyStepGoal.value
          : this.dailyStepGoal,
      updatedAtUtcMs: data.updatedAtUtcMs.present
          ? data.updatedAtUtcMs.value
          : this.updatedAtUtcMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserProfileRow(')
          ..write('id: $id, ')
          ..write('birthYear: $birthYear, ')
          ..write('sex: $sex, ')
          ..write('heightCentimeters: $heightCentimeters, ')
          ..write('weightKilograms: $weightKilograms, ')
          ..write('maxHeartRate: $maxHeartRate, ')
          ..write('dailyStepGoal: $dailyStepGoal, ')
          ..write('updatedAtUtcMs: $updatedAtUtcMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    birthYear,
    sex,
    heightCentimeters,
    weightKilograms,
    maxHeartRate,
    dailyStepGoal,
    updatedAtUtcMs,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserProfileRow &&
          other.id == this.id &&
          other.birthYear == this.birthYear &&
          other.sex == this.sex &&
          other.heightCentimeters == this.heightCentimeters &&
          other.weightKilograms == this.weightKilograms &&
          other.maxHeartRate == this.maxHeartRate &&
          other.dailyStepGoal == this.dailyStepGoal &&
          other.updatedAtUtcMs == this.updatedAtUtcMs);
}

class UserProfileCompanion extends UpdateCompanion<UserProfileRow> {
  final Value<int> id;
  final Value<int?> birthYear;
  final Value<String?> sex;
  final Value<double?> heightCentimeters;
  final Value<double?> weightKilograms;
  final Value<int?> maxHeartRate;
  final Value<int?> dailyStepGoal;
  final Value<int> updatedAtUtcMs;
  const UserProfileCompanion({
    this.id = const Value.absent(),
    this.birthYear = const Value.absent(),
    this.sex = const Value.absent(),
    this.heightCentimeters = const Value.absent(),
    this.weightKilograms = const Value.absent(),
    this.maxHeartRate = const Value.absent(),
    this.dailyStepGoal = const Value.absent(),
    this.updatedAtUtcMs = const Value.absent(),
  });
  UserProfileCompanion.insert({
    this.id = const Value.absent(),
    this.birthYear = const Value.absent(),
    this.sex = const Value.absent(),
    this.heightCentimeters = const Value.absent(),
    this.weightKilograms = const Value.absent(),
    this.maxHeartRate = const Value.absent(),
    this.dailyStepGoal = const Value.absent(),
    required int updatedAtUtcMs,
  }) : updatedAtUtcMs = Value(updatedAtUtcMs);
  static Insertable<UserProfileRow> custom({
    Expression<int>? id,
    Expression<int>? birthYear,
    Expression<String>? sex,
    Expression<double>? heightCentimeters,
    Expression<double>? weightKilograms,
    Expression<int>? maxHeartRate,
    Expression<int>? dailyStepGoal,
    Expression<int>? updatedAtUtcMs,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (birthYear != null) 'birth_year': birthYear,
      if (sex != null) 'sex': sex,
      if (heightCentimeters != null) 'height_centimeters': heightCentimeters,
      if (weightKilograms != null) 'weight_kilograms': weightKilograms,
      if (maxHeartRate != null) 'max_heart_rate': maxHeartRate,
      if (dailyStepGoal != null) 'daily_step_goal': dailyStepGoal,
      if (updatedAtUtcMs != null) 'updated_at_utc_ms': updatedAtUtcMs,
    });
  }

  UserProfileCompanion copyWith({
    Value<int>? id,
    Value<int?>? birthYear,
    Value<String?>? sex,
    Value<double?>? heightCentimeters,
    Value<double?>? weightKilograms,
    Value<int?>? maxHeartRate,
    Value<int?>? dailyStepGoal,
    Value<int>? updatedAtUtcMs,
  }) {
    return UserProfileCompanion(
      id: id ?? this.id,
      birthYear: birthYear ?? this.birthYear,
      sex: sex ?? this.sex,
      heightCentimeters: heightCentimeters ?? this.heightCentimeters,
      weightKilograms: weightKilograms ?? this.weightKilograms,
      maxHeartRate: maxHeartRate ?? this.maxHeartRate,
      dailyStepGoal: dailyStepGoal ?? this.dailyStepGoal,
      updatedAtUtcMs: updatedAtUtcMs ?? this.updatedAtUtcMs,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (birthYear.present) {
      map['birth_year'] = Variable<int>(birthYear.value);
    }
    if (sex.present) {
      map['sex'] = Variable<String>(sex.value);
    }
    if (heightCentimeters.present) {
      map['height_centimeters'] = Variable<double>(heightCentimeters.value);
    }
    if (weightKilograms.present) {
      map['weight_kilograms'] = Variable<double>(weightKilograms.value);
    }
    if (maxHeartRate.present) {
      map['max_heart_rate'] = Variable<int>(maxHeartRate.value);
    }
    if (dailyStepGoal.present) {
      map['daily_step_goal'] = Variable<int>(dailyStepGoal.value);
    }
    if (updatedAtUtcMs.present) {
      map['updated_at_utc_ms'] = Variable<int>(updatedAtUtcMs.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserProfileCompanion(')
          ..write('id: $id, ')
          ..write('birthYear: $birthYear, ')
          ..write('sex: $sex, ')
          ..write('heightCentimeters: $heightCentimeters, ')
          ..write('weightKilograms: $weightKilograms, ')
          ..write('maxHeartRate: $maxHeartRate, ')
          ..write('dailyStepGoal: $dailyStepGoal, ')
          ..write('updatedAtUtcMs: $updatedAtUtcMs')
          ..write(')'))
        .toString();
  }
}

class $ImportedSleepSessionsTable extends ImportedSleepSessions
    with TableInfo<$ImportedSleepSessionsTable, ImportedSleepSessionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ImportedSleepSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _recordIdMeta = const VerificationMeta(
    'recordId',
  );
  @override
  late final GeneratedColumn<String> recordId = GeneratedColumn<String>(
    'record_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startUtcMsMeta = const VerificationMeta(
    'startUtcMs',
  );
  @override
  late final GeneratedColumn<int> startUtcMs = GeneratedColumn<int>(
    'start_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endUtcMsMeta = const VerificationMeta(
    'endUtcMs',
  );
  @override
  late final GeneratedColumn<int> endUtcMs = GeneratedColumn<int>(
    'end_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _offsetMinutesMeta = const VerificationMeta(
    'offsetMinutes',
  );
  @override
  late final GeneratedColumn<int> offsetMinutes = GeneratedColumn<int>(
    'offset_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _importedAtUtcMsMeta = const VerificationMeta(
    'importedAtUtcMs',
  );
  @override
  late final GeneratedColumn<int> importedAtUtcMs = GeneratedColumn<int>(
    'imported_at_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    recordId,
    source,
    startUtcMs,
    endUtcMs,
    offsetMinutes,
    importedAtUtcMs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'imported_sleep_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<ImportedSleepSessionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('record_id')) {
      context.handle(
        _recordIdMeta,
        recordId.isAcceptableOrUnknown(data['record_id']!, _recordIdMeta),
      );
    } else if (isInserting) {
      context.missing(_recordIdMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('start_utc_ms')) {
      context.handle(
        _startUtcMsMeta,
        startUtcMs.isAcceptableOrUnknown(
          data['start_utc_ms']!,
          _startUtcMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startUtcMsMeta);
    }
    if (data.containsKey('end_utc_ms')) {
      context.handle(
        _endUtcMsMeta,
        endUtcMs.isAcceptableOrUnknown(data['end_utc_ms']!, _endUtcMsMeta),
      );
    } else if (isInserting) {
      context.missing(_endUtcMsMeta);
    }
    if (data.containsKey('offset_minutes')) {
      context.handle(
        _offsetMinutesMeta,
        offsetMinutes.isAcceptableOrUnknown(
          data['offset_minutes']!,
          _offsetMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_offsetMinutesMeta);
    }
    if (data.containsKey('imported_at_utc_ms')) {
      context.handle(
        _importedAtUtcMsMeta,
        importedAtUtcMs.isAcceptableOrUnknown(
          data['imported_at_utc_ms']!,
          _importedAtUtcMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_importedAtUtcMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {recordId};
  @override
  ImportedSleepSessionRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ImportedSleepSessionRow(
      recordId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}record_id'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      startUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_utc_ms'],
      )!,
      endUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_utc_ms'],
      )!,
      offsetMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}offset_minutes'],
      )!,
      importedAtUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}imported_at_utc_ms'],
      )!,
    );
  }

  @override
  $ImportedSleepSessionsTable createAlias(String alias) {
    return $ImportedSleepSessionsTable(attachedDatabase, alias);
  }
}

class ImportedSleepSessionRow extends DataClass
    implements Insertable<ImportedSleepSessionRow> {
  final String recordId;
  final String source;
  final int startUtcMs;
  final int endUtcMs;
  final int offsetMinutes;
  final int importedAtUtcMs;
  const ImportedSleepSessionRow({
    required this.recordId,
    required this.source,
    required this.startUtcMs,
    required this.endUtcMs,
    required this.offsetMinutes,
    required this.importedAtUtcMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['record_id'] = Variable<String>(recordId);
    map['source'] = Variable<String>(source);
    map['start_utc_ms'] = Variable<int>(startUtcMs);
    map['end_utc_ms'] = Variable<int>(endUtcMs);
    map['offset_minutes'] = Variable<int>(offsetMinutes);
    map['imported_at_utc_ms'] = Variable<int>(importedAtUtcMs);
    return map;
  }

  ImportedSleepSessionsCompanion toCompanion(bool nullToAbsent) {
    return ImportedSleepSessionsCompanion(
      recordId: Value(recordId),
      source: Value(source),
      startUtcMs: Value(startUtcMs),
      endUtcMs: Value(endUtcMs),
      offsetMinutes: Value(offsetMinutes),
      importedAtUtcMs: Value(importedAtUtcMs),
    );
  }

  factory ImportedSleepSessionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ImportedSleepSessionRow(
      recordId: serializer.fromJson<String>(json['recordId']),
      source: serializer.fromJson<String>(json['source']),
      startUtcMs: serializer.fromJson<int>(json['startUtcMs']),
      endUtcMs: serializer.fromJson<int>(json['endUtcMs']),
      offsetMinutes: serializer.fromJson<int>(json['offsetMinutes']),
      importedAtUtcMs: serializer.fromJson<int>(json['importedAtUtcMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'recordId': serializer.toJson<String>(recordId),
      'source': serializer.toJson<String>(source),
      'startUtcMs': serializer.toJson<int>(startUtcMs),
      'endUtcMs': serializer.toJson<int>(endUtcMs),
      'offsetMinutes': serializer.toJson<int>(offsetMinutes),
      'importedAtUtcMs': serializer.toJson<int>(importedAtUtcMs),
    };
  }

  ImportedSleepSessionRow copyWith({
    String? recordId,
    String? source,
    int? startUtcMs,
    int? endUtcMs,
    int? offsetMinutes,
    int? importedAtUtcMs,
  }) => ImportedSleepSessionRow(
    recordId: recordId ?? this.recordId,
    source: source ?? this.source,
    startUtcMs: startUtcMs ?? this.startUtcMs,
    endUtcMs: endUtcMs ?? this.endUtcMs,
    offsetMinutes: offsetMinutes ?? this.offsetMinutes,
    importedAtUtcMs: importedAtUtcMs ?? this.importedAtUtcMs,
  );
  ImportedSleepSessionRow copyWithCompanion(
    ImportedSleepSessionsCompanion data,
  ) {
    return ImportedSleepSessionRow(
      recordId: data.recordId.present ? data.recordId.value : this.recordId,
      source: data.source.present ? data.source.value : this.source,
      startUtcMs: data.startUtcMs.present
          ? data.startUtcMs.value
          : this.startUtcMs,
      endUtcMs: data.endUtcMs.present ? data.endUtcMs.value : this.endUtcMs,
      offsetMinutes: data.offsetMinutes.present
          ? data.offsetMinutes.value
          : this.offsetMinutes,
      importedAtUtcMs: data.importedAtUtcMs.present
          ? data.importedAtUtcMs.value
          : this.importedAtUtcMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ImportedSleepSessionRow(')
          ..write('recordId: $recordId, ')
          ..write('source: $source, ')
          ..write('startUtcMs: $startUtcMs, ')
          ..write('endUtcMs: $endUtcMs, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('importedAtUtcMs: $importedAtUtcMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    recordId,
    source,
    startUtcMs,
    endUtcMs,
    offsetMinutes,
    importedAtUtcMs,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ImportedSleepSessionRow &&
          other.recordId == this.recordId &&
          other.source == this.source &&
          other.startUtcMs == this.startUtcMs &&
          other.endUtcMs == this.endUtcMs &&
          other.offsetMinutes == this.offsetMinutes &&
          other.importedAtUtcMs == this.importedAtUtcMs);
}

class ImportedSleepSessionsCompanion
    extends UpdateCompanion<ImportedSleepSessionRow> {
  final Value<String> recordId;
  final Value<String> source;
  final Value<int> startUtcMs;
  final Value<int> endUtcMs;
  final Value<int> offsetMinutes;
  final Value<int> importedAtUtcMs;
  final Value<int> rowid;
  const ImportedSleepSessionsCompanion({
    this.recordId = const Value.absent(),
    this.source = const Value.absent(),
    this.startUtcMs = const Value.absent(),
    this.endUtcMs = const Value.absent(),
    this.offsetMinutes = const Value.absent(),
    this.importedAtUtcMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ImportedSleepSessionsCompanion.insert({
    required String recordId,
    required String source,
    required int startUtcMs,
    required int endUtcMs,
    required int offsetMinutes,
    required int importedAtUtcMs,
    this.rowid = const Value.absent(),
  }) : recordId = Value(recordId),
       source = Value(source),
       startUtcMs = Value(startUtcMs),
       endUtcMs = Value(endUtcMs),
       offsetMinutes = Value(offsetMinutes),
       importedAtUtcMs = Value(importedAtUtcMs);
  static Insertable<ImportedSleepSessionRow> custom({
    Expression<String>? recordId,
    Expression<String>? source,
    Expression<int>? startUtcMs,
    Expression<int>? endUtcMs,
    Expression<int>? offsetMinutes,
    Expression<int>? importedAtUtcMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (recordId != null) 'record_id': recordId,
      if (source != null) 'source': source,
      if (startUtcMs != null) 'start_utc_ms': startUtcMs,
      if (endUtcMs != null) 'end_utc_ms': endUtcMs,
      if (offsetMinutes != null) 'offset_minutes': offsetMinutes,
      if (importedAtUtcMs != null) 'imported_at_utc_ms': importedAtUtcMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ImportedSleepSessionsCompanion copyWith({
    Value<String>? recordId,
    Value<String>? source,
    Value<int>? startUtcMs,
    Value<int>? endUtcMs,
    Value<int>? offsetMinutes,
    Value<int>? importedAtUtcMs,
    Value<int>? rowid,
  }) {
    return ImportedSleepSessionsCompanion(
      recordId: recordId ?? this.recordId,
      source: source ?? this.source,
      startUtcMs: startUtcMs ?? this.startUtcMs,
      endUtcMs: endUtcMs ?? this.endUtcMs,
      offsetMinutes: offsetMinutes ?? this.offsetMinutes,
      importedAtUtcMs: importedAtUtcMs ?? this.importedAtUtcMs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (recordId.present) {
      map['record_id'] = Variable<String>(recordId.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (startUtcMs.present) {
      map['start_utc_ms'] = Variable<int>(startUtcMs.value);
    }
    if (endUtcMs.present) {
      map['end_utc_ms'] = Variable<int>(endUtcMs.value);
    }
    if (offsetMinutes.present) {
      map['offset_minutes'] = Variable<int>(offsetMinutes.value);
    }
    if (importedAtUtcMs.present) {
      map['imported_at_utc_ms'] = Variable<int>(importedAtUtcMs.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ImportedSleepSessionsCompanion(')
          ..write('recordId: $recordId, ')
          ..write('source: $source, ')
          ..write('startUtcMs: $startUtcMs, ')
          ..write('endUtcMs: $endUtcMs, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('importedAtUtcMs: $importedAtUtcMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ImportedSleepStagesTable extends ImportedSleepStages
    with TableInfo<$ImportedSleepStagesTable, ImportedSleepStageRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ImportedSleepStagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _recordIdMeta = const VerificationMeta(
    'recordId',
  );
  @override
  late final GeneratedColumn<String> recordId = GeneratedColumn<String>(
    'record_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES imported_sleep_sessions (record_id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _startUtcMsMeta = const VerificationMeta(
    'startUtcMs',
  );
  @override
  late final GeneratedColumn<int> startUtcMs = GeneratedColumn<int>(
    'start_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endUtcMsMeta = const VerificationMeta(
    'endUtcMs',
  );
  @override
  late final GeneratedColumn<int> endUtcMs = GeneratedColumn<int>(
    'end_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<SleepStage, String> stage =
      GeneratedColumn<String>(
        'stage',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<SleepStage>($ImportedSleepStagesTable.$converterstage);
  @override
  List<GeneratedColumn> get $columns => [recordId, startUtcMs, endUtcMs, stage];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'imported_sleep_stages';
  @override
  VerificationContext validateIntegrity(
    Insertable<ImportedSleepStageRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('record_id')) {
      context.handle(
        _recordIdMeta,
        recordId.isAcceptableOrUnknown(data['record_id']!, _recordIdMeta),
      );
    } else if (isInserting) {
      context.missing(_recordIdMeta);
    }
    if (data.containsKey('start_utc_ms')) {
      context.handle(
        _startUtcMsMeta,
        startUtcMs.isAcceptableOrUnknown(
          data['start_utc_ms']!,
          _startUtcMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startUtcMsMeta);
    }
    if (data.containsKey('end_utc_ms')) {
      context.handle(
        _endUtcMsMeta,
        endUtcMs.isAcceptableOrUnknown(data['end_utc_ms']!, _endUtcMsMeta),
      );
    } else if (isInserting) {
      context.missing(_endUtcMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {recordId, startUtcMs};
  @override
  ImportedSleepStageRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ImportedSleepStageRow(
      recordId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}record_id'],
      )!,
      startUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_utc_ms'],
      )!,
      endUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_utc_ms'],
      )!,
      stage: $ImportedSleepStagesTable.$converterstage.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}stage'],
        )!,
      ),
    );
  }

  @override
  $ImportedSleepStagesTable createAlias(String alias) {
    return $ImportedSleepStagesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<SleepStage, String, String> $converterstage =
      const EnumNameConverter<SleepStage>(SleepStage.values);
}

class ImportedSleepStageRow extends DataClass
    implements Insertable<ImportedSleepStageRow> {
  final String recordId;
  final int startUtcMs;
  final int endUtcMs;
  final SleepStage stage;
  const ImportedSleepStageRow({
    required this.recordId,
    required this.startUtcMs,
    required this.endUtcMs,
    required this.stage,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['record_id'] = Variable<String>(recordId);
    map['start_utc_ms'] = Variable<int>(startUtcMs);
    map['end_utc_ms'] = Variable<int>(endUtcMs);
    {
      map['stage'] = Variable<String>(
        $ImportedSleepStagesTable.$converterstage.toSql(stage),
      );
    }
    return map;
  }

  ImportedSleepStagesCompanion toCompanion(bool nullToAbsent) {
    return ImportedSleepStagesCompanion(
      recordId: Value(recordId),
      startUtcMs: Value(startUtcMs),
      endUtcMs: Value(endUtcMs),
      stage: Value(stage),
    );
  }

  factory ImportedSleepStageRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ImportedSleepStageRow(
      recordId: serializer.fromJson<String>(json['recordId']),
      startUtcMs: serializer.fromJson<int>(json['startUtcMs']),
      endUtcMs: serializer.fromJson<int>(json['endUtcMs']),
      stage: $ImportedSleepStagesTable.$converterstage.fromJson(
        serializer.fromJson<String>(json['stage']),
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'recordId': serializer.toJson<String>(recordId),
      'startUtcMs': serializer.toJson<int>(startUtcMs),
      'endUtcMs': serializer.toJson<int>(endUtcMs),
      'stage': serializer.toJson<String>(
        $ImportedSleepStagesTable.$converterstage.toJson(stage),
      ),
    };
  }

  ImportedSleepStageRow copyWith({
    String? recordId,
    int? startUtcMs,
    int? endUtcMs,
    SleepStage? stage,
  }) => ImportedSleepStageRow(
    recordId: recordId ?? this.recordId,
    startUtcMs: startUtcMs ?? this.startUtcMs,
    endUtcMs: endUtcMs ?? this.endUtcMs,
    stage: stage ?? this.stage,
  );
  ImportedSleepStageRow copyWithCompanion(ImportedSleepStagesCompanion data) {
    return ImportedSleepStageRow(
      recordId: data.recordId.present ? data.recordId.value : this.recordId,
      startUtcMs: data.startUtcMs.present
          ? data.startUtcMs.value
          : this.startUtcMs,
      endUtcMs: data.endUtcMs.present ? data.endUtcMs.value : this.endUtcMs,
      stage: data.stage.present ? data.stage.value : this.stage,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ImportedSleepStageRow(')
          ..write('recordId: $recordId, ')
          ..write('startUtcMs: $startUtcMs, ')
          ..write('endUtcMs: $endUtcMs, ')
          ..write('stage: $stage')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(recordId, startUtcMs, endUtcMs, stage);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ImportedSleepStageRow &&
          other.recordId == this.recordId &&
          other.startUtcMs == this.startUtcMs &&
          other.endUtcMs == this.endUtcMs &&
          other.stage == this.stage);
}

class ImportedSleepStagesCompanion
    extends UpdateCompanion<ImportedSleepStageRow> {
  final Value<String> recordId;
  final Value<int> startUtcMs;
  final Value<int> endUtcMs;
  final Value<SleepStage> stage;
  final Value<int> rowid;
  const ImportedSleepStagesCompanion({
    this.recordId = const Value.absent(),
    this.startUtcMs = const Value.absent(),
    this.endUtcMs = const Value.absent(),
    this.stage = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ImportedSleepStagesCompanion.insert({
    required String recordId,
    required int startUtcMs,
    required int endUtcMs,
    required SleepStage stage,
    this.rowid = const Value.absent(),
  }) : recordId = Value(recordId),
       startUtcMs = Value(startUtcMs),
       endUtcMs = Value(endUtcMs),
       stage = Value(stage);
  static Insertable<ImportedSleepStageRow> custom({
    Expression<String>? recordId,
    Expression<int>? startUtcMs,
    Expression<int>? endUtcMs,
    Expression<String>? stage,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (recordId != null) 'record_id': recordId,
      if (startUtcMs != null) 'start_utc_ms': startUtcMs,
      if (endUtcMs != null) 'end_utc_ms': endUtcMs,
      if (stage != null) 'stage': stage,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ImportedSleepStagesCompanion copyWith({
    Value<String>? recordId,
    Value<int>? startUtcMs,
    Value<int>? endUtcMs,
    Value<SleepStage>? stage,
    Value<int>? rowid,
  }) {
    return ImportedSleepStagesCompanion(
      recordId: recordId ?? this.recordId,
      startUtcMs: startUtcMs ?? this.startUtcMs,
      endUtcMs: endUtcMs ?? this.endUtcMs,
      stage: stage ?? this.stage,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (recordId.present) {
      map['record_id'] = Variable<String>(recordId.value);
    }
    if (startUtcMs.present) {
      map['start_utc_ms'] = Variable<int>(startUtcMs.value);
    }
    if (endUtcMs.present) {
      map['end_utc_ms'] = Variable<int>(endUtcMs.value);
    }
    if (stage.present) {
      map['stage'] = Variable<String>(
        $ImportedSleepStagesTable.$converterstage.toSql(stage.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ImportedSleepStagesCompanion(')
          ..write('recordId: $recordId, ')
          ..write('startUtcMs: $startUtcMs, ')
          ..write('endUtcMs: $endUtcMs, ')
          ..write('stage: $stage, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HealthReadsTable extends HealthReads
    with TableInfo<$HealthReadsTable, HealthReadRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HealthReadsTable(this.attachedDatabase, [this._alias]);
  @override
  late final GeneratedColumnWithTypeConverter<HealthRecordKind, String> kind =
      GeneratedColumn<String>(
        'kind',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<HealthRecordKind>($HealthReadsTable.$converterkind);
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _lastReadAtUtcMsMeta = const VerificationMeta(
    'lastReadAtUtcMs',
  );
  @override
  late final GeneratedColumn<int> lastReadAtUtcMs = GeneratedColumn<int>(
    'last_read_at_utc_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [kind, enabled, lastReadAtUtcMs];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'health_reads';
  @override
  VerificationContext validateIntegrity(
    Insertable<HealthReadRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    if (data.containsKey('last_read_at_utc_ms')) {
      context.handle(
        _lastReadAtUtcMsMeta,
        lastReadAtUtcMs.isAcceptableOrUnknown(
          data['last_read_at_utc_ms']!,
          _lastReadAtUtcMsMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {kind};
  @override
  HealthReadRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HealthReadRow(
      kind: $HealthReadsTable.$converterkind.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}kind'],
        )!,
      ),
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
      lastReadAtUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_read_at_utc_ms'],
      ),
    );
  }

  @override
  $HealthReadsTable createAlias(String alias) {
    return $HealthReadsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<HealthRecordKind, String, String> $converterkind =
      const EnumNameConverter<HealthRecordKind>(HealthRecordKind.values);
}

class HealthReadRow extends DataClass implements Insertable<HealthReadRow> {
  final HealthRecordKind kind;
  final bool enabled;
  final int? lastReadAtUtcMs;
  const HealthReadRow({
    required this.kind,
    required this.enabled,
    this.lastReadAtUtcMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    {
      map['kind'] = Variable<String>(
        $HealthReadsTable.$converterkind.toSql(kind),
      );
    }
    map['enabled'] = Variable<bool>(enabled);
    if (!nullToAbsent || lastReadAtUtcMs != null) {
      map['last_read_at_utc_ms'] = Variable<int>(lastReadAtUtcMs);
    }
    return map;
  }

  HealthReadsCompanion toCompanion(bool nullToAbsent) {
    return HealthReadsCompanion(
      kind: Value(kind),
      enabled: Value(enabled),
      lastReadAtUtcMs: lastReadAtUtcMs == null && nullToAbsent
          ? const Value.absent()
          : Value(lastReadAtUtcMs),
    );
  }

  factory HealthReadRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HealthReadRow(
      kind: $HealthReadsTable.$converterkind.fromJson(
        serializer.fromJson<String>(json['kind']),
      ),
      enabled: serializer.fromJson<bool>(json['enabled']),
      lastReadAtUtcMs: serializer.fromJson<int?>(json['lastReadAtUtcMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'kind': serializer.toJson<String>(
        $HealthReadsTable.$converterkind.toJson(kind),
      ),
      'enabled': serializer.toJson<bool>(enabled),
      'lastReadAtUtcMs': serializer.toJson<int?>(lastReadAtUtcMs),
    };
  }

  HealthReadRow copyWith({
    HealthRecordKind? kind,
    bool? enabled,
    Value<int?> lastReadAtUtcMs = const Value.absent(),
  }) => HealthReadRow(
    kind: kind ?? this.kind,
    enabled: enabled ?? this.enabled,
    lastReadAtUtcMs: lastReadAtUtcMs.present
        ? lastReadAtUtcMs.value
        : this.lastReadAtUtcMs,
  );
  HealthReadRow copyWithCompanion(HealthReadsCompanion data) {
    return HealthReadRow(
      kind: data.kind.present ? data.kind.value : this.kind,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      lastReadAtUtcMs: data.lastReadAtUtcMs.present
          ? data.lastReadAtUtcMs.value
          : this.lastReadAtUtcMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HealthReadRow(')
          ..write('kind: $kind, ')
          ..write('enabled: $enabled, ')
          ..write('lastReadAtUtcMs: $lastReadAtUtcMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(kind, enabled, lastReadAtUtcMs);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HealthReadRow &&
          other.kind == this.kind &&
          other.enabled == this.enabled &&
          other.lastReadAtUtcMs == this.lastReadAtUtcMs);
}

class HealthReadsCompanion extends UpdateCompanion<HealthReadRow> {
  final Value<HealthRecordKind> kind;
  final Value<bool> enabled;
  final Value<int?> lastReadAtUtcMs;
  final Value<int> rowid;
  const HealthReadsCompanion({
    this.kind = const Value.absent(),
    this.enabled = const Value.absent(),
    this.lastReadAtUtcMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HealthReadsCompanion.insert({
    required HealthRecordKind kind,
    this.enabled = const Value.absent(),
    this.lastReadAtUtcMs = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : kind = Value(kind);
  static Insertable<HealthReadRow> custom({
    Expression<String>? kind,
    Expression<bool>? enabled,
    Expression<int>? lastReadAtUtcMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (kind != null) 'kind': kind,
      if (enabled != null) 'enabled': enabled,
      if (lastReadAtUtcMs != null) 'last_read_at_utc_ms': lastReadAtUtcMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HealthReadsCompanion copyWith({
    Value<HealthRecordKind>? kind,
    Value<bool>? enabled,
    Value<int?>? lastReadAtUtcMs,
    Value<int>? rowid,
  }) {
    return HealthReadsCompanion(
      kind: kind ?? this.kind,
      enabled: enabled ?? this.enabled,
      lastReadAtUtcMs: lastReadAtUtcMs ?? this.lastReadAtUtcMs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (kind.present) {
      map['kind'] = Variable<String>(
        $HealthReadsTable.$converterkind.toSql(kind.value),
      );
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (lastReadAtUtcMs.present) {
      map['last_read_at_utc_ms'] = Variable<int>(lastReadAtUtcMs.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HealthReadsCompanion(')
          ..write('kind: $kind, ')
          ..write('enabled: $enabled, ')
          ..write('lastReadAtUtcMs: $lastReadAtUtcMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ImportedWorkoutsTable extends ImportedWorkouts
    with TableInfo<$ImportedWorkoutsTable, ImportedWorkoutRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ImportedWorkoutsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _recordIdMeta = const VerificationMeta(
    'recordId',
  );
  @override
  late final GeneratedColumn<String> recordId = GeneratedColumn<String>(
    'record_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _activityTypeMeta = const VerificationMeta(
    'activityType',
  );
  @override
  late final GeneratedColumn<String> activityType = GeneratedColumn<String>(
    'activity_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startUtcMsMeta = const VerificationMeta(
    'startUtcMs',
  );
  @override
  late final GeneratedColumn<int> startUtcMs = GeneratedColumn<int>(
    'start_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endUtcMsMeta = const VerificationMeta(
    'endUtcMs',
  );
  @override
  late final GeneratedColumn<int> endUtcMs = GeneratedColumn<int>(
    'end_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _offsetMinutesMeta = const VerificationMeta(
    'offsetMinutes',
  );
  @override
  late final GeneratedColumn<int> offsetMinutes = GeneratedColumn<int>(
    'offset_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _importedAtUtcMsMeta = const VerificationMeta(
    'importedAtUtcMs',
  );
  @override
  late final GeneratedColumn<int> importedAtUtcMs = GeneratedColumn<int>(
    'imported_at_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _effortRatingMeta = const VerificationMeta(
    'effortRating',
  );
  @override
  late final GeneratedColumn<int> effortRating = GeneratedColumn<int>(
    'effort_rating',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    recordId,
    source,
    activityType,
    startUtcMs,
    endUtcMs,
    offsetMinutes,
    importedAtUtcMs,
    effortRating,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'imported_workouts';
  @override
  VerificationContext validateIntegrity(
    Insertable<ImportedWorkoutRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('record_id')) {
      context.handle(
        _recordIdMeta,
        recordId.isAcceptableOrUnknown(data['record_id']!, _recordIdMeta),
      );
    } else if (isInserting) {
      context.missing(_recordIdMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('activity_type')) {
      context.handle(
        _activityTypeMeta,
        activityType.isAcceptableOrUnknown(
          data['activity_type']!,
          _activityTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_activityTypeMeta);
    }
    if (data.containsKey('start_utc_ms')) {
      context.handle(
        _startUtcMsMeta,
        startUtcMs.isAcceptableOrUnknown(
          data['start_utc_ms']!,
          _startUtcMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startUtcMsMeta);
    }
    if (data.containsKey('end_utc_ms')) {
      context.handle(
        _endUtcMsMeta,
        endUtcMs.isAcceptableOrUnknown(data['end_utc_ms']!, _endUtcMsMeta),
      );
    } else if (isInserting) {
      context.missing(_endUtcMsMeta);
    }
    if (data.containsKey('offset_minutes')) {
      context.handle(
        _offsetMinutesMeta,
        offsetMinutes.isAcceptableOrUnknown(
          data['offset_minutes']!,
          _offsetMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_offsetMinutesMeta);
    }
    if (data.containsKey('imported_at_utc_ms')) {
      context.handle(
        _importedAtUtcMsMeta,
        importedAtUtcMs.isAcceptableOrUnknown(
          data['imported_at_utc_ms']!,
          _importedAtUtcMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_importedAtUtcMsMeta);
    }
    if (data.containsKey('effort_rating')) {
      context.handle(
        _effortRatingMeta,
        effortRating.isAcceptableOrUnknown(
          data['effort_rating']!,
          _effortRatingMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {recordId};
  @override
  ImportedWorkoutRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ImportedWorkoutRow(
      recordId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}record_id'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      activityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}activity_type'],
      )!,
      startUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_utc_ms'],
      )!,
      endUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_utc_ms'],
      )!,
      offsetMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}offset_minutes'],
      )!,
      importedAtUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}imported_at_utc_ms'],
      )!,
      effortRating: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}effort_rating'],
      ),
    );
  }

  @override
  $ImportedWorkoutsTable createAlias(String alias) {
    return $ImportedWorkoutsTable(attachedDatabase, alias);
  }
}

class ImportedWorkoutRow extends DataClass
    implements Insertable<ImportedWorkoutRow> {
  final String recordId;
  final String source;
  final String activityType;
  final int startUtcMs;
  final int endUtcMs;
  final int offsetMinutes;
  final int importedAtUtcMs;
  final int? effortRating;
  const ImportedWorkoutRow({
    required this.recordId,
    required this.source,
    required this.activityType,
    required this.startUtcMs,
    required this.endUtcMs,
    required this.offsetMinutes,
    required this.importedAtUtcMs,
    this.effortRating,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['record_id'] = Variable<String>(recordId);
    map['source'] = Variable<String>(source);
    map['activity_type'] = Variable<String>(activityType);
    map['start_utc_ms'] = Variable<int>(startUtcMs);
    map['end_utc_ms'] = Variable<int>(endUtcMs);
    map['offset_minutes'] = Variable<int>(offsetMinutes);
    map['imported_at_utc_ms'] = Variable<int>(importedAtUtcMs);
    if (!nullToAbsent || effortRating != null) {
      map['effort_rating'] = Variable<int>(effortRating);
    }
    return map;
  }

  ImportedWorkoutsCompanion toCompanion(bool nullToAbsent) {
    return ImportedWorkoutsCompanion(
      recordId: Value(recordId),
      source: Value(source),
      activityType: Value(activityType),
      startUtcMs: Value(startUtcMs),
      endUtcMs: Value(endUtcMs),
      offsetMinutes: Value(offsetMinutes),
      importedAtUtcMs: Value(importedAtUtcMs),
      effortRating: effortRating == null && nullToAbsent
          ? const Value.absent()
          : Value(effortRating),
    );
  }

  factory ImportedWorkoutRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ImportedWorkoutRow(
      recordId: serializer.fromJson<String>(json['recordId']),
      source: serializer.fromJson<String>(json['source']),
      activityType: serializer.fromJson<String>(json['activityType']),
      startUtcMs: serializer.fromJson<int>(json['startUtcMs']),
      endUtcMs: serializer.fromJson<int>(json['endUtcMs']),
      offsetMinutes: serializer.fromJson<int>(json['offsetMinutes']),
      importedAtUtcMs: serializer.fromJson<int>(json['importedAtUtcMs']),
      effortRating: serializer.fromJson<int?>(json['effortRating']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'recordId': serializer.toJson<String>(recordId),
      'source': serializer.toJson<String>(source),
      'activityType': serializer.toJson<String>(activityType),
      'startUtcMs': serializer.toJson<int>(startUtcMs),
      'endUtcMs': serializer.toJson<int>(endUtcMs),
      'offsetMinutes': serializer.toJson<int>(offsetMinutes),
      'importedAtUtcMs': serializer.toJson<int>(importedAtUtcMs),
      'effortRating': serializer.toJson<int?>(effortRating),
    };
  }

  ImportedWorkoutRow copyWith({
    String? recordId,
    String? source,
    String? activityType,
    int? startUtcMs,
    int? endUtcMs,
    int? offsetMinutes,
    int? importedAtUtcMs,
    Value<int?> effortRating = const Value.absent(),
  }) => ImportedWorkoutRow(
    recordId: recordId ?? this.recordId,
    source: source ?? this.source,
    activityType: activityType ?? this.activityType,
    startUtcMs: startUtcMs ?? this.startUtcMs,
    endUtcMs: endUtcMs ?? this.endUtcMs,
    offsetMinutes: offsetMinutes ?? this.offsetMinutes,
    importedAtUtcMs: importedAtUtcMs ?? this.importedAtUtcMs,
    effortRating: effortRating.present ? effortRating.value : this.effortRating,
  );
  ImportedWorkoutRow copyWithCompanion(ImportedWorkoutsCompanion data) {
    return ImportedWorkoutRow(
      recordId: data.recordId.present ? data.recordId.value : this.recordId,
      source: data.source.present ? data.source.value : this.source,
      activityType: data.activityType.present
          ? data.activityType.value
          : this.activityType,
      startUtcMs: data.startUtcMs.present
          ? data.startUtcMs.value
          : this.startUtcMs,
      endUtcMs: data.endUtcMs.present ? data.endUtcMs.value : this.endUtcMs,
      offsetMinutes: data.offsetMinutes.present
          ? data.offsetMinutes.value
          : this.offsetMinutes,
      importedAtUtcMs: data.importedAtUtcMs.present
          ? data.importedAtUtcMs.value
          : this.importedAtUtcMs,
      effortRating: data.effortRating.present
          ? data.effortRating.value
          : this.effortRating,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ImportedWorkoutRow(')
          ..write('recordId: $recordId, ')
          ..write('source: $source, ')
          ..write('activityType: $activityType, ')
          ..write('startUtcMs: $startUtcMs, ')
          ..write('endUtcMs: $endUtcMs, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('importedAtUtcMs: $importedAtUtcMs, ')
          ..write('effortRating: $effortRating')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    recordId,
    source,
    activityType,
    startUtcMs,
    endUtcMs,
    offsetMinutes,
    importedAtUtcMs,
    effortRating,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ImportedWorkoutRow &&
          other.recordId == this.recordId &&
          other.source == this.source &&
          other.activityType == this.activityType &&
          other.startUtcMs == this.startUtcMs &&
          other.endUtcMs == this.endUtcMs &&
          other.offsetMinutes == this.offsetMinutes &&
          other.importedAtUtcMs == this.importedAtUtcMs &&
          other.effortRating == this.effortRating);
}

class ImportedWorkoutsCompanion extends UpdateCompanion<ImportedWorkoutRow> {
  final Value<String> recordId;
  final Value<String> source;
  final Value<String> activityType;
  final Value<int> startUtcMs;
  final Value<int> endUtcMs;
  final Value<int> offsetMinutes;
  final Value<int> importedAtUtcMs;
  final Value<int?> effortRating;
  final Value<int> rowid;
  const ImportedWorkoutsCompanion({
    this.recordId = const Value.absent(),
    this.source = const Value.absent(),
    this.activityType = const Value.absent(),
    this.startUtcMs = const Value.absent(),
    this.endUtcMs = const Value.absent(),
    this.offsetMinutes = const Value.absent(),
    this.importedAtUtcMs = const Value.absent(),
    this.effortRating = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ImportedWorkoutsCompanion.insert({
    required String recordId,
    required String source,
    required String activityType,
    required int startUtcMs,
    required int endUtcMs,
    required int offsetMinutes,
    required int importedAtUtcMs,
    this.effortRating = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : recordId = Value(recordId),
       source = Value(source),
       activityType = Value(activityType),
       startUtcMs = Value(startUtcMs),
       endUtcMs = Value(endUtcMs),
       offsetMinutes = Value(offsetMinutes),
       importedAtUtcMs = Value(importedAtUtcMs);
  static Insertable<ImportedWorkoutRow> custom({
    Expression<String>? recordId,
    Expression<String>? source,
    Expression<String>? activityType,
    Expression<int>? startUtcMs,
    Expression<int>? endUtcMs,
    Expression<int>? offsetMinutes,
    Expression<int>? importedAtUtcMs,
    Expression<int>? effortRating,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (recordId != null) 'record_id': recordId,
      if (source != null) 'source': source,
      if (activityType != null) 'activity_type': activityType,
      if (startUtcMs != null) 'start_utc_ms': startUtcMs,
      if (endUtcMs != null) 'end_utc_ms': endUtcMs,
      if (offsetMinutes != null) 'offset_minutes': offsetMinutes,
      if (importedAtUtcMs != null) 'imported_at_utc_ms': importedAtUtcMs,
      if (effortRating != null) 'effort_rating': effortRating,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ImportedWorkoutsCompanion copyWith({
    Value<String>? recordId,
    Value<String>? source,
    Value<String>? activityType,
    Value<int>? startUtcMs,
    Value<int>? endUtcMs,
    Value<int>? offsetMinutes,
    Value<int>? importedAtUtcMs,
    Value<int?>? effortRating,
    Value<int>? rowid,
  }) {
    return ImportedWorkoutsCompanion(
      recordId: recordId ?? this.recordId,
      source: source ?? this.source,
      activityType: activityType ?? this.activityType,
      startUtcMs: startUtcMs ?? this.startUtcMs,
      endUtcMs: endUtcMs ?? this.endUtcMs,
      offsetMinutes: offsetMinutes ?? this.offsetMinutes,
      importedAtUtcMs: importedAtUtcMs ?? this.importedAtUtcMs,
      effortRating: effortRating ?? this.effortRating,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (recordId.present) {
      map['record_id'] = Variable<String>(recordId.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (activityType.present) {
      map['activity_type'] = Variable<String>(activityType.value);
    }
    if (startUtcMs.present) {
      map['start_utc_ms'] = Variable<int>(startUtcMs.value);
    }
    if (endUtcMs.present) {
      map['end_utc_ms'] = Variable<int>(endUtcMs.value);
    }
    if (offsetMinutes.present) {
      map['offset_minutes'] = Variable<int>(offsetMinutes.value);
    }
    if (importedAtUtcMs.present) {
      map['imported_at_utc_ms'] = Variable<int>(importedAtUtcMs.value);
    }
    if (effortRating.present) {
      map['effort_rating'] = Variable<int>(effortRating.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ImportedWorkoutsCompanion(')
          ..write('recordId: $recordId, ')
          ..write('source: $source, ')
          ..write('activityType: $activityType, ')
          ..write('startUtcMs: $startUtcMs, ')
          ..write('endUtcMs: $endUtcMs, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('importedAtUtcMs: $importedAtUtcMs, ')
          ..write('effortRating: $effortRating, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WeighInsTable extends WeighIns
    with TableInfo<$WeighInsTable, WeighInRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WeighInsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _atUtcMsMeta = const VerificationMeta(
    'atUtcMs',
  );
  @override
  late final GeneratedColumn<int> atUtcMs = GeneratedColumn<int>(
    'at_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _offsetMinutesMeta = const VerificationMeta(
    'offsetMinutes',
  );
  @override
  late final GeneratedColumn<int> offsetMinutes = GeneratedColumn<int>(
    'offset_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kilogramsMeta = const VerificationMeta(
    'kilograms',
  );
  @override
  late final GeneratedColumn<double> kilograms = GeneratedColumn<double>(
    'kilograms',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bodyFatPercentMeta = const VerificationMeta(
    'bodyFatPercent',
  );
  @override
  late final GeneratedColumn<double> bodyFatPercent = GeneratedColumn<double>(
    'body_fat_percent',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _waistCentimetersMeta = const VerificationMeta(
    'waistCentimeters',
  );
  @override
  late final GeneratedColumn<double> waistCentimeters = GeneratedColumn<double>(
    'waist_centimeters',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    atUtcMs,
    offsetMinutes,
    kilograms,
    bodyFatPercent,
    waistCentimeters,
    source,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'weigh_ins';
  @override
  VerificationContext validateIntegrity(
    Insertable<WeighInRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('at_utc_ms')) {
      context.handle(
        _atUtcMsMeta,
        atUtcMs.isAcceptableOrUnknown(data['at_utc_ms']!, _atUtcMsMeta),
      );
    } else if (isInserting) {
      context.missing(_atUtcMsMeta);
    }
    if (data.containsKey('offset_minutes')) {
      context.handle(
        _offsetMinutesMeta,
        offsetMinutes.isAcceptableOrUnknown(
          data['offset_minutes']!,
          _offsetMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_offsetMinutesMeta);
    }
    if (data.containsKey('kilograms')) {
      context.handle(
        _kilogramsMeta,
        kilograms.isAcceptableOrUnknown(data['kilograms']!, _kilogramsMeta),
      );
    } else if (isInserting) {
      context.missing(_kilogramsMeta);
    }
    if (data.containsKey('body_fat_percent')) {
      context.handle(
        _bodyFatPercentMeta,
        bodyFatPercent.isAcceptableOrUnknown(
          data['body_fat_percent']!,
          _bodyFatPercentMeta,
        ),
      );
    }
    if (data.containsKey('waist_centimeters')) {
      context.handle(
        _waistCentimetersMeta,
        waistCentimeters.isAcceptableOrUnknown(
          data['waist_centimeters']!,
          _waistCentimetersMeta,
        ),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WeighInRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WeighInRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      atUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}at_utc_ms'],
      )!,
      offsetMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}offset_minutes'],
      )!,
      kilograms: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}kilograms'],
      )!,
      bodyFatPercent: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}body_fat_percent'],
      ),
      waistCentimeters: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}waist_centimeters'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
    );
  }

  @override
  $WeighInsTable createAlias(String alias) {
    return $WeighInsTable(attachedDatabase, alias);
  }
}

class WeighInRow extends DataClass implements Insertable<WeighInRow> {
  final int id;
  final int atUtcMs;
  final int offsetMinutes;
  final double kilograms;
  final double? bodyFatPercent;
  final double? waistCentimeters;
  final String source;
  const WeighInRow({
    required this.id,
    required this.atUtcMs,
    required this.offsetMinutes,
    required this.kilograms,
    this.bodyFatPercent,
    this.waistCentimeters,
    required this.source,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['at_utc_ms'] = Variable<int>(atUtcMs);
    map['offset_minutes'] = Variable<int>(offsetMinutes);
    map['kilograms'] = Variable<double>(kilograms);
    if (!nullToAbsent || bodyFatPercent != null) {
      map['body_fat_percent'] = Variable<double>(bodyFatPercent);
    }
    if (!nullToAbsent || waistCentimeters != null) {
      map['waist_centimeters'] = Variable<double>(waistCentimeters);
    }
    map['source'] = Variable<String>(source);
    return map;
  }

  WeighInsCompanion toCompanion(bool nullToAbsent) {
    return WeighInsCompanion(
      id: Value(id),
      atUtcMs: Value(atUtcMs),
      offsetMinutes: Value(offsetMinutes),
      kilograms: Value(kilograms),
      bodyFatPercent: bodyFatPercent == null && nullToAbsent
          ? const Value.absent()
          : Value(bodyFatPercent),
      waistCentimeters: waistCentimeters == null && nullToAbsent
          ? const Value.absent()
          : Value(waistCentimeters),
      source: Value(source),
    );
  }

  factory WeighInRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WeighInRow(
      id: serializer.fromJson<int>(json['id']),
      atUtcMs: serializer.fromJson<int>(json['atUtcMs']),
      offsetMinutes: serializer.fromJson<int>(json['offsetMinutes']),
      kilograms: serializer.fromJson<double>(json['kilograms']),
      bodyFatPercent: serializer.fromJson<double?>(json['bodyFatPercent']),
      waistCentimeters: serializer.fromJson<double?>(json['waistCentimeters']),
      source: serializer.fromJson<String>(json['source']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'atUtcMs': serializer.toJson<int>(atUtcMs),
      'offsetMinutes': serializer.toJson<int>(offsetMinutes),
      'kilograms': serializer.toJson<double>(kilograms),
      'bodyFatPercent': serializer.toJson<double?>(bodyFatPercent),
      'waistCentimeters': serializer.toJson<double?>(waistCentimeters),
      'source': serializer.toJson<String>(source),
    };
  }

  WeighInRow copyWith({
    int? id,
    int? atUtcMs,
    int? offsetMinutes,
    double? kilograms,
    Value<double?> bodyFatPercent = const Value.absent(),
    Value<double?> waistCentimeters = const Value.absent(),
    String? source,
  }) => WeighInRow(
    id: id ?? this.id,
    atUtcMs: atUtcMs ?? this.atUtcMs,
    offsetMinutes: offsetMinutes ?? this.offsetMinutes,
    kilograms: kilograms ?? this.kilograms,
    bodyFatPercent: bodyFatPercent.present
        ? bodyFatPercent.value
        : this.bodyFatPercent,
    waistCentimeters: waistCentimeters.present
        ? waistCentimeters.value
        : this.waistCentimeters,
    source: source ?? this.source,
  );
  WeighInRow copyWithCompanion(WeighInsCompanion data) {
    return WeighInRow(
      id: data.id.present ? data.id.value : this.id,
      atUtcMs: data.atUtcMs.present ? data.atUtcMs.value : this.atUtcMs,
      offsetMinutes: data.offsetMinutes.present
          ? data.offsetMinutes.value
          : this.offsetMinutes,
      kilograms: data.kilograms.present ? data.kilograms.value : this.kilograms,
      bodyFatPercent: data.bodyFatPercent.present
          ? data.bodyFatPercent.value
          : this.bodyFatPercent,
      waistCentimeters: data.waistCentimeters.present
          ? data.waistCentimeters.value
          : this.waistCentimeters,
      source: data.source.present ? data.source.value : this.source,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WeighInRow(')
          ..write('id: $id, ')
          ..write('atUtcMs: $atUtcMs, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('kilograms: $kilograms, ')
          ..write('bodyFatPercent: $bodyFatPercent, ')
          ..write('waistCentimeters: $waistCentimeters, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    atUtcMs,
    offsetMinutes,
    kilograms,
    bodyFatPercent,
    waistCentimeters,
    source,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WeighInRow &&
          other.id == this.id &&
          other.atUtcMs == this.atUtcMs &&
          other.offsetMinutes == this.offsetMinutes &&
          other.kilograms == this.kilograms &&
          other.bodyFatPercent == this.bodyFatPercent &&
          other.waistCentimeters == this.waistCentimeters &&
          other.source == this.source);
}

class WeighInsCompanion extends UpdateCompanion<WeighInRow> {
  final Value<int> id;
  final Value<int> atUtcMs;
  final Value<int> offsetMinutes;
  final Value<double> kilograms;
  final Value<double?> bodyFatPercent;
  final Value<double?> waistCentimeters;
  final Value<String> source;
  const WeighInsCompanion({
    this.id = const Value.absent(),
    this.atUtcMs = const Value.absent(),
    this.offsetMinutes = const Value.absent(),
    this.kilograms = const Value.absent(),
    this.bodyFatPercent = const Value.absent(),
    this.waistCentimeters = const Value.absent(),
    this.source = const Value.absent(),
  });
  WeighInsCompanion.insert({
    this.id = const Value.absent(),
    required int atUtcMs,
    required int offsetMinutes,
    required double kilograms,
    this.bodyFatPercent = const Value.absent(),
    this.waistCentimeters = const Value.absent(),
    required String source,
  }) : atUtcMs = Value(atUtcMs),
       offsetMinutes = Value(offsetMinutes),
       kilograms = Value(kilograms),
       source = Value(source);
  static Insertable<WeighInRow> custom({
    Expression<int>? id,
    Expression<int>? atUtcMs,
    Expression<int>? offsetMinutes,
    Expression<double>? kilograms,
    Expression<double>? bodyFatPercent,
    Expression<double>? waistCentimeters,
    Expression<String>? source,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (atUtcMs != null) 'at_utc_ms': atUtcMs,
      if (offsetMinutes != null) 'offset_minutes': offsetMinutes,
      if (kilograms != null) 'kilograms': kilograms,
      if (bodyFatPercent != null) 'body_fat_percent': bodyFatPercent,
      if (waistCentimeters != null) 'waist_centimeters': waistCentimeters,
      if (source != null) 'source': source,
    });
  }

  WeighInsCompanion copyWith({
    Value<int>? id,
    Value<int>? atUtcMs,
    Value<int>? offsetMinutes,
    Value<double>? kilograms,
    Value<double?>? bodyFatPercent,
    Value<double?>? waistCentimeters,
    Value<String>? source,
  }) {
    return WeighInsCompanion(
      id: id ?? this.id,
      atUtcMs: atUtcMs ?? this.atUtcMs,
      offsetMinutes: offsetMinutes ?? this.offsetMinutes,
      kilograms: kilograms ?? this.kilograms,
      bodyFatPercent: bodyFatPercent ?? this.bodyFatPercent,
      waistCentimeters: waistCentimeters ?? this.waistCentimeters,
      source: source ?? this.source,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (atUtcMs.present) {
      map['at_utc_ms'] = Variable<int>(atUtcMs.value);
    }
    if (offsetMinutes.present) {
      map['offset_minutes'] = Variable<int>(offsetMinutes.value);
    }
    if (kilograms.present) {
      map['kilograms'] = Variable<double>(kilograms.value);
    }
    if (bodyFatPercent.present) {
      map['body_fat_percent'] = Variable<double>(bodyFatPercent.value);
    }
    if (waistCentimeters.present) {
      map['waist_centimeters'] = Variable<double>(waistCentimeters.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WeighInsCompanion(')
          ..write('id: $id, ')
          ..write('atUtcMs: $atUtcMs, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('kilograms: $kilograms, ')
          ..write('bodyFatPercent: $bodyFatPercent, ')
          ..write('waistCentimeters: $waistCentimeters, ')
          ..write('source: $source')
          ..write(')'))
        .toString();
  }
}

class $DayTagsTable extends DayTags with TableInfo<$DayTagsTable, DayTagRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DayTagsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tagMeta = const VerificationMeta('tag');
  @override
  late final GeneratedColumn<String> tag = GeneratedColumn<String>(
    'tag',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtUtcMsMeta = const VerificationMeta(
    'updatedAtUtcMs',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtcMs = GeneratedColumn<int>(
    'updated_at_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [date, tag, updatedAtUtcMs];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'day_tags';
  @override
  VerificationContext validateIntegrity(
    Insertable<DayTagRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('tag')) {
      context.handle(
        _tagMeta,
        tag.isAcceptableOrUnknown(data['tag']!, _tagMeta),
      );
    } else if (isInserting) {
      context.missing(_tagMeta);
    }
    if (data.containsKey('updated_at_utc_ms')) {
      context.handle(
        _updatedAtUtcMsMeta,
        updatedAtUtcMs.isAcceptableOrUnknown(
          data['updated_at_utc_ms']!,
          _updatedAtUtcMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {date};
  @override
  DayTagRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DayTagRow(
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      tag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tag'],
      )!,
      updatedAtUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc_ms'],
      )!,
    );
  }

  @override
  $DayTagsTable createAlias(String alias) {
    return $DayTagsTable(attachedDatabase, alias);
  }
}

class DayTagRow extends DataClass implements Insertable<DayTagRow> {
  final String date;
  final String tag;
  final int updatedAtUtcMs;
  const DayTagRow({
    required this.date,
    required this.tag,
    required this.updatedAtUtcMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['date'] = Variable<String>(date);
    map['tag'] = Variable<String>(tag);
    map['updated_at_utc_ms'] = Variable<int>(updatedAtUtcMs);
    return map;
  }

  DayTagsCompanion toCompanion(bool nullToAbsent) {
    return DayTagsCompanion(
      date: Value(date),
      tag: Value(tag),
      updatedAtUtcMs: Value(updatedAtUtcMs),
    );
  }

  factory DayTagRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DayTagRow(
      date: serializer.fromJson<String>(json['date']),
      tag: serializer.fromJson<String>(json['tag']),
      updatedAtUtcMs: serializer.fromJson<int>(json['updatedAtUtcMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'date': serializer.toJson<String>(date),
      'tag': serializer.toJson<String>(tag),
      'updatedAtUtcMs': serializer.toJson<int>(updatedAtUtcMs),
    };
  }

  DayTagRow copyWith({String? date, String? tag, int? updatedAtUtcMs}) =>
      DayTagRow(
        date: date ?? this.date,
        tag: tag ?? this.tag,
        updatedAtUtcMs: updatedAtUtcMs ?? this.updatedAtUtcMs,
      );
  DayTagRow copyWithCompanion(DayTagsCompanion data) {
    return DayTagRow(
      date: data.date.present ? data.date.value : this.date,
      tag: data.tag.present ? data.tag.value : this.tag,
      updatedAtUtcMs: data.updatedAtUtcMs.present
          ? data.updatedAtUtcMs.value
          : this.updatedAtUtcMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DayTagRow(')
          ..write('date: $date, ')
          ..write('tag: $tag, ')
          ..write('updatedAtUtcMs: $updatedAtUtcMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(date, tag, updatedAtUtcMs);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DayTagRow &&
          other.date == this.date &&
          other.tag == this.tag &&
          other.updatedAtUtcMs == this.updatedAtUtcMs);
}

class DayTagsCompanion extends UpdateCompanion<DayTagRow> {
  final Value<String> date;
  final Value<String> tag;
  final Value<int> updatedAtUtcMs;
  final Value<int> rowid;
  const DayTagsCompanion({
    this.date = const Value.absent(),
    this.tag = const Value.absent(),
    this.updatedAtUtcMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DayTagsCompanion.insert({
    required String date,
    required String tag,
    required int updatedAtUtcMs,
    this.rowid = const Value.absent(),
  }) : date = Value(date),
       tag = Value(tag),
       updatedAtUtcMs = Value(updatedAtUtcMs);
  static Insertable<DayTagRow> custom({
    Expression<String>? date,
    Expression<String>? tag,
    Expression<int>? updatedAtUtcMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (date != null) 'date': date,
      if (tag != null) 'tag': tag,
      if (updatedAtUtcMs != null) 'updated_at_utc_ms': updatedAtUtcMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DayTagsCompanion copyWith({
    Value<String>? date,
    Value<String>? tag,
    Value<int>? updatedAtUtcMs,
    Value<int>? rowid,
  }) {
    return DayTagsCompanion(
      date: date ?? this.date,
      tag: tag ?? this.tag,
      updatedAtUtcMs: updatedAtUtcMs ?? this.updatedAtUtcMs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (tag.present) {
      map['tag'] = Variable<String>(tag.value);
    }
    if (updatedAtUtcMs.present) {
      map['updated_at_utc_ms'] = Variable<int>(updatedAtUtcMs.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DayTagsCompanion(')
          ..write('date: $date, ')
          ..write('tag: $tag, ')
          ..write('updatedAtUtcMs: $updatedAtUtcMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StepGoalChangesTable extends StepGoalChanges
    with TableInfo<$StepGoalChangesTable, StepGoalChangeRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StepGoalChangesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _effectiveDateMeta = const VerificationMeta(
    'effectiveDate',
  );
  @override
  late final GeneratedColumn<String> effectiveDate = GeneratedColumn<String>(
    'effective_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stepsMeta = const VerificationMeta('steps');
  @override
  late final GeneratedColumn<int> steps = GeneratedColumn<int>(
    'steps',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [effectiveDate, steps];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'step_goal_changes';
  @override
  VerificationContext validateIntegrity(
    Insertable<StepGoalChangeRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('effective_date')) {
      context.handle(
        _effectiveDateMeta,
        effectiveDate.isAcceptableOrUnknown(
          data['effective_date']!,
          _effectiveDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_effectiveDateMeta);
    }
    if (data.containsKey('steps')) {
      context.handle(
        _stepsMeta,
        steps.isAcceptableOrUnknown(data['steps']!, _stepsMeta),
      );
    } else if (isInserting) {
      context.missing(_stepsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {effectiveDate};
  @override
  StepGoalChangeRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StepGoalChangeRow(
      effectiveDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}effective_date'],
      )!,
      steps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}steps'],
      )!,
    );
  }

  @override
  $StepGoalChangesTable createAlias(String alias) {
    return $StepGoalChangesTable(attachedDatabase, alias);
  }
}

class StepGoalChangeRow extends DataClass
    implements Insertable<StepGoalChangeRow> {
  final String effectiveDate;
  final int steps;
  const StepGoalChangeRow({required this.effectiveDate, required this.steps});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['effective_date'] = Variable<String>(effectiveDate);
    map['steps'] = Variable<int>(steps);
    return map;
  }

  StepGoalChangesCompanion toCompanion(bool nullToAbsent) {
    return StepGoalChangesCompanion(
      effectiveDate: Value(effectiveDate),
      steps: Value(steps),
    );
  }

  factory StepGoalChangeRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StepGoalChangeRow(
      effectiveDate: serializer.fromJson<String>(json['effectiveDate']),
      steps: serializer.fromJson<int>(json['steps']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'effectiveDate': serializer.toJson<String>(effectiveDate),
      'steps': serializer.toJson<int>(steps),
    };
  }

  StepGoalChangeRow copyWith({String? effectiveDate, int? steps}) =>
      StepGoalChangeRow(
        effectiveDate: effectiveDate ?? this.effectiveDate,
        steps: steps ?? this.steps,
      );
  StepGoalChangeRow copyWithCompanion(StepGoalChangesCompanion data) {
    return StepGoalChangeRow(
      effectiveDate: data.effectiveDate.present
          ? data.effectiveDate.value
          : this.effectiveDate,
      steps: data.steps.present ? data.steps.value : this.steps,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StepGoalChangeRow(')
          ..write('effectiveDate: $effectiveDate, ')
          ..write('steps: $steps')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(effectiveDate, steps);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StepGoalChangeRow &&
          other.effectiveDate == this.effectiveDate &&
          other.steps == this.steps);
}

class StepGoalChangesCompanion extends UpdateCompanion<StepGoalChangeRow> {
  final Value<String> effectiveDate;
  final Value<int> steps;
  final Value<int> rowid;
  const StepGoalChangesCompanion({
    this.effectiveDate = const Value.absent(),
    this.steps = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StepGoalChangesCompanion.insert({
    required String effectiveDate,
    required int steps,
    this.rowid = const Value.absent(),
  }) : effectiveDate = Value(effectiveDate),
       steps = Value(steps);
  static Insertable<StepGoalChangeRow> custom({
    Expression<String>? effectiveDate,
    Expression<int>? steps,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (effectiveDate != null) 'effective_date': effectiveDate,
      if (steps != null) 'steps': steps,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StepGoalChangesCompanion copyWith({
    Value<String>? effectiveDate,
    Value<int>? steps,
    Value<int>? rowid,
  }) {
    return StepGoalChangesCompanion(
      effectiveDate: effectiveDate ?? this.effectiveDate,
      steps: steps ?? this.steps,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (effectiveDate.present) {
      map['effective_date'] = Variable<String>(effectiveDate.value);
    }
    if (steps.present) {
      map['steps'] = Variable<int>(steps.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StepGoalChangesCompanion(')
          ..write('effectiveDate: $effectiveDate, ')
          ..write('steps: $steps, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GoalsTable extends Goals with TableInfo<$GoalsTable, GoalRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GoalsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paceMeta = const VerificationMeta('pace');
  @override
  late final GeneratedColumn<String> pace = GeneratedColumn<String>(
    'pace',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startedOnMeta = const VerificationMeta(
    'startedOn',
  );
  @override
  late final GeneratedColumn<String> startedOn = GeneratedColumn<String>(
    'started_on',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _anchorKgMeta = const VerificationMeta(
    'anchorKg',
  );
  @override
  late final GeneratedColumn<double> anchorKg = GeneratedColumn<double>(
    'anchor_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _referenceKgMeta = const VerificationMeta(
    'referenceKg',
  );
  @override
  late final GeneratedColumn<double> referenceKg = GeneratedColumn<double>(
    'reference_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _blockStartedOnMeta = const VerificationMeta(
    'blockStartedOn',
  );
  @override
  late final GeneratedColumn<String> blockStartedOn = GeneratedColumn<String>(
    'block_started_on',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _blockAnchorKgMeta = const VerificationMeta(
    'blockAnchorKg',
  );
  @override
  late final GeneratedColumn<double> blockAnchorKg = GeneratedColumn<double>(
    'block_anchor_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _phaseMeta = const VerificationMeta('phase');
  @override
  late final GeneratedColumn<String> phase = GeneratedColumn<String>(
    'phase',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phaseSinceMeta = const VerificationMeta(
    'phaseSince',
  );
  @override
  late final GeneratedColumn<String> phaseSince = GeneratedColumn<String>(
    'phase_since',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phaseUntilMeta = const VerificationMeta(
    'phaseUntil',
  );
  @override
  late final GeneratedColumn<String> phaseUntil = GeneratedColumn<String>(
    'phase_until',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _leversMeta = const VerificationMeta('levers');
  @override
  late final GeneratedColumn<String> levers = GeneratedColumn<String>(
    'levers',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedOnMeta = const VerificationMeta(
    'endedOn',
  );
  @override
  late final GeneratedColumn<String> endedOn = GeneratedColumn<String>(
    'ended_on',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _endReasonMeta = const VerificationMeta(
    'endReason',
  );
  @override
  late final GeneratedColumn<String> endReason = GeneratedColumn<String>(
    'end_reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    kind,
    pace,
    startedOn,
    anchorKg,
    referenceKg,
    blockStartedOn,
    blockAnchorKg,
    phase,
    phaseSince,
    phaseUntil,
    levers,
    endedOn,
    endReason,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'goals';
  @override
  VerificationContext validateIntegrity(
    Insertable<GoalRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('pace')) {
      context.handle(
        _paceMeta,
        pace.isAcceptableOrUnknown(data['pace']!, _paceMeta),
      );
    }
    if (data.containsKey('started_on')) {
      context.handle(
        _startedOnMeta,
        startedOn.isAcceptableOrUnknown(data['started_on']!, _startedOnMeta),
      );
    } else if (isInserting) {
      context.missing(_startedOnMeta);
    }
    if (data.containsKey('anchor_kg')) {
      context.handle(
        _anchorKgMeta,
        anchorKg.isAcceptableOrUnknown(data['anchor_kg']!, _anchorKgMeta),
      );
    }
    if (data.containsKey('reference_kg')) {
      context.handle(
        _referenceKgMeta,
        referenceKg.isAcceptableOrUnknown(
          data['reference_kg']!,
          _referenceKgMeta,
        ),
      );
    }
    if (data.containsKey('block_started_on')) {
      context.handle(
        _blockStartedOnMeta,
        blockStartedOn.isAcceptableOrUnknown(
          data['block_started_on']!,
          _blockStartedOnMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_blockStartedOnMeta);
    }
    if (data.containsKey('block_anchor_kg')) {
      context.handle(
        _blockAnchorKgMeta,
        blockAnchorKg.isAcceptableOrUnknown(
          data['block_anchor_kg']!,
          _blockAnchorKgMeta,
        ),
      );
    }
    if (data.containsKey('phase')) {
      context.handle(
        _phaseMeta,
        phase.isAcceptableOrUnknown(data['phase']!, _phaseMeta),
      );
    } else if (isInserting) {
      context.missing(_phaseMeta);
    }
    if (data.containsKey('phase_since')) {
      context.handle(
        _phaseSinceMeta,
        phaseSince.isAcceptableOrUnknown(data['phase_since']!, _phaseSinceMeta),
      );
    } else if (isInserting) {
      context.missing(_phaseSinceMeta);
    }
    if (data.containsKey('phase_until')) {
      context.handle(
        _phaseUntilMeta,
        phaseUntil.isAcceptableOrUnknown(data['phase_until']!, _phaseUntilMeta),
      );
    }
    if (data.containsKey('levers')) {
      context.handle(
        _leversMeta,
        levers.isAcceptableOrUnknown(data['levers']!, _leversMeta),
      );
    } else if (isInserting) {
      context.missing(_leversMeta);
    }
    if (data.containsKey('ended_on')) {
      context.handle(
        _endedOnMeta,
        endedOn.isAcceptableOrUnknown(data['ended_on']!, _endedOnMeta),
      );
    }
    if (data.containsKey('end_reason')) {
      context.handle(
        _endReasonMeta,
        endReason.isAcceptableOrUnknown(data['end_reason']!, _endReasonMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GoalRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GoalRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      pace: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pace'],
      ),
      startedOn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}started_on'],
      )!,
      anchorKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}anchor_kg'],
      ),
      referenceKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}reference_kg'],
      ),
      blockStartedOn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}block_started_on'],
      )!,
      blockAnchorKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}block_anchor_kg'],
      ),
      phase: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phase'],
      )!,
      phaseSince: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phase_since'],
      )!,
      phaseUntil: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phase_until'],
      ),
      levers: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}levers'],
      )!,
      endedOn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ended_on'],
      ),
      endReason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}end_reason'],
      ),
    );
  }

  @override
  $GoalsTable createAlias(String alias) {
    return $GoalsTable(attachedDatabase, alias);
  }
}

class GoalRow extends DataClass implements Insertable<GoalRow> {
  final int id;
  final String kind;
  final String? pace;
  final String startedOn;
  final double? anchorKg;
  final double? referenceKg;
  final String blockStartedOn;
  final double? blockAnchorKg;
  final String phase;
  final String phaseSince;
  final String? phaseUntil;
  final String levers;
  final String? endedOn;
  final String? endReason;
  const GoalRow({
    required this.id,
    required this.kind,
    this.pace,
    required this.startedOn,
    this.anchorKg,
    this.referenceKg,
    required this.blockStartedOn,
    this.blockAnchorKg,
    required this.phase,
    required this.phaseSince,
    this.phaseUntil,
    required this.levers,
    this.endedOn,
    this.endReason,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['kind'] = Variable<String>(kind);
    if (!nullToAbsent || pace != null) {
      map['pace'] = Variable<String>(pace);
    }
    map['started_on'] = Variable<String>(startedOn);
    if (!nullToAbsent || anchorKg != null) {
      map['anchor_kg'] = Variable<double>(anchorKg);
    }
    if (!nullToAbsent || referenceKg != null) {
      map['reference_kg'] = Variable<double>(referenceKg);
    }
    map['block_started_on'] = Variable<String>(blockStartedOn);
    if (!nullToAbsent || blockAnchorKg != null) {
      map['block_anchor_kg'] = Variable<double>(blockAnchorKg);
    }
    map['phase'] = Variable<String>(phase);
    map['phase_since'] = Variable<String>(phaseSince);
    if (!nullToAbsent || phaseUntil != null) {
      map['phase_until'] = Variable<String>(phaseUntil);
    }
    map['levers'] = Variable<String>(levers);
    if (!nullToAbsent || endedOn != null) {
      map['ended_on'] = Variable<String>(endedOn);
    }
    if (!nullToAbsent || endReason != null) {
      map['end_reason'] = Variable<String>(endReason);
    }
    return map;
  }

  GoalsCompanion toCompanion(bool nullToAbsent) {
    return GoalsCompanion(
      id: Value(id),
      kind: Value(kind),
      pace: pace == null && nullToAbsent ? const Value.absent() : Value(pace),
      startedOn: Value(startedOn),
      anchorKg: anchorKg == null && nullToAbsent
          ? const Value.absent()
          : Value(anchorKg),
      referenceKg: referenceKg == null && nullToAbsent
          ? const Value.absent()
          : Value(referenceKg),
      blockStartedOn: Value(blockStartedOn),
      blockAnchorKg: blockAnchorKg == null && nullToAbsent
          ? const Value.absent()
          : Value(blockAnchorKg),
      phase: Value(phase),
      phaseSince: Value(phaseSince),
      phaseUntil: phaseUntil == null && nullToAbsent
          ? const Value.absent()
          : Value(phaseUntil),
      levers: Value(levers),
      endedOn: endedOn == null && nullToAbsent
          ? const Value.absent()
          : Value(endedOn),
      endReason: endReason == null && nullToAbsent
          ? const Value.absent()
          : Value(endReason),
    );
  }

  factory GoalRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GoalRow(
      id: serializer.fromJson<int>(json['id']),
      kind: serializer.fromJson<String>(json['kind']),
      pace: serializer.fromJson<String?>(json['pace']),
      startedOn: serializer.fromJson<String>(json['startedOn']),
      anchorKg: serializer.fromJson<double?>(json['anchorKg']),
      referenceKg: serializer.fromJson<double?>(json['referenceKg']),
      blockStartedOn: serializer.fromJson<String>(json['blockStartedOn']),
      blockAnchorKg: serializer.fromJson<double?>(json['blockAnchorKg']),
      phase: serializer.fromJson<String>(json['phase']),
      phaseSince: serializer.fromJson<String>(json['phaseSince']),
      phaseUntil: serializer.fromJson<String?>(json['phaseUntil']),
      levers: serializer.fromJson<String>(json['levers']),
      endedOn: serializer.fromJson<String?>(json['endedOn']),
      endReason: serializer.fromJson<String?>(json['endReason']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'kind': serializer.toJson<String>(kind),
      'pace': serializer.toJson<String?>(pace),
      'startedOn': serializer.toJson<String>(startedOn),
      'anchorKg': serializer.toJson<double?>(anchorKg),
      'referenceKg': serializer.toJson<double?>(referenceKg),
      'blockStartedOn': serializer.toJson<String>(blockStartedOn),
      'blockAnchorKg': serializer.toJson<double?>(blockAnchorKg),
      'phase': serializer.toJson<String>(phase),
      'phaseSince': serializer.toJson<String>(phaseSince),
      'phaseUntil': serializer.toJson<String?>(phaseUntil),
      'levers': serializer.toJson<String>(levers),
      'endedOn': serializer.toJson<String?>(endedOn),
      'endReason': serializer.toJson<String?>(endReason),
    };
  }

  GoalRow copyWith({
    int? id,
    String? kind,
    Value<String?> pace = const Value.absent(),
    String? startedOn,
    Value<double?> anchorKg = const Value.absent(),
    Value<double?> referenceKg = const Value.absent(),
    String? blockStartedOn,
    Value<double?> blockAnchorKg = const Value.absent(),
    String? phase,
    String? phaseSince,
    Value<String?> phaseUntil = const Value.absent(),
    String? levers,
    Value<String?> endedOn = const Value.absent(),
    Value<String?> endReason = const Value.absent(),
  }) => GoalRow(
    id: id ?? this.id,
    kind: kind ?? this.kind,
    pace: pace.present ? pace.value : this.pace,
    startedOn: startedOn ?? this.startedOn,
    anchorKg: anchorKg.present ? anchorKg.value : this.anchorKg,
    referenceKg: referenceKg.present ? referenceKg.value : this.referenceKg,
    blockStartedOn: blockStartedOn ?? this.blockStartedOn,
    blockAnchorKg: blockAnchorKg.present
        ? blockAnchorKg.value
        : this.blockAnchorKg,
    phase: phase ?? this.phase,
    phaseSince: phaseSince ?? this.phaseSince,
    phaseUntil: phaseUntil.present ? phaseUntil.value : this.phaseUntil,
    levers: levers ?? this.levers,
    endedOn: endedOn.present ? endedOn.value : this.endedOn,
    endReason: endReason.present ? endReason.value : this.endReason,
  );
  GoalRow copyWithCompanion(GoalsCompanion data) {
    return GoalRow(
      id: data.id.present ? data.id.value : this.id,
      kind: data.kind.present ? data.kind.value : this.kind,
      pace: data.pace.present ? data.pace.value : this.pace,
      startedOn: data.startedOn.present ? data.startedOn.value : this.startedOn,
      anchorKg: data.anchorKg.present ? data.anchorKg.value : this.anchorKg,
      referenceKg: data.referenceKg.present
          ? data.referenceKg.value
          : this.referenceKg,
      blockStartedOn: data.blockStartedOn.present
          ? data.blockStartedOn.value
          : this.blockStartedOn,
      blockAnchorKg: data.blockAnchorKg.present
          ? data.blockAnchorKg.value
          : this.blockAnchorKg,
      phase: data.phase.present ? data.phase.value : this.phase,
      phaseSince: data.phaseSince.present
          ? data.phaseSince.value
          : this.phaseSince,
      phaseUntil: data.phaseUntil.present
          ? data.phaseUntil.value
          : this.phaseUntil,
      levers: data.levers.present ? data.levers.value : this.levers,
      endedOn: data.endedOn.present ? data.endedOn.value : this.endedOn,
      endReason: data.endReason.present ? data.endReason.value : this.endReason,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GoalRow(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('pace: $pace, ')
          ..write('startedOn: $startedOn, ')
          ..write('anchorKg: $anchorKg, ')
          ..write('referenceKg: $referenceKg, ')
          ..write('blockStartedOn: $blockStartedOn, ')
          ..write('blockAnchorKg: $blockAnchorKg, ')
          ..write('phase: $phase, ')
          ..write('phaseSince: $phaseSince, ')
          ..write('phaseUntil: $phaseUntil, ')
          ..write('levers: $levers, ')
          ..write('endedOn: $endedOn, ')
          ..write('endReason: $endReason')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    kind,
    pace,
    startedOn,
    anchorKg,
    referenceKg,
    blockStartedOn,
    blockAnchorKg,
    phase,
    phaseSince,
    phaseUntil,
    levers,
    endedOn,
    endReason,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GoalRow &&
          other.id == this.id &&
          other.kind == this.kind &&
          other.pace == this.pace &&
          other.startedOn == this.startedOn &&
          other.anchorKg == this.anchorKg &&
          other.referenceKg == this.referenceKg &&
          other.blockStartedOn == this.blockStartedOn &&
          other.blockAnchorKg == this.blockAnchorKg &&
          other.phase == this.phase &&
          other.phaseSince == this.phaseSince &&
          other.phaseUntil == this.phaseUntil &&
          other.levers == this.levers &&
          other.endedOn == this.endedOn &&
          other.endReason == this.endReason);
}

class GoalsCompanion extends UpdateCompanion<GoalRow> {
  final Value<int> id;
  final Value<String> kind;
  final Value<String?> pace;
  final Value<String> startedOn;
  final Value<double?> anchorKg;
  final Value<double?> referenceKg;
  final Value<String> blockStartedOn;
  final Value<double?> blockAnchorKg;
  final Value<String> phase;
  final Value<String> phaseSince;
  final Value<String?> phaseUntil;
  final Value<String> levers;
  final Value<String?> endedOn;
  final Value<String?> endReason;
  const GoalsCompanion({
    this.id = const Value.absent(),
    this.kind = const Value.absent(),
    this.pace = const Value.absent(),
    this.startedOn = const Value.absent(),
    this.anchorKg = const Value.absent(),
    this.referenceKg = const Value.absent(),
    this.blockStartedOn = const Value.absent(),
    this.blockAnchorKg = const Value.absent(),
    this.phase = const Value.absent(),
    this.phaseSince = const Value.absent(),
    this.phaseUntil = const Value.absent(),
    this.levers = const Value.absent(),
    this.endedOn = const Value.absent(),
    this.endReason = const Value.absent(),
  });
  GoalsCompanion.insert({
    this.id = const Value.absent(),
    required String kind,
    this.pace = const Value.absent(),
    required String startedOn,
    this.anchorKg = const Value.absent(),
    this.referenceKg = const Value.absent(),
    required String blockStartedOn,
    this.blockAnchorKg = const Value.absent(),
    required String phase,
    required String phaseSince,
    this.phaseUntil = const Value.absent(),
    required String levers,
    this.endedOn = const Value.absent(),
    this.endReason = const Value.absent(),
  }) : kind = Value(kind),
       startedOn = Value(startedOn),
       blockStartedOn = Value(blockStartedOn),
       phase = Value(phase),
       phaseSince = Value(phaseSince),
       levers = Value(levers);
  static Insertable<GoalRow> custom({
    Expression<int>? id,
    Expression<String>? kind,
    Expression<String>? pace,
    Expression<String>? startedOn,
    Expression<double>? anchorKg,
    Expression<double>? referenceKg,
    Expression<String>? blockStartedOn,
    Expression<double>? blockAnchorKg,
    Expression<String>? phase,
    Expression<String>? phaseSince,
    Expression<String>? phaseUntil,
    Expression<String>? levers,
    Expression<String>? endedOn,
    Expression<String>? endReason,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (kind != null) 'kind': kind,
      if (pace != null) 'pace': pace,
      if (startedOn != null) 'started_on': startedOn,
      if (anchorKg != null) 'anchor_kg': anchorKg,
      if (referenceKg != null) 'reference_kg': referenceKg,
      if (blockStartedOn != null) 'block_started_on': blockStartedOn,
      if (blockAnchorKg != null) 'block_anchor_kg': blockAnchorKg,
      if (phase != null) 'phase': phase,
      if (phaseSince != null) 'phase_since': phaseSince,
      if (phaseUntil != null) 'phase_until': phaseUntil,
      if (levers != null) 'levers': levers,
      if (endedOn != null) 'ended_on': endedOn,
      if (endReason != null) 'end_reason': endReason,
    });
  }

  GoalsCompanion copyWith({
    Value<int>? id,
    Value<String>? kind,
    Value<String?>? pace,
    Value<String>? startedOn,
    Value<double?>? anchorKg,
    Value<double?>? referenceKg,
    Value<String>? blockStartedOn,
    Value<double?>? blockAnchorKg,
    Value<String>? phase,
    Value<String>? phaseSince,
    Value<String?>? phaseUntil,
    Value<String>? levers,
    Value<String?>? endedOn,
    Value<String?>? endReason,
  }) {
    return GoalsCompanion(
      id: id ?? this.id,
      kind: kind ?? this.kind,
      pace: pace ?? this.pace,
      startedOn: startedOn ?? this.startedOn,
      anchorKg: anchorKg ?? this.anchorKg,
      referenceKg: referenceKg ?? this.referenceKg,
      blockStartedOn: blockStartedOn ?? this.blockStartedOn,
      blockAnchorKg: blockAnchorKg ?? this.blockAnchorKg,
      phase: phase ?? this.phase,
      phaseSince: phaseSince ?? this.phaseSince,
      phaseUntil: phaseUntil ?? this.phaseUntil,
      levers: levers ?? this.levers,
      endedOn: endedOn ?? this.endedOn,
      endReason: endReason ?? this.endReason,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (pace.present) {
      map['pace'] = Variable<String>(pace.value);
    }
    if (startedOn.present) {
      map['started_on'] = Variable<String>(startedOn.value);
    }
    if (anchorKg.present) {
      map['anchor_kg'] = Variable<double>(anchorKg.value);
    }
    if (referenceKg.present) {
      map['reference_kg'] = Variable<double>(referenceKg.value);
    }
    if (blockStartedOn.present) {
      map['block_started_on'] = Variable<String>(blockStartedOn.value);
    }
    if (blockAnchorKg.present) {
      map['block_anchor_kg'] = Variable<double>(blockAnchorKg.value);
    }
    if (phase.present) {
      map['phase'] = Variable<String>(phase.value);
    }
    if (phaseSince.present) {
      map['phase_since'] = Variable<String>(phaseSince.value);
    }
    if (phaseUntil.present) {
      map['phase_until'] = Variable<String>(phaseUntil.value);
    }
    if (levers.present) {
      map['levers'] = Variable<String>(levers.value);
    }
    if (endedOn.present) {
      map['ended_on'] = Variable<String>(endedOn.value);
    }
    if (endReason.present) {
      map['end_reason'] = Variable<String>(endReason.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GoalsCompanion(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('pace: $pace, ')
          ..write('startedOn: $startedOn, ')
          ..write('anchorKg: $anchorKg, ')
          ..write('referenceKg: $referenceKg, ')
          ..write('blockStartedOn: $blockStartedOn, ')
          ..write('blockAnchorKg: $blockAnchorKg, ')
          ..write('phase: $phase, ')
          ..write('phaseSince: $phaseSince, ')
          ..write('phaseUntil: $phaseUntil, ')
          ..write('levers: $levers, ')
          ..write('endedOn: $endedOn, ')
          ..write('endReason: $endReason')
          ..write(')'))
        .toString();
  }
}

class $GoalWeeksTable extends GoalWeeks
    with TableInfo<$GoalWeeksTable, GoalWeekRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GoalWeeksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _goalIdMeta = const VerificationMeta('goalId');
  @override
  late final GeneratedColumn<int> goalId = GeneratedColumn<int>(
    'goal_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES goals (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _mondayMeta = const VerificationMeta('monday');
  @override
  late final GeneratedColumn<String> monday = GeneratedColumn<String>(
    'monday',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _inputsMeta = const VerificationMeta('inputs');
  @override
  late final GeneratedColumn<String> inputs = GeneratedColumn<String>(
    'inputs',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ruleMeta = const VerificationMeta('rule');
  @override
  late final GeneratedColumn<String> rule = GeneratedColumn<String>(
    'rule',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actionMeta = const VerificationMeta('action');
  @override
  late final GeneratedColumn<String> action = GeneratedColumn<String>(
    'action',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _changeMeta = const VerificationMeta('change');
  @override
  late final GeneratedColumn<String> change = GeneratedColumn<String>(
    'change',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _answerMeta = const VerificationMeta('answer');
  @override
  late final GeneratedColumn<String> answer = GeneratedColumn<String>(
    'answer',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    goalId,
    monday,
    inputs,
    rule,
    action,
    change,
    answer,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'goal_weeks';
  @override
  VerificationContext validateIntegrity(
    Insertable<GoalWeekRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('goal_id')) {
      context.handle(
        _goalIdMeta,
        goalId.isAcceptableOrUnknown(data['goal_id']!, _goalIdMeta),
      );
    } else if (isInserting) {
      context.missing(_goalIdMeta);
    }
    if (data.containsKey('monday')) {
      context.handle(
        _mondayMeta,
        monday.isAcceptableOrUnknown(data['monday']!, _mondayMeta),
      );
    } else if (isInserting) {
      context.missing(_mondayMeta);
    }
    if (data.containsKey('inputs')) {
      context.handle(
        _inputsMeta,
        inputs.isAcceptableOrUnknown(data['inputs']!, _inputsMeta),
      );
    } else if (isInserting) {
      context.missing(_inputsMeta);
    }
    if (data.containsKey('rule')) {
      context.handle(
        _ruleMeta,
        rule.isAcceptableOrUnknown(data['rule']!, _ruleMeta),
      );
    } else if (isInserting) {
      context.missing(_ruleMeta);
    }
    if (data.containsKey('action')) {
      context.handle(
        _actionMeta,
        action.isAcceptableOrUnknown(data['action']!, _actionMeta),
      );
    } else if (isInserting) {
      context.missing(_actionMeta);
    }
    if (data.containsKey('change')) {
      context.handle(
        _changeMeta,
        change.isAcceptableOrUnknown(data['change']!, _changeMeta),
      );
    }
    if (data.containsKey('answer')) {
      context.handle(
        _answerMeta,
        answer.isAcceptableOrUnknown(data['answer']!, _answerMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {goalId, monday};
  @override
  GoalWeekRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GoalWeekRow(
      goalId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}goal_id'],
      )!,
      monday: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}monday'],
      )!,
      inputs: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}inputs'],
      )!,
      rule: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rule'],
      )!,
      action: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}action'],
      )!,
      change: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}change'],
      ),
      answer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}answer'],
      ),
    );
  }

  @override
  $GoalWeeksTable createAlias(String alias) {
    return $GoalWeeksTable(attachedDatabase, alias);
  }
}

class GoalWeekRow extends DataClass implements Insertable<GoalWeekRow> {
  final int goalId;
  final String monday;
  final String inputs;
  final String rule;
  final String action;
  final String? change;
  final String? answer;
  const GoalWeekRow({
    required this.goalId,
    required this.monday,
    required this.inputs,
    required this.rule,
    required this.action,
    this.change,
    this.answer,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['goal_id'] = Variable<int>(goalId);
    map['monday'] = Variable<String>(monday);
    map['inputs'] = Variable<String>(inputs);
    map['rule'] = Variable<String>(rule);
    map['action'] = Variable<String>(action);
    if (!nullToAbsent || change != null) {
      map['change'] = Variable<String>(change);
    }
    if (!nullToAbsent || answer != null) {
      map['answer'] = Variable<String>(answer);
    }
    return map;
  }

  GoalWeeksCompanion toCompanion(bool nullToAbsent) {
    return GoalWeeksCompanion(
      goalId: Value(goalId),
      monday: Value(monday),
      inputs: Value(inputs),
      rule: Value(rule),
      action: Value(action),
      change: change == null && nullToAbsent
          ? const Value.absent()
          : Value(change),
      answer: answer == null && nullToAbsent
          ? const Value.absent()
          : Value(answer),
    );
  }

  factory GoalWeekRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GoalWeekRow(
      goalId: serializer.fromJson<int>(json['goalId']),
      monday: serializer.fromJson<String>(json['monday']),
      inputs: serializer.fromJson<String>(json['inputs']),
      rule: serializer.fromJson<String>(json['rule']),
      action: serializer.fromJson<String>(json['action']),
      change: serializer.fromJson<String?>(json['change']),
      answer: serializer.fromJson<String?>(json['answer']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'goalId': serializer.toJson<int>(goalId),
      'monday': serializer.toJson<String>(monday),
      'inputs': serializer.toJson<String>(inputs),
      'rule': serializer.toJson<String>(rule),
      'action': serializer.toJson<String>(action),
      'change': serializer.toJson<String?>(change),
      'answer': serializer.toJson<String?>(answer),
    };
  }

  GoalWeekRow copyWith({
    int? goalId,
    String? monday,
    String? inputs,
    String? rule,
    String? action,
    Value<String?> change = const Value.absent(),
    Value<String?> answer = const Value.absent(),
  }) => GoalWeekRow(
    goalId: goalId ?? this.goalId,
    monday: monday ?? this.monday,
    inputs: inputs ?? this.inputs,
    rule: rule ?? this.rule,
    action: action ?? this.action,
    change: change.present ? change.value : this.change,
    answer: answer.present ? answer.value : this.answer,
  );
  GoalWeekRow copyWithCompanion(GoalWeeksCompanion data) {
    return GoalWeekRow(
      goalId: data.goalId.present ? data.goalId.value : this.goalId,
      monday: data.monday.present ? data.monday.value : this.monday,
      inputs: data.inputs.present ? data.inputs.value : this.inputs,
      rule: data.rule.present ? data.rule.value : this.rule,
      action: data.action.present ? data.action.value : this.action,
      change: data.change.present ? data.change.value : this.change,
      answer: data.answer.present ? data.answer.value : this.answer,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GoalWeekRow(')
          ..write('goalId: $goalId, ')
          ..write('monday: $monday, ')
          ..write('inputs: $inputs, ')
          ..write('rule: $rule, ')
          ..write('action: $action, ')
          ..write('change: $change, ')
          ..write('answer: $answer')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(goalId, monday, inputs, rule, action, change, answer);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GoalWeekRow &&
          other.goalId == this.goalId &&
          other.monday == this.monday &&
          other.inputs == this.inputs &&
          other.rule == this.rule &&
          other.action == this.action &&
          other.change == this.change &&
          other.answer == this.answer);
}

class GoalWeeksCompanion extends UpdateCompanion<GoalWeekRow> {
  final Value<int> goalId;
  final Value<String> monday;
  final Value<String> inputs;
  final Value<String> rule;
  final Value<String> action;
  final Value<String?> change;
  final Value<String?> answer;
  final Value<int> rowid;
  const GoalWeeksCompanion({
    this.goalId = const Value.absent(),
    this.monday = const Value.absent(),
    this.inputs = const Value.absent(),
    this.rule = const Value.absent(),
    this.action = const Value.absent(),
    this.change = const Value.absent(),
    this.answer = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GoalWeeksCompanion.insert({
    required int goalId,
    required String monday,
    required String inputs,
    required String rule,
    required String action,
    this.change = const Value.absent(),
    this.answer = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : goalId = Value(goalId),
       monday = Value(monday),
       inputs = Value(inputs),
       rule = Value(rule),
       action = Value(action);
  static Insertable<GoalWeekRow> custom({
    Expression<int>? goalId,
    Expression<String>? monday,
    Expression<String>? inputs,
    Expression<String>? rule,
    Expression<String>? action,
    Expression<String>? change,
    Expression<String>? answer,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (goalId != null) 'goal_id': goalId,
      if (monday != null) 'monday': monday,
      if (inputs != null) 'inputs': inputs,
      if (rule != null) 'rule': rule,
      if (action != null) 'action': action,
      if (change != null) 'change': change,
      if (answer != null) 'answer': answer,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GoalWeeksCompanion copyWith({
    Value<int>? goalId,
    Value<String>? monday,
    Value<String>? inputs,
    Value<String>? rule,
    Value<String>? action,
    Value<String?>? change,
    Value<String?>? answer,
    Value<int>? rowid,
  }) {
    return GoalWeeksCompanion(
      goalId: goalId ?? this.goalId,
      monday: monday ?? this.monday,
      inputs: inputs ?? this.inputs,
      rule: rule ?? this.rule,
      action: action ?? this.action,
      change: change ?? this.change,
      answer: answer ?? this.answer,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (goalId.present) {
      map['goal_id'] = Variable<int>(goalId.value);
    }
    if (monday.present) {
      map['monday'] = Variable<String>(monday.value);
    }
    if (inputs.present) {
      map['inputs'] = Variable<String>(inputs.value);
    }
    if (rule.present) {
      map['rule'] = Variable<String>(rule.value);
    }
    if (action.present) {
      map['action'] = Variable<String>(action.value);
    }
    if (change.present) {
      map['change'] = Variable<String>(change.value);
    }
    if (answer.present) {
      map['answer'] = Variable<String>(answer.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GoalWeeksCompanion(')
          ..write('goalId: $goalId, ')
          ..write('monday: $monday, ')
          ..write('inputs: $inputs, ')
          ..write('rule: $rule, ')
          ..write('action: $action, ')
          ..write('change: $change, ')
          ..write('answer: $answer, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GoalScreeningsTable extends GoalScreenings
    with TableInfo<$GoalScreeningsTable, GoalScreeningRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GoalScreeningsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _askedOnMeta = const VerificationMeta(
    'askedOn',
  );
  @override
  late final GeneratedColumn<String> askedOn = GeneratedColumn<String>(
    'asked_on',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _softModeMeta = const VerificationMeta(
    'softMode',
  );
  @override
  late final GeneratedColumn<bool> softMode = GeneratedColumn<bool>(
    'soft_mode',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("soft_mode" IN (0, 1))',
    ),
  );
  static const VerificationMeta _pregnantOrBreastfeedingMeta =
      const VerificationMeta('pregnantOrBreastfeeding');
  @override
  late final GeneratedColumn<bool> pregnantOrBreastfeeding =
      GeneratedColumn<bool>(
        'pregnant_or_breastfeeding',
        aliasedName,
        true,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("pregnant_or_breastfeeding" IN (0, 1))',
        ),
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    askedOn,
    softMode,
    pregnantOrBreastfeeding,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'goal_screenings';
  @override
  VerificationContext validateIntegrity(
    Insertable<GoalScreeningRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('asked_on')) {
      context.handle(
        _askedOnMeta,
        askedOn.isAcceptableOrUnknown(data['asked_on']!, _askedOnMeta),
      );
    } else if (isInserting) {
      context.missing(_askedOnMeta);
    }
    if (data.containsKey('soft_mode')) {
      context.handle(
        _softModeMeta,
        softMode.isAcceptableOrUnknown(data['soft_mode']!, _softModeMeta),
      );
    }
    if (data.containsKey('pregnant_or_breastfeeding')) {
      context.handle(
        _pregnantOrBreastfeedingMeta,
        pregnantOrBreastfeeding.isAcceptableOrUnknown(
          data['pregnant_or_breastfeeding']!,
          _pregnantOrBreastfeedingMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GoalScreeningRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GoalScreeningRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      askedOn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}asked_on'],
      )!,
      softMode: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}soft_mode'],
      ),
      pregnantOrBreastfeeding: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pregnant_or_breastfeeding'],
      ),
    );
  }

  @override
  $GoalScreeningsTable createAlias(String alias) {
    return $GoalScreeningsTable(attachedDatabase, alias);
  }
}

class GoalScreeningRow extends DataClass
    implements Insertable<GoalScreeningRow> {
  final int id;
  final String askedOn;
  final bool? softMode;
  final bool? pregnantOrBreastfeeding;
  const GoalScreeningRow({
    required this.id,
    required this.askedOn,
    this.softMode,
    this.pregnantOrBreastfeeding,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['asked_on'] = Variable<String>(askedOn);
    if (!nullToAbsent || softMode != null) {
      map['soft_mode'] = Variable<bool>(softMode);
    }
    if (!nullToAbsent || pregnantOrBreastfeeding != null) {
      map['pregnant_or_breastfeeding'] = Variable<bool>(
        pregnantOrBreastfeeding,
      );
    }
    return map;
  }

  GoalScreeningsCompanion toCompanion(bool nullToAbsent) {
    return GoalScreeningsCompanion(
      id: Value(id),
      askedOn: Value(askedOn),
      softMode: softMode == null && nullToAbsent
          ? const Value.absent()
          : Value(softMode),
      pregnantOrBreastfeeding: pregnantOrBreastfeeding == null && nullToAbsent
          ? const Value.absent()
          : Value(pregnantOrBreastfeeding),
    );
  }

  factory GoalScreeningRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GoalScreeningRow(
      id: serializer.fromJson<int>(json['id']),
      askedOn: serializer.fromJson<String>(json['askedOn']),
      softMode: serializer.fromJson<bool?>(json['softMode']),
      pregnantOrBreastfeeding: serializer.fromJson<bool?>(
        json['pregnantOrBreastfeeding'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'askedOn': serializer.toJson<String>(askedOn),
      'softMode': serializer.toJson<bool?>(softMode),
      'pregnantOrBreastfeeding': serializer.toJson<bool?>(
        pregnantOrBreastfeeding,
      ),
    };
  }

  GoalScreeningRow copyWith({
    int? id,
    String? askedOn,
    Value<bool?> softMode = const Value.absent(),
    Value<bool?> pregnantOrBreastfeeding = const Value.absent(),
  }) => GoalScreeningRow(
    id: id ?? this.id,
    askedOn: askedOn ?? this.askedOn,
    softMode: softMode.present ? softMode.value : this.softMode,
    pregnantOrBreastfeeding: pregnantOrBreastfeeding.present
        ? pregnantOrBreastfeeding.value
        : this.pregnantOrBreastfeeding,
  );
  GoalScreeningRow copyWithCompanion(GoalScreeningsCompanion data) {
    return GoalScreeningRow(
      id: data.id.present ? data.id.value : this.id,
      askedOn: data.askedOn.present ? data.askedOn.value : this.askedOn,
      softMode: data.softMode.present ? data.softMode.value : this.softMode,
      pregnantOrBreastfeeding: data.pregnantOrBreastfeeding.present
          ? data.pregnantOrBreastfeeding.value
          : this.pregnantOrBreastfeeding,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GoalScreeningRow(')
          ..write('id: $id, ')
          ..write('askedOn: $askedOn, ')
          ..write('softMode: $softMode, ')
          ..write('pregnantOrBreastfeeding: $pregnantOrBreastfeeding')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, askedOn, softMode, pregnantOrBreastfeeding);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GoalScreeningRow &&
          other.id == this.id &&
          other.askedOn == this.askedOn &&
          other.softMode == this.softMode &&
          other.pregnantOrBreastfeeding == this.pregnantOrBreastfeeding);
}

class GoalScreeningsCompanion extends UpdateCompanion<GoalScreeningRow> {
  final Value<int> id;
  final Value<String> askedOn;
  final Value<bool?> softMode;
  final Value<bool?> pregnantOrBreastfeeding;
  const GoalScreeningsCompanion({
    this.id = const Value.absent(),
    this.askedOn = const Value.absent(),
    this.softMode = const Value.absent(),
    this.pregnantOrBreastfeeding = const Value.absent(),
  });
  GoalScreeningsCompanion.insert({
    this.id = const Value.absent(),
    required String askedOn,
    this.softMode = const Value.absent(),
    this.pregnantOrBreastfeeding = const Value.absent(),
  }) : askedOn = Value(askedOn);
  static Insertable<GoalScreeningRow> custom({
    Expression<int>? id,
    Expression<String>? askedOn,
    Expression<bool>? softMode,
    Expression<bool>? pregnantOrBreastfeeding,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (askedOn != null) 'asked_on': askedOn,
      if (softMode != null) 'soft_mode': softMode,
      if (pregnantOrBreastfeeding != null)
        'pregnant_or_breastfeeding': pregnantOrBreastfeeding,
    });
  }

  GoalScreeningsCompanion copyWith({
    Value<int>? id,
    Value<String>? askedOn,
    Value<bool?>? softMode,
    Value<bool?>? pregnantOrBreastfeeding,
  }) {
    return GoalScreeningsCompanion(
      id: id ?? this.id,
      askedOn: askedOn ?? this.askedOn,
      softMode: softMode ?? this.softMode,
      pregnantOrBreastfeeding:
          pregnantOrBreastfeeding ?? this.pregnantOrBreastfeeding,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (askedOn.present) {
      map['asked_on'] = Variable<String>(askedOn.value);
    }
    if (softMode.present) {
      map['soft_mode'] = Variable<bool>(softMode.value);
    }
    if (pregnantOrBreastfeeding.present) {
      map['pregnant_or_breastfeeding'] = Variable<bool>(
        pregnantOrBreastfeeding.value,
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GoalScreeningsCompanion(')
          ..write('id: $id, ')
          ..write('askedOn: $askedOn, ')
          ..write('softMode: $softMode, ')
          ..write('pregnantOrBreastfeeding: $pregnantOrBreastfeeding')
          ..write(')'))
        .toString();
  }
}

class $MealsTable extends Meals with TableInfo<$MealsTable, MealRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MealsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _atUtcMsMeta = const VerificationMeta(
    'atUtcMs',
  );
  @override
  late final GeneratedColumn<int> atUtcMs = GeneratedColumn<int>(
    'at_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _offsetMinutesMeta = const VerificationMeta(
    'offsetMinutes',
  );
  @override
  late final GeneratedColumn<int> offsetMinutes = GeneratedColumn<int>(
    'offset_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _proteinMeta = const VerificationMeta(
    'protein',
  );
  @override
  late final GeneratedColumn<bool> protein = GeneratedColumn<bool>(
    'protein',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("protein" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _caffeineMeta = const VerificationMeta(
    'caffeine',
  );
  @override
  late final GeneratedColumn<bool> caffeine = GeneratedColumn<bool>(
    'caffeine',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("caffeine" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _heavyMeta = const VerificationMeta('heavy');
  @override
  late final GeneratedColumn<bool> heavy = GeneratedColumn<bool>(
    'heavy',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("heavy" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _friedMeta = const VerificationMeta('fried');
  @override
  late final GeneratedColumn<bool> fried = GeneratedColumn<bool>(
    'fried',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("fried" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _sugarMeta = const VerificationMeta('sugar');
  @override
  late final GeneratedColumn<bool> sugar = GeneratedColumn<bool>(
    'sugar',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sugar" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _vegMeta = const VerificationMeta('veg');
  @override
  late final GeneratedColumn<String> veg = GeneratedColumn<String>(
    'veg',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _alcoholMeta = const VerificationMeta(
    'alcohol',
  );
  @override
  late final GeneratedColumn<String> alcohol = GeneratedColumn<String>(
    'alcohol',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _processedMeta = const VerificationMeta(
    'processed',
  );
  @override
  late final GeneratedColumn<String> processed = GeneratedColumn<String>(
    'processed',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _placeMeta = const VerificationMeta('place');
  @override
  late final GeneratedColumn<String> place = GeneratedColumn<String>(
    'place',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastMealMeta = const VerificationMeta(
    'lastMeal',
  );
  @override
  late final GeneratedColumn<bool> lastMeal = GeneratedColumn<bool>(
    'last_meal',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("last_meal" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _photoMeta = const VerificationMeta('photo');
  @override
  late final GeneratedColumn<String> photo = GeneratedColumn<String>(
    'photo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _createdAtUtcMsMeta = const VerificationMeta(
    'createdAtUtcMs',
  );
  @override
  late final GeneratedColumn<int> createdAtUtcMs = GeneratedColumn<int>(
    'created_at_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _keepOnPhoneMeta = const VerificationMeta(
    'keepOnPhone',
  );
  @override
  late final GeneratedColumn<bool> keepOnPhone = GeneratedColumn<bool>(
    'keep_on_phone',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("keep_on_phone" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    atUtcMs,
    offsetMinutes,
    kind,
    protein,
    caffeine,
    heavy,
    fried,
    sugar,
    veg,
    alcohol,
    processed,
    place,
    lastMeal,
    photo,
    createdAtUtcMs,
    keepOnPhone,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meals';
  @override
  VerificationContext validateIntegrity(
    Insertable<MealRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('at_utc_ms')) {
      context.handle(
        _atUtcMsMeta,
        atUtcMs.isAcceptableOrUnknown(data['at_utc_ms']!, _atUtcMsMeta),
      );
    } else if (isInserting) {
      context.missing(_atUtcMsMeta);
    }
    if (data.containsKey('offset_minutes')) {
      context.handle(
        _offsetMinutesMeta,
        offsetMinutes.isAcceptableOrUnknown(
          data['offset_minutes']!,
          _offsetMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_offsetMinutesMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    }
    if (data.containsKey('protein')) {
      context.handle(
        _proteinMeta,
        protein.isAcceptableOrUnknown(data['protein']!, _proteinMeta),
      );
    }
    if (data.containsKey('caffeine')) {
      context.handle(
        _caffeineMeta,
        caffeine.isAcceptableOrUnknown(data['caffeine']!, _caffeineMeta),
      );
    }
    if (data.containsKey('heavy')) {
      context.handle(
        _heavyMeta,
        heavy.isAcceptableOrUnknown(data['heavy']!, _heavyMeta),
      );
    }
    if (data.containsKey('fried')) {
      context.handle(
        _friedMeta,
        fried.isAcceptableOrUnknown(data['fried']!, _friedMeta),
      );
    }
    if (data.containsKey('sugar')) {
      context.handle(
        _sugarMeta,
        sugar.isAcceptableOrUnknown(data['sugar']!, _sugarMeta),
      );
    }
    if (data.containsKey('veg')) {
      context.handle(
        _vegMeta,
        veg.isAcceptableOrUnknown(data['veg']!, _vegMeta),
      );
    }
    if (data.containsKey('alcohol')) {
      context.handle(
        _alcoholMeta,
        alcohol.isAcceptableOrUnknown(data['alcohol']!, _alcoholMeta),
      );
    }
    if (data.containsKey('processed')) {
      context.handle(
        _processedMeta,
        processed.isAcceptableOrUnknown(data['processed']!, _processedMeta),
      );
    }
    if (data.containsKey('place')) {
      context.handle(
        _placeMeta,
        place.isAcceptableOrUnknown(data['place']!, _placeMeta),
      );
    }
    if (data.containsKey('last_meal')) {
      context.handle(
        _lastMealMeta,
        lastMeal.isAcceptableOrUnknown(data['last_meal']!, _lastMealMeta),
      );
    }
    if (data.containsKey('photo')) {
      context.handle(
        _photoMeta,
        photo.isAcceptableOrUnknown(data['photo']!, _photoMeta),
      );
    }
    if (data.containsKey('created_at_utc_ms')) {
      context.handle(
        _createdAtUtcMsMeta,
        createdAtUtcMs.isAcceptableOrUnknown(
          data['created_at_utc_ms']!,
          _createdAtUtcMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMsMeta);
    }
    if (data.containsKey('keep_on_phone')) {
      context.handle(
        _keepOnPhoneMeta,
        keepOnPhone.isAcceptableOrUnknown(
          data['keep_on_phone']!,
          _keepOnPhoneMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MealRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MealRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      atUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}at_utc_ms'],
      )!,
      offsetMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}offset_minutes'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      ),
      protein: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}protein'],
      )!,
      caffeine: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}caffeine'],
      )!,
      heavy: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}heavy'],
      )!,
      fried: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}fried'],
      )!,
      sugar: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sugar'],
      )!,
      veg: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}veg'],
      ),
      alcohol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alcohol'],
      ),
      processed: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}processed'],
      ),
      place: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}place'],
      ),
      lastMeal: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}last_meal'],
      )!,
      photo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo'],
      ),
      createdAtUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc_ms'],
      )!,
      keepOnPhone: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}keep_on_phone'],
      )!,
    );
  }

  @override
  $MealsTable createAlias(String alias) {
    return $MealsTable(attachedDatabase, alias);
  }
}

class MealRow extends DataClass implements Insertable<MealRow> {
  final int id;
  final int atUtcMs;
  final int offsetMinutes;
  final String? kind;
  final bool protein;
  final bool caffeine;
  final bool heavy;
  final bool fried;
  final bool sugar;
  final String? veg;
  final String? alcohol;
  final String? processed;
  final String? place;
  final bool lastMeal;
  final String? photo;
  final int createdAtUtcMs;
  final bool keepOnPhone;
  const MealRow({
    required this.id,
    required this.atUtcMs,
    required this.offsetMinutes,
    this.kind,
    required this.protein,
    required this.caffeine,
    required this.heavy,
    required this.fried,
    required this.sugar,
    this.veg,
    this.alcohol,
    this.processed,
    this.place,
    required this.lastMeal,
    this.photo,
    required this.createdAtUtcMs,
    required this.keepOnPhone,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['at_utc_ms'] = Variable<int>(atUtcMs);
    map['offset_minutes'] = Variable<int>(offsetMinutes);
    if (!nullToAbsent || kind != null) {
      map['kind'] = Variable<String>(kind);
    }
    map['protein'] = Variable<bool>(protein);
    map['caffeine'] = Variable<bool>(caffeine);
    map['heavy'] = Variable<bool>(heavy);
    map['fried'] = Variable<bool>(fried);
    map['sugar'] = Variable<bool>(sugar);
    if (!nullToAbsent || veg != null) {
      map['veg'] = Variable<String>(veg);
    }
    if (!nullToAbsent || alcohol != null) {
      map['alcohol'] = Variable<String>(alcohol);
    }
    if (!nullToAbsent || processed != null) {
      map['processed'] = Variable<String>(processed);
    }
    if (!nullToAbsent || place != null) {
      map['place'] = Variable<String>(place);
    }
    map['last_meal'] = Variable<bool>(lastMeal);
    if (!nullToAbsent || photo != null) {
      map['photo'] = Variable<String>(photo);
    }
    map['created_at_utc_ms'] = Variable<int>(createdAtUtcMs);
    map['keep_on_phone'] = Variable<bool>(keepOnPhone);
    return map;
  }

  MealsCompanion toCompanion(bool nullToAbsent) {
    return MealsCompanion(
      id: Value(id),
      atUtcMs: Value(atUtcMs),
      offsetMinutes: Value(offsetMinutes),
      kind: kind == null && nullToAbsent ? const Value.absent() : Value(kind),
      protein: Value(protein),
      caffeine: Value(caffeine),
      heavy: Value(heavy),
      fried: Value(fried),
      sugar: Value(sugar),
      veg: veg == null && nullToAbsent ? const Value.absent() : Value(veg),
      alcohol: alcohol == null && nullToAbsent
          ? const Value.absent()
          : Value(alcohol),
      processed: processed == null && nullToAbsent
          ? const Value.absent()
          : Value(processed),
      place: place == null && nullToAbsent
          ? const Value.absent()
          : Value(place),
      lastMeal: Value(lastMeal),
      photo: photo == null && nullToAbsent
          ? const Value.absent()
          : Value(photo),
      createdAtUtcMs: Value(createdAtUtcMs),
      keepOnPhone: Value(keepOnPhone),
    );
  }

  factory MealRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MealRow(
      id: serializer.fromJson<int>(json['id']),
      atUtcMs: serializer.fromJson<int>(json['atUtcMs']),
      offsetMinutes: serializer.fromJson<int>(json['offsetMinutes']),
      kind: serializer.fromJson<String?>(json['kind']),
      protein: serializer.fromJson<bool>(json['protein']),
      caffeine: serializer.fromJson<bool>(json['caffeine']),
      heavy: serializer.fromJson<bool>(json['heavy']),
      fried: serializer.fromJson<bool>(json['fried']),
      sugar: serializer.fromJson<bool>(json['sugar']),
      veg: serializer.fromJson<String?>(json['veg']),
      alcohol: serializer.fromJson<String?>(json['alcohol']),
      processed: serializer.fromJson<String?>(json['processed']),
      place: serializer.fromJson<String?>(json['place']),
      lastMeal: serializer.fromJson<bool>(json['lastMeal']),
      photo: serializer.fromJson<String?>(json['photo']),
      createdAtUtcMs: serializer.fromJson<int>(json['createdAtUtcMs']),
      keepOnPhone: serializer.fromJson<bool>(json['keepOnPhone']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'atUtcMs': serializer.toJson<int>(atUtcMs),
      'offsetMinutes': serializer.toJson<int>(offsetMinutes),
      'kind': serializer.toJson<String?>(kind),
      'protein': serializer.toJson<bool>(protein),
      'caffeine': serializer.toJson<bool>(caffeine),
      'heavy': serializer.toJson<bool>(heavy),
      'fried': serializer.toJson<bool>(fried),
      'sugar': serializer.toJson<bool>(sugar),
      'veg': serializer.toJson<String?>(veg),
      'alcohol': serializer.toJson<String?>(alcohol),
      'processed': serializer.toJson<String?>(processed),
      'place': serializer.toJson<String?>(place),
      'lastMeal': serializer.toJson<bool>(lastMeal),
      'photo': serializer.toJson<String?>(photo),
      'createdAtUtcMs': serializer.toJson<int>(createdAtUtcMs),
      'keepOnPhone': serializer.toJson<bool>(keepOnPhone),
    };
  }

  MealRow copyWith({
    int? id,
    int? atUtcMs,
    int? offsetMinutes,
    Value<String?> kind = const Value.absent(),
    bool? protein,
    bool? caffeine,
    bool? heavy,
    bool? fried,
    bool? sugar,
    Value<String?> veg = const Value.absent(),
    Value<String?> alcohol = const Value.absent(),
    Value<String?> processed = const Value.absent(),
    Value<String?> place = const Value.absent(),
    bool? lastMeal,
    Value<String?> photo = const Value.absent(),
    int? createdAtUtcMs,
    bool? keepOnPhone,
  }) => MealRow(
    id: id ?? this.id,
    atUtcMs: atUtcMs ?? this.atUtcMs,
    offsetMinutes: offsetMinutes ?? this.offsetMinutes,
    kind: kind.present ? kind.value : this.kind,
    protein: protein ?? this.protein,
    caffeine: caffeine ?? this.caffeine,
    heavy: heavy ?? this.heavy,
    fried: fried ?? this.fried,
    sugar: sugar ?? this.sugar,
    veg: veg.present ? veg.value : this.veg,
    alcohol: alcohol.present ? alcohol.value : this.alcohol,
    processed: processed.present ? processed.value : this.processed,
    place: place.present ? place.value : this.place,
    lastMeal: lastMeal ?? this.lastMeal,
    photo: photo.present ? photo.value : this.photo,
    createdAtUtcMs: createdAtUtcMs ?? this.createdAtUtcMs,
    keepOnPhone: keepOnPhone ?? this.keepOnPhone,
  );
  MealRow copyWithCompanion(MealsCompanion data) {
    return MealRow(
      id: data.id.present ? data.id.value : this.id,
      atUtcMs: data.atUtcMs.present ? data.atUtcMs.value : this.atUtcMs,
      offsetMinutes: data.offsetMinutes.present
          ? data.offsetMinutes.value
          : this.offsetMinutes,
      kind: data.kind.present ? data.kind.value : this.kind,
      protein: data.protein.present ? data.protein.value : this.protein,
      caffeine: data.caffeine.present ? data.caffeine.value : this.caffeine,
      heavy: data.heavy.present ? data.heavy.value : this.heavy,
      fried: data.fried.present ? data.fried.value : this.fried,
      sugar: data.sugar.present ? data.sugar.value : this.sugar,
      veg: data.veg.present ? data.veg.value : this.veg,
      alcohol: data.alcohol.present ? data.alcohol.value : this.alcohol,
      processed: data.processed.present ? data.processed.value : this.processed,
      place: data.place.present ? data.place.value : this.place,
      lastMeal: data.lastMeal.present ? data.lastMeal.value : this.lastMeal,
      photo: data.photo.present ? data.photo.value : this.photo,
      createdAtUtcMs: data.createdAtUtcMs.present
          ? data.createdAtUtcMs.value
          : this.createdAtUtcMs,
      keepOnPhone: data.keepOnPhone.present
          ? data.keepOnPhone.value
          : this.keepOnPhone,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MealRow(')
          ..write('id: $id, ')
          ..write('atUtcMs: $atUtcMs, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('kind: $kind, ')
          ..write('protein: $protein, ')
          ..write('caffeine: $caffeine, ')
          ..write('heavy: $heavy, ')
          ..write('fried: $fried, ')
          ..write('sugar: $sugar, ')
          ..write('veg: $veg, ')
          ..write('alcohol: $alcohol, ')
          ..write('processed: $processed, ')
          ..write('place: $place, ')
          ..write('lastMeal: $lastMeal, ')
          ..write('photo: $photo, ')
          ..write('createdAtUtcMs: $createdAtUtcMs, ')
          ..write('keepOnPhone: $keepOnPhone')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    atUtcMs,
    offsetMinutes,
    kind,
    protein,
    caffeine,
    heavy,
    fried,
    sugar,
    veg,
    alcohol,
    processed,
    place,
    lastMeal,
    photo,
    createdAtUtcMs,
    keepOnPhone,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MealRow &&
          other.id == this.id &&
          other.atUtcMs == this.atUtcMs &&
          other.offsetMinutes == this.offsetMinutes &&
          other.kind == this.kind &&
          other.protein == this.protein &&
          other.caffeine == this.caffeine &&
          other.heavy == this.heavy &&
          other.fried == this.fried &&
          other.sugar == this.sugar &&
          other.veg == this.veg &&
          other.alcohol == this.alcohol &&
          other.processed == this.processed &&
          other.place == this.place &&
          other.lastMeal == this.lastMeal &&
          other.photo == this.photo &&
          other.createdAtUtcMs == this.createdAtUtcMs &&
          other.keepOnPhone == this.keepOnPhone);
}

class MealsCompanion extends UpdateCompanion<MealRow> {
  final Value<int> id;
  final Value<int> atUtcMs;
  final Value<int> offsetMinutes;
  final Value<String?> kind;
  final Value<bool> protein;
  final Value<bool> caffeine;
  final Value<bool> heavy;
  final Value<bool> fried;
  final Value<bool> sugar;
  final Value<String?> veg;
  final Value<String?> alcohol;
  final Value<String?> processed;
  final Value<String?> place;
  final Value<bool> lastMeal;
  final Value<String?> photo;
  final Value<int> createdAtUtcMs;
  final Value<bool> keepOnPhone;
  const MealsCompanion({
    this.id = const Value.absent(),
    this.atUtcMs = const Value.absent(),
    this.offsetMinutes = const Value.absent(),
    this.kind = const Value.absent(),
    this.protein = const Value.absent(),
    this.caffeine = const Value.absent(),
    this.heavy = const Value.absent(),
    this.fried = const Value.absent(),
    this.sugar = const Value.absent(),
    this.veg = const Value.absent(),
    this.alcohol = const Value.absent(),
    this.processed = const Value.absent(),
    this.place = const Value.absent(),
    this.lastMeal = const Value.absent(),
    this.photo = const Value.absent(),
    this.createdAtUtcMs = const Value.absent(),
    this.keepOnPhone = const Value.absent(),
  });
  MealsCompanion.insert({
    this.id = const Value.absent(),
    required int atUtcMs,
    required int offsetMinutes,
    this.kind = const Value.absent(),
    this.protein = const Value.absent(),
    this.caffeine = const Value.absent(),
    this.heavy = const Value.absent(),
    this.fried = const Value.absent(),
    this.sugar = const Value.absent(),
    this.veg = const Value.absent(),
    this.alcohol = const Value.absent(),
    this.processed = const Value.absent(),
    this.place = const Value.absent(),
    this.lastMeal = const Value.absent(),
    this.photo = const Value.absent(),
    required int createdAtUtcMs,
    this.keepOnPhone = const Value.absent(),
  }) : atUtcMs = Value(atUtcMs),
       offsetMinutes = Value(offsetMinutes),
       createdAtUtcMs = Value(createdAtUtcMs);
  static Insertable<MealRow> custom({
    Expression<int>? id,
    Expression<int>? atUtcMs,
    Expression<int>? offsetMinutes,
    Expression<String>? kind,
    Expression<bool>? protein,
    Expression<bool>? caffeine,
    Expression<bool>? heavy,
    Expression<bool>? fried,
    Expression<bool>? sugar,
    Expression<String>? veg,
    Expression<String>? alcohol,
    Expression<String>? processed,
    Expression<String>? place,
    Expression<bool>? lastMeal,
    Expression<String>? photo,
    Expression<int>? createdAtUtcMs,
    Expression<bool>? keepOnPhone,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (atUtcMs != null) 'at_utc_ms': atUtcMs,
      if (offsetMinutes != null) 'offset_minutes': offsetMinutes,
      if (kind != null) 'kind': kind,
      if (protein != null) 'protein': protein,
      if (caffeine != null) 'caffeine': caffeine,
      if (heavy != null) 'heavy': heavy,
      if (fried != null) 'fried': fried,
      if (sugar != null) 'sugar': sugar,
      if (veg != null) 'veg': veg,
      if (alcohol != null) 'alcohol': alcohol,
      if (processed != null) 'processed': processed,
      if (place != null) 'place': place,
      if (lastMeal != null) 'last_meal': lastMeal,
      if (photo != null) 'photo': photo,
      if (createdAtUtcMs != null) 'created_at_utc_ms': createdAtUtcMs,
      if (keepOnPhone != null) 'keep_on_phone': keepOnPhone,
    });
  }

  MealsCompanion copyWith({
    Value<int>? id,
    Value<int>? atUtcMs,
    Value<int>? offsetMinutes,
    Value<String?>? kind,
    Value<bool>? protein,
    Value<bool>? caffeine,
    Value<bool>? heavy,
    Value<bool>? fried,
    Value<bool>? sugar,
    Value<String?>? veg,
    Value<String?>? alcohol,
    Value<String?>? processed,
    Value<String?>? place,
    Value<bool>? lastMeal,
    Value<String?>? photo,
    Value<int>? createdAtUtcMs,
    Value<bool>? keepOnPhone,
  }) {
    return MealsCompanion(
      id: id ?? this.id,
      atUtcMs: atUtcMs ?? this.atUtcMs,
      offsetMinutes: offsetMinutes ?? this.offsetMinutes,
      kind: kind ?? this.kind,
      protein: protein ?? this.protein,
      caffeine: caffeine ?? this.caffeine,
      heavy: heavy ?? this.heavy,
      fried: fried ?? this.fried,
      sugar: sugar ?? this.sugar,
      veg: veg ?? this.veg,
      alcohol: alcohol ?? this.alcohol,
      processed: processed ?? this.processed,
      place: place ?? this.place,
      lastMeal: lastMeal ?? this.lastMeal,
      photo: photo ?? this.photo,
      createdAtUtcMs: createdAtUtcMs ?? this.createdAtUtcMs,
      keepOnPhone: keepOnPhone ?? this.keepOnPhone,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (atUtcMs.present) {
      map['at_utc_ms'] = Variable<int>(atUtcMs.value);
    }
    if (offsetMinutes.present) {
      map['offset_minutes'] = Variable<int>(offsetMinutes.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (protein.present) {
      map['protein'] = Variable<bool>(protein.value);
    }
    if (caffeine.present) {
      map['caffeine'] = Variable<bool>(caffeine.value);
    }
    if (heavy.present) {
      map['heavy'] = Variable<bool>(heavy.value);
    }
    if (fried.present) {
      map['fried'] = Variable<bool>(fried.value);
    }
    if (sugar.present) {
      map['sugar'] = Variable<bool>(sugar.value);
    }
    if (veg.present) {
      map['veg'] = Variable<String>(veg.value);
    }
    if (alcohol.present) {
      map['alcohol'] = Variable<String>(alcohol.value);
    }
    if (processed.present) {
      map['processed'] = Variable<String>(processed.value);
    }
    if (place.present) {
      map['place'] = Variable<String>(place.value);
    }
    if (lastMeal.present) {
      map['last_meal'] = Variable<bool>(lastMeal.value);
    }
    if (photo.present) {
      map['photo'] = Variable<String>(photo.value);
    }
    if (createdAtUtcMs.present) {
      map['created_at_utc_ms'] = Variable<int>(createdAtUtcMs.value);
    }
    if (keepOnPhone.present) {
      map['keep_on_phone'] = Variable<bool>(keepOnPhone.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MealsCompanion(')
          ..write('id: $id, ')
          ..write('atUtcMs: $atUtcMs, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('kind: $kind, ')
          ..write('protein: $protein, ')
          ..write('caffeine: $caffeine, ')
          ..write('heavy: $heavy, ')
          ..write('fried: $fried, ')
          ..write('sugar: $sugar, ')
          ..write('veg: $veg, ')
          ..write('alcohol: $alcohol, ')
          ..write('processed: $processed, ')
          ..write('place: $place, ')
          ..write('lastMeal: $lastMeal, ')
          ..write('photo: $photo, ')
          ..write('createdAtUtcMs: $createdAtUtcMs, ')
          ..write('keepOnPhone: $keepOnPhone')
          ..write(')'))
        .toString();
  }
}

class $AiReportsTable extends AiReports
    with TableInfo<$AiReportsTable, AiReportRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AiReportsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _createdAtUtcMsMeta = const VerificationMeta(
    'createdAtUtcMs',
  );
  @override
  late final GeneratedColumn<int> createdAtUtcMs = GeneratedColumn<int>(
    'created_at_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _offsetMinMeta = const VerificationMeta(
    'offsetMin',
  );
  @override
  late final GeneratedColumn<int> offsetMin = GeneratedColumn<int>(
    'offset_min',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contextSchemaMeta = const VerificationMeta(
    'contextSchema',
  );
  @override
  late final GeneratedColumn<String> contextSchema = GeneratedColumn<String>(
    'context_schema',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contextSha256Meta = const VerificationMeta(
    'contextSha256',
  );
  @override
  late final GeneratedColumn<String> contextSha256 = GeneratedColumn<String>(
    'context_sha256',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _detailLevelMeta = const VerificationMeta(
    'detailLevel',
  );
  @override
  late final GeneratedColumn<String> detailLevel = GeneratedColumn<String>(
    'detail_level',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _promptVersionMeta = const VerificationMeta(
    'promptVersion',
  );
  @override
  late final GeneratedColumn<String> promptVersion = GeneratedColumn<String>(
    'prompt_version',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _providerHostMeta = const VerificationMeta(
    'providerHost',
  );
  @override
  late final GeneratedColumn<String> providerHost = GeneratedColumn<String>(
    'provider_host',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modelMeta = const VerificationMeta('model');
  @override
  late final GeneratedColumn<String> model = GeneratedColumn<String>(
    'model',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cardsJsonMeta = const VerificationMeta(
    'cardsJson',
  );
  @override
  late final GeneratedColumn<String> cardsJson = GeneratedColumn<String>(
    'cards_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rawTextMeta = const VerificationMeta(
    'rawText',
  );
  @override
  late final GeneratedColumn<String> rawText = GeneratedColumn<String>(
    'raw_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _droppedCardsMeta = const VerificationMeta(
    'droppedCards',
  );
  @override
  late final GeneratedColumn<int> droppedCards = GeneratedColumn<int>(
    'dropped_cards',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _promptTokensMeta = const VerificationMeta(
    'promptTokens',
  );
  @override
  late final GeneratedColumn<int> promptTokens = GeneratedColumn<int>(
    'prompt_tokens',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _completionTokensMeta = const VerificationMeta(
    'completionTokens',
  );
  @override
  late final GeneratedColumn<int> completionTokens = GeneratedColumn<int>(
    'completion_tokens',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reasoningTokensMeta = const VerificationMeta(
    'reasoningTokens',
  );
  @override
  late final GeneratedColumn<int> reasoningTokens = GeneratedColumn<int>(
    'reasoning_tokens',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _costMeta = const VerificationMeta('cost');
  @override
  late final GeneratedColumn<double> cost = GeneratedColumn<double>(
    'cost',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _costCurrencyMeta = const VerificationMeta(
    'costCurrency',
  );
  @override
  late final GeneratedColumn<String> costCurrency = GeneratedColumn<String>(
    'cost_currency',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _costSourceMeta = const VerificationMeta(
    'costSource',
  );
  @override
  late final GeneratedColumn<String> costSource = GeneratedColumn<String>(
    'cost_source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationMsMeta = const VerificationMeta(
    'durationMs',
  );
  @override
  late final GeneratedColumn<int> durationMs = GeneratedColumn<int>(
    'duration_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _errorKindMeta = const VerificationMeta(
    'errorKind',
  );
  @override
  late final GeneratedColumn<String> errorKind = GeneratedColumn<String>(
    'error_kind',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAtUtcMs,
    offsetMin,
    kind,
    contextSchema,
    contextSha256,
    detailLevel,
    promptVersion,
    providerHost,
    model,
    status,
    payloadJson,
    cardsJson,
    rawText,
    droppedCards,
    promptTokens,
    completionTokens,
    reasoningTokens,
    cost,
    costCurrency,
    costSource,
    durationMs,
    errorKind,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ai_reports';
  @override
  VerificationContext validateIntegrity(
    Insertable<AiReportRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('created_at_utc_ms')) {
      context.handle(
        _createdAtUtcMsMeta,
        createdAtUtcMs.isAcceptableOrUnknown(
          data['created_at_utc_ms']!,
          _createdAtUtcMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMsMeta);
    }
    if (data.containsKey('offset_min')) {
      context.handle(
        _offsetMinMeta,
        offsetMin.isAcceptableOrUnknown(data['offset_min']!, _offsetMinMeta),
      );
    } else if (isInserting) {
      context.missing(_offsetMinMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('context_schema')) {
      context.handle(
        _contextSchemaMeta,
        contextSchema.isAcceptableOrUnknown(
          data['context_schema']!,
          _contextSchemaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contextSchemaMeta);
    }
    if (data.containsKey('context_sha256')) {
      context.handle(
        _contextSha256Meta,
        contextSha256.isAcceptableOrUnknown(
          data['context_sha256']!,
          _contextSha256Meta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contextSha256Meta);
    }
    if (data.containsKey('detail_level')) {
      context.handle(
        _detailLevelMeta,
        detailLevel.isAcceptableOrUnknown(
          data['detail_level']!,
          _detailLevelMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_detailLevelMeta);
    }
    if (data.containsKey('prompt_version')) {
      context.handle(
        _promptVersionMeta,
        promptVersion.isAcceptableOrUnknown(
          data['prompt_version']!,
          _promptVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_promptVersionMeta);
    }
    if (data.containsKey('provider_host')) {
      context.handle(
        _providerHostMeta,
        providerHost.isAcceptableOrUnknown(
          data['provider_host']!,
          _providerHostMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_providerHostMeta);
    }
    if (data.containsKey('model')) {
      context.handle(
        _modelMeta,
        model.isAcceptableOrUnknown(data['model']!, _modelMeta),
      );
    } else if (isInserting) {
      context.missing(_modelMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    }
    if (data.containsKey('cards_json')) {
      context.handle(
        _cardsJsonMeta,
        cardsJson.isAcceptableOrUnknown(data['cards_json']!, _cardsJsonMeta),
      );
    }
    if (data.containsKey('raw_text')) {
      context.handle(
        _rawTextMeta,
        rawText.isAcceptableOrUnknown(data['raw_text']!, _rawTextMeta),
      );
    }
    if (data.containsKey('dropped_cards')) {
      context.handle(
        _droppedCardsMeta,
        droppedCards.isAcceptableOrUnknown(
          data['dropped_cards']!,
          _droppedCardsMeta,
        ),
      );
    }
    if (data.containsKey('prompt_tokens')) {
      context.handle(
        _promptTokensMeta,
        promptTokens.isAcceptableOrUnknown(
          data['prompt_tokens']!,
          _promptTokensMeta,
        ),
      );
    }
    if (data.containsKey('completion_tokens')) {
      context.handle(
        _completionTokensMeta,
        completionTokens.isAcceptableOrUnknown(
          data['completion_tokens']!,
          _completionTokensMeta,
        ),
      );
    }
    if (data.containsKey('reasoning_tokens')) {
      context.handle(
        _reasoningTokensMeta,
        reasoningTokens.isAcceptableOrUnknown(
          data['reasoning_tokens']!,
          _reasoningTokensMeta,
        ),
      );
    }
    if (data.containsKey('cost')) {
      context.handle(
        _costMeta,
        cost.isAcceptableOrUnknown(data['cost']!, _costMeta),
      );
    }
    if (data.containsKey('cost_currency')) {
      context.handle(
        _costCurrencyMeta,
        costCurrency.isAcceptableOrUnknown(
          data['cost_currency']!,
          _costCurrencyMeta,
        ),
      );
    }
    if (data.containsKey('cost_source')) {
      context.handle(
        _costSourceMeta,
        costSource.isAcceptableOrUnknown(data['cost_source']!, _costSourceMeta),
      );
    } else if (isInserting) {
      context.missing(_costSourceMeta);
    }
    if (data.containsKey('duration_ms')) {
      context.handle(
        _durationMsMeta,
        durationMs.isAcceptableOrUnknown(data['duration_ms']!, _durationMsMeta),
      );
    }
    if (data.containsKey('error_kind')) {
      context.handle(
        _errorKindMeta,
        errorKind.isAcceptableOrUnknown(data['error_kind']!, _errorKindMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AiReportRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AiReportRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      createdAtUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc_ms'],
      )!,
      offsetMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}offset_min'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      contextSchema: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}context_schema'],
      )!,
      contextSha256: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}context_sha256'],
      )!,
      detailLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}detail_level'],
      )!,
      promptVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prompt_version'],
      )!,
      providerHost: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}provider_host'],
      )!,
      model: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      ),
      cardsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cards_json'],
      ),
      rawText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}raw_text'],
      ),
      droppedCards: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dropped_cards'],
      )!,
      promptTokens: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}prompt_tokens'],
      ),
      completionTokens: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}completion_tokens'],
      ),
      reasoningTokens: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reasoning_tokens'],
      ),
      cost: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}cost'],
      ),
      costCurrency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cost_currency'],
      ),
      costSource: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cost_source'],
      )!,
      durationMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_ms'],
      ),
      errorKind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}error_kind'],
      ),
    );
  }

  @override
  $AiReportsTable createAlias(String alias) {
    return $AiReportsTable(attachedDatabase, alias);
  }
}

class AiReportRow extends DataClass implements Insertable<AiReportRow> {
  final int id;
  final int createdAtUtcMs;
  final int offsetMin;
  final String kind;
  final String contextSchema;
  final String contextSha256;
  final String detailLevel;
  final String promptVersion;
  final String providerHost;
  final String model;
  final String status;
  final String? payloadJson;
  final String? cardsJson;
  final String? rawText;
  final int droppedCards;
  final int? promptTokens;
  final int? completionTokens;
  final int? reasoningTokens;
  final double? cost;
  final String? costCurrency;
  final String costSource;
  final int? durationMs;
  final String? errorKind;
  const AiReportRow({
    required this.id,
    required this.createdAtUtcMs,
    required this.offsetMin,
    required this.kind,
    required this.contextSchema,
    required this.contextSha256,
    required this.detailLevel,
    required this.promptVersion,
    required this.providerHost,
    required this.model,
    required this.status,
    this.payloadJson,
    this.cardsJson,
    this.rawText,
    required this.droppedCards,
    this.promptTokens,
    this.completionTokens,
    this.reasoningTokens,
    this.cost,
    this.costCurrency,
    required this.costSource,
    this.durationMs,
    this.errorKind,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['created_at_utc_ms'] = Variable<int>(createdAtUtcMs);
    map['offset_min'] = Variable<int>(offsetMin);
    map['kind'] = Variable<String>(kind);
    map['context_schema'] = Variable<String>(contextSchema);
    map['context_sha256'] = Variable<String>(contextSha256);
    map['detail_level'] = Variable<String>(detailLevel);
    map['prompt_version'] = Variable<String>(promptVersion);
    map['provider_host'] = Variable<String>(providerHost);
    map['model'] = Variable<String>(model);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || payloadJson != null) {
      map['payload_json'] = Variable<String>(payloadJson);
    }
    if (!nullToAbsent || cardsJson != null) {
      map['cards_json'] = Variable<String>(cardsJson);
    }
    if (!nullToAbsent || rawText != null) {
      map['raw_text'] = Variable<String>(rawText);
    }
    map['dropped_cards'] = Variable<int>(droppedCards);
    if (!nullToAbsent || promptTokens != null) {
      map['prompt_tokens'] = Variable<int>(promptTokens);
    }
    if (!nullToAbsent || completionTokens != null) {
      map['completion_tokens'] = Variable<int>(completionTokens);
    }
    if (!nullToAbsent || reasoningTokens != null) {
      map['reasoning_tokens'] = Variable<int>(reasoningTokens);
    }
    if (!nullToAbsent || cost != null) {
      map['cost'] = Variable<double>(cost);
    }
    if (!nullToAbsent || costCurrency != null) {
      map['cost_currency'] = Variable<String>(costCurrency);
    }
    map['cost_source'] = Variable<String>(costSource);
    if (!nullToAbsent || durationMs != null) {
      map['duration_ms'] = Variable<int>(durationMs);
    }
    if (!nullToAbsent || errorKind != null) {
      map['error_kind'] = Variable<String>(errorKind);
    }
    return map;
  }

  AiReportsCompanion toCompanion(bool nullToAbsent) {
    return AiReportsCompanion(
      id: Value(id),
      createdAtUtcMs: Value(createdAtUtcMs),
      offsetMin: Value(offsetMin),
      kind: Value(kind),
      contextSchema: Value(contextSchema),
      contextSha256: Value(contextSha256),
      detailLevel: Value(detailLevel),
      promptVersion: Value(promptVersion),
      providerHost: Value(providerHost),
      model: Value(model),
      status: Value(status),
      payloadJson: payloadJson == null && nullToAbsent
          ? const Value.absent()
          : Value(payloadJson),
      cardsJson: cardsJson == null && nullToAbsent
          ? const Value.absent()
          : Value(cardsJson),
      rawText: rawText == null && nullToAbsent
          ? const Value.absent()
          : Value(rawText),
      droppedCards: Value(droppedCards),
      promptTokens: promptTokens == null && nullToAbsent
          ? const Value.absent()
          : Value(promptTokens),
      completionTokens: completionTokens == null && nullToAbsent
          ? const Value.absent()
          : Value(completionTokens),
      reasoningTokens: reasoningTokens == null && nullToAbsent
          ? const Value.absent()
          : Value(reasoningTokens),
      cost: cost == null && nullToAbsent ? const Value.absent() : Value(cost),
      costCurrency: costCurrency == null && nullToAbsent
          ? const Value.absent()
          : Value(costCurrency),
      costSource: Value(costSource),
      durationMs: durationMs == null && nullToAbsent
          ? const Value.absent()
          : Value(durationMs),
      errorKind: errorKind == null && nullToAbsent
          ? const Value.absent()
          : Value(errorKind),
    );
  }

  factory AiReportRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AiReportRow(
      id: serializer.fromJson<int>(json['id']),
      createdAtUtcMs: serializer.fromJson<int>(json['createdAtUtcMs']),
      offsetMin: serializer.fromJson<int>(json['offsetMin']),
      kind: serializer.fromJson<String>(json['kind']),
      contextSchema: serializer.fromJson<String>(json['contextSchema']),
      contextSha256: serializer.fromJson<String>(json['contextSha256']),
      detailLevel: serializer.fromJson<String>(json['detailLevel']),
      promptVersion: serializer.fromJson<String>(json['promptVersion']),
      providerHost: serializer.fromJson<String>(json['providerHost']),
      model: serializer.fromJson<String>(json['model']),
      status: serializer.fromJson<String>(json['status']),
      payloadJson: serializer.fromJson<String?>(json['payloadJson']),
      cardsJson: serializer.fromJson<String?>(json['cardsJson']),
      rawText: serializer.fromJson<String?>(json['rawText']),
      droppedCards: serializer.fromJson<int>(json['droppedCards']),
      promptTokens: serializer.fromJson<int?>(json['promptTokens']),
      completionTokens: serializer.fromJson<int?>(json['completionTokens']),
      reasoningTokens: serializer.fromJson<int?>(json['reasoningTokens']),
      cost: serializer.fromJson<double?>(json['cost']),
      costCurrency: serializer.fromJson<String?>(json['costCurrency']),
      costSource: serializer.fromJson<String>(json['costSource']),
      durationMs: serializer.fromJson<int?>(json['durationMs']),
      errorKind: serializer.fromJson<String?>(json['errorKind']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'createdAtUtcMs': serializer.toJson<int>(createdAtUtcMs),
      'offsetMin': serializer.toJson<int>(offsetMin),
      'kind': serializer.toJson<String>(kind),
      'contextSchema': serializer.toJson<String>(contextSchema),
      'contextSha256': serializer.toJson<String>(contextSha256),
      'detailLevel': serializer.toJson<String>(detailLevel),
      'promptVersion': serializer.toJson<String>(promptVersion),
      'providerHost': serializer.toJson<String>(providerHost),
      'model': serializer.toJson<String>(model),
      'status': serializer.toJson<String>(status),
      'payloadJson': serializer.toJson<String?>(payloadJson),
      'cardsJson': serializer.toJson<String?>(cardsJson),
      'rawText': serializer.toJson<String?>(rawText),
      'droppedCards': serializer.toJson<int>(droppedCards),
      'promptTokens': serializer.toJson<int?>(promptTokens),
      'completionTokens': serializer.toJson<int?>(completionTokens),
      'reasoningTokens': serializer.toJson<int?>(reasoningTokens),
      'cost': serializer.toJson<double?>(cost),
      'costCurrency': serializer.toJson<String?>(costCurrency),
      'costSource': serializer.toJson<String>(costSource),
      'durationMs': serializer.toJson<int?>(durationMs),
      'errorKind': serializer.toJson<String?>(errorKind),
    };
  }

  AiReportRow copyWith({
    int? id,
    int? createdAtUtcMs,
    int? offsetMin,
    String? kind,
    String? contextSchema,
    String? contextSha256,
    String? detailLevel,
    String? promptVersion,
    String? providerHost,
    String? model,
    String? status,
    Value<String?> payloadJson = const Value.absent(),
    Value<String?> cardsJson = const Value.absent(),
    Value<String?> rawText = const Value.absent(),
    int? droppedCards,
    Value<int?> promptTokens = const Value.absent(),
    Value<int?> completionTokens = const Value.absent(),
    Value<int?> reasoningTokens = const Value.absent(),
    Value<double?> cost = const Value.absent(),
    Value<String?> costCurrency = const Value.absent(),
    String? costSource,
    Value<int?> durationMs = const Value.absent(),
    Value<String?> errorKind = const Value.absent(),
  }) => AiReportRow(
    id: id ?? this.id,
    createdAtUtcMs: createdAtUtcMs ?? this.createdAtUtcMs,
    offsetMin: offsetMin ?? this.offsetMin,
    kind: kind ?? this.kind,
    contextSchema: contextSchema ?? this.contextSchema,
    contextSha256: contextSha256 ?? this.contextSha256,
    detailLevel: detailLevel ?? this.detailLevel,
    promptVersion: promptVersion ?? this.promptVersion,
    providerHost: providerHost ?? this.providerHost,
    model: model ?? this.model,
    status: status ?? this.status,
    payloadJson: payloadJson.present ? payloadJson.value : this.payloadJson,
    cardsJson: cardsJson.present ? cardsJson.value : this.cardsJson,
    rawText: rawText.present ? rawText.value : this.rawText,
    droppedCards: droppedCards ?? this.droppedCards,
    promptTokens: promptTokens.present ? promptTokens.value : this.promptTokens,
    completionTokens: completionTokens.present
        ? completionTokens.value
        : this.completionTokens,
    reasoningTokens: reasoningTokens.present
        ? reasoningTokens.value
        : this.reasoningTokens,
    cost: cost.present ? cost.value : this.cost,
    costCurrency: costCurrency.present ? costCurrency.value : this.costCurrency,
    costSource: costSource ?? this.costSource,
    durationMs: durationMs.present ? durationMs.value : this.durationMs,
    errorKind: errorKind.present ? errorKind.value : this.errorKind,
  );
  AiReportRow copyWithCompanion(AiReportsCompanion data) {
    return AiReportRow(
      id: data.id.present ? data.id.value : this.id,
      createdAtUtcMs: data.createdAtUtcMs.present
          ? data.createdAtUtcMs.value
          : this.createdAtUtcMs,
      offsetMin: data.offsetMin.present ? data.offsetMin.value : this.offsetMin,
      kind: data.kind.present ? data.kind.value : this.kind,
      contextSchema: data.contextSchema.present
          ? data.contextSchema.value
          : this.contextSchema,
      contextSha256: data.contextSha256.present
          ? data.contextSha256.value
          : this.contextSha256,
      detailLevel: data.detailLevel.present
          ? data.detailLevel.value
          : this.detailLevel,
      promptVersion: data.promptVersion.present
          ? data.promptVersion.value
          : this.promptVersion,
      providerHost: data.providerHost.present
          ? data.providerHost.value
          : this.providerHost,
      model: data.model.present ? data.model.value : this.model,
      status: data.status.present ? data.status.value : this.status,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      cardsJson: data.cardsJson.present ? data.cardsJson.value : this.cardsJson,
      rawText: data.rawText.present ? data.rawText.value : this.rawText,
      droppedCards: data.droppedCards.present
          ? data.droppedCards.value
          : this.droppedCards,
      promptTokens: data.promptTokens.present
          ? data.promptTokens.value
          : this.promptTokens,
      completionTokens: data.completionTokens.present
          ? data.completionTokens.value
          : this.completionTokens,
      reasoningTokens: data.reasoningTokens.present
          ? data.reasoningTokens.value
          : this.reasoningTokens,
      cost: data.cost.present ? data.cost.value : this.cost,
      costCurrency: data.costCurrency.present
          ? data.costCurrency.value
          : this.costCurrency,
      costSource: data.costSource.present
          ? data.costSource.value
          : this.costSource,
      durationMs: data.durationMs.present
          ? data.durationMs.value
          : this.durationMs,
      errorKind: data.errorKind.present ? data.errorKind.value : this.errorKind,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AiReportRow(')
          ..write('id: $id, ')
          ..write('createdAtUtcMs: $createdAtUtcMs, ')
          ..write('offsetMin: $offsetMin, ')
          ..write('kind: $kind, ')
          ..write('contextSchema: $contextSchema, ')
          ..write('contextSha256: $contextSha256, ')
          ..write('detailLevel: $detailLevel, ')
          ..write('promptVersion: $promptVersion, ')
          ..write('providerHost: $providerHost, ')
          ..write('model: $model, ')
          ..write('status: $status, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('cardsJson: $cardsJson, ')
          ..write('rawText: $rawText, ')
          ..write('droppedCards: $droppedCards, ')
          ..write('promptTokens: $promptTokens, ')
          ..write('completionTokens: $completionTokens, ')
          ..write('reasoningTokens: $reasoningTokens, ')
          ..write('cost: $cost, ')
          ..write('costCurrency: $costCurrency, ')
          ..write('costSource: $costSource, ')
          ..write('durationMs: $durationMs, ')
          ..write('errorKind: $errorKind')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    createdAtUtcMs,
    offsetMin,
    kind,
    contextSchema,
    contextSha256,
    detailLevel,
    promptVersion,
    providerHost,
    model,
    status,
    payloadJson,
    cardsJson,
    rawText,
    droppedCards,
    promptTokens,
    completionTokens,
    reasoningTokens,
    cost,
    costCurrency,
    costSource,
    durationMs,
    errorKind,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AiReportRow &&
          other.id == this.id &&
          other.createdAtUtcMs == this.createdAtUtcMs &&
          other.offsetMin == this.offsetMin &&
          other.kind == this.kind &&
          other.contextSchema == this.contextSchema &&
          other.contextSha256 == this.contextSha256 &&
          other.detailLevel == this.detailLevel &&
          other.promptVersion == this.promptVersion &&
          other.providerHost == this.providerHost &&
          other.model == this.model &&
          other.status == this.status &&
          other.payloadJson == this.payloadJson &&
          other.cardsJson == this.cardsJson &&
          other.rawText == this.rawText &&
          other.droppedCards == this.droppedCards &&
          other.promptTokens == this.promptTokens &&
          other.completionTokens == this.completionTokens &&
          other.reasoningTokens == this.reasoningTokens &&
          other.cost == this.cost &&
          other.costCurrency == this.costCurrency &&
          other.costSource == this.costSource &&
          other.durationMs == this.durationMs &&
          other.errorKind == this.errorKind);
}

class AiReportsCompanion extends UpdateCompanion<AiReportRow> {
  final Value<int> id;
  final Value<int> createdAtUtcMs;
  final Value<int> offsetMin;
  final Value<String> kind;
  final Value<String> contextSchema;
  final Value<String> contextSha256;
  final Value<String> detailLevel;
  final Value<String> promptVersion;
  final Value<String> providerHost;
  final Value<String> model;
  final Value<String> status;
  final Value<String?> payloadJson;
  final Value<String?> cardsJson;
  final Value<String?> rawText;
  final Value<int> droppedCards;
  final Value<int?> promptTokens;
  final Value<int?> completionTokens;
  final Value<int?> reasoningTokens;
  final Value<double?> cost;
  final Value<String?> costCurrency;
  final Value<String> costSource;
  final Value<int?> durationMs;
  final Value<String?> errorKind;
  const AiReportsCompanion({
    this.id = const Value.absent(),
    this.createdAtUtcMs = const Value.absent(),
    this.offsetMin = const Value.absent(),
    this.kind = const Value.absent(),
    this.contextSchema = const Value.absent(),
    this.contextSha256 = const Value.absent(),
    this.detailLevel = const Value.absent(),
    this.promptVersion = const Value.absent(),
    this.providerHost = const Value.absent(),
    this.model = const Value.absent(),
    this.status = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.cardsJson = const Value.absent(),
    this.rawText = const Value.absent(),
    this.droppedCards = const Value.absent(),
    this.promptTokens = const Value.absent(),
    this.completionTokens = const Value.absent(),
    this.reasoningTokens = const Value.absent(),
    this.cost = const Value.absent(),
    this.costCurrency = const Value.absent(),
    this.costSource = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.errorKind = const Value.absent(),
  });
  AiReportsCompanion.insert({
    this.id = const Value.absent(),
    required int createdAtUtcMs,
    required int offsetMin,
    required String kind,
    required String contextSchema,
    required String contextSha256,
    required String detailLevel,
    required String promptVersion,
    required String providerHost,
    required String model,
    required String status,
    this.payloadJson = const Value.absent(),
    this.cardsJson = const Value.absent(),
    this.rawText = const Value.absent(),
    this.droppedCards = const Value.absent(),
    this.promptTokens = const Value.absent(),
    this.completionTokens = const Value.absent(),
    this.reasoningTokens = const Value.absent(),
    this.cost = const Value.absent(),
    this.costCurrency = const Value.absent(),
    required String costSource,
    this.durationMs = const Value.absent(),
    this.errorKind = const Value.absent(),
  }) : createdAtUtcMs = Value(createdAtUtcMs),
       offsetMin = Value(offsetMin),
       kind = Value(kind),
       contextSchema = Value(contextSchema),
       contextSha256 = Value(contextSha256),
       detailLevel = Value(detailLevel),
       promptVersion = Value(promptVersion),
       providerHost = Value(providerHost),
       model = Value(model),
       status = Value(status),
       costSource = Value(costSource);
  static Insertable<AiReportRow> custom({
    Expression<int>? id,
    Expression<int>? createdAtUtcMs,
    Expression<int>? offsetMin,
    Expression<String>? kind,
    Expression<String>? contextSchema,
    Expression<String>? contextSha256,
    Expression<String>? detailLevel,
    Expression<String>? promptVersion,
    Expression<String>? providerHost,
    Expression<String>? model,
    Expression<String>? status,
    Expression<String>? payloadJson,
    Expression<String>? cardsJson,
    Expression<String>? rawText,
    Expression<int>? droppedCards,
    Expression<int>? promptTokens,
    Expression<int>? completionTokens,
    Expression<int>? reasoningTokens,
    Expression<double>? cost,
    Expression<String>? costCurrency,
    Expression<String>? costSource,
    Expression<int>? durationMs,
    Expression<String>? errorKind,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAtUtcMs != null) 'created_at_utc_ms': createdAtUtcMs,
      if (offsetMin != null) 'offset_min': offsetMin,
      if (kind != null) 'kind': kind,
      if (contextSchema != null) 'context_schema': contextSchema,
      if (contextSha256 != null) 'context_sha256': contextSha256,
      if (detailLevel != null) 'detail_level': detailLevel,
      if (promptVersion != null) 'prompt_version': promptVersion,
      if (providerHost != null) 'provider_host': providerHost,
      if (model != null) 'model': model,
      if (status != null) 'status': status,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (cardsJson != null) 'cards_json': cardsJson,
      if (rawText != null) 'raw_text': rawText,
      if (droppedCards != null) 'dropped_cards': droppedCards,
      if (promptTokens != null) 'prompt_tokens': promptTokens,
      if (completionTokens != null) 'completion_tokens': completionTokens,
      if (reasoningTokens != null) 'reasoning_tokens': reasoningTokens,
      if (cost != null) 'cost': cost,
      if (costCurrency != null) 'cost_currency': costCurrency,
      if (costSource != null) 'cost_source': costSource,
      if (durationMs != null) 'duration_ms': durationMs,
      if (errorKind != null) 'error_kind': errorKind,
    });
  }

  AiReportsCompanion copyWith({
    Value<int>? id,
    Value<int>? createdAtUtcMs,
    Value<int>? offsetMin,
    Value<String>? kind,
    Value<String>? contextSchema,
    Value<String>? contextSha256,
    Value<String>? detailLevel,
    Value<String>? promptVersion,
    Value<String>? providerHost,
    Value<String>? model,
    Value<String>? status,
    Value<String?>? payloadJson,
    Value<String?>? cardsJson,
    Value<String?>? rawText,
    Value<int>? droppedCards,
    Value<int?>? promptTokens,
    Value<int?>? completionTokens,
    Value<int?>? reasoningTokens,
    Value<double?>? cost,
    Value<String?>? costCurrency,
    Value<String>? costSource,
    Value<int?>? durationMs,
    Value<String?>? errorKind,
  }) {
    return AiReportsCompanion(
      id: id ?? this.id,
      createdAtUtcMs: createdAtUtcMs ?? this.createdAtUtcMs,
      offsetMin: offsetMin ?? this.offsetMin,
      kind: kind ?? this.kind,
      contextSchema: contextSchema ?? this.contextSchema,
      contextSha256: contextSha256 ?? this.contextSha256,
      detailLevel: detailLevel ?? this.detailLevel,
      promptVersion: promptVersion ?? this.promptVersion,
      providerHost: providerHost ?? this.providerHost,
      model: model ?? this.model,
      status: status ?? this.status,
      payloadJson: payloadJson ?? this.payloadJson,
      cardsJson: cardsJson ?? this.cardsJson,
      rawText: rawText ?? this.rawText,
      droppedCards: droppedCards ?? this.droppedCards,
      promptTokens: promptTokens ?? this.promptTokens,
      completionTokens: completionTokens ?? this.completionTokens,
      reasoningTokens: reasoningTokens ?? this.reasoningTokens,
      cost: cost ?? this.cost,
      costCurrency: costCurrency ?? this.costCurrency,
      costSource: costSource ?? this.costSource,
      durationMs: durationMs ?? this.durationMs,
      errorKind: errorKind ?? this.errorKind,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (createdAtUtcMs.present) {
      map['created_at_utc_ms'] = Variable<int>(createdAtUtcMs.value);
    }
    if (offsetMin.present) {
      map['offset_min'] = Variable<int>(offsetMin.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (contextSchema.present) {
      map['context_schema'] = Variable<String>(contextSchema.value);
    }
    if (contextSha256.present) {
      map['context_sha256'] = Variable<String>(contextSha256.value);
    }
    if (detailLevel.present) {
      map['detail_level'] = Variable<String>(detailLevel.value);
    }
    if (promptVersion.present) {
      map['prompt_version'] = Variable<String>(promptVersion.value);
    }
    if (providerHost.present) {
      map['provider_host'] = Variable<String>(providerHost.value);
    }
    if (model.present) {
      map['model'] = Variable<String>(model.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (cardsJson.present) {
      map['cards_json'] = Variable<String>(cardsJson.value);
    }
    if (rawText.present) {
      map['raw_text'] = Variable<String>(rawText.value);
    }
    if (droppedCards.present) {
      map['dropped_cards'] = Variable<int>(droppedCards.value);
    }
    if (promptTokens.present) {
      map['prompt_tokens'] = Variable<int>(promptTokens.value);
    }
    if (completionTokens.present) {
      map['completion_tokens'] = Variable<int>(completionTokens.value);
    }
    if (reasoningTokens.present) {
      map['reasoning_tokens'] = Variable<int>(reasoningTokens.value);
    }
    if (cost.present) {
      map['cost'] = Variable<double>(cost.value);
    }
    if (costCurrency.present) {
      map['cost_currency'] = Variable<String>(costCurrency.value);
    }
    if (costSource.present) {
      map['cost_source'] = Variable<String>(costSource.value);
    }
    if (durationMs.present) {
      map['duration_ms'] = Variable<int>(durationMs.value);
    }
    if (errorKind.present) {
      map['error_kind'] = Variable<String>(errorKind.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AiReportsCompanion(')
          ..write('id: $id, ')
          ..write('createdAtUtcMs: $createdAtUtcMs, ')
          ..write('offsetMin: $offsetMin, ')
          ..write('kind: $kind, ')
          ..write('contextSchema: $contextSchema, ')
          ..write('contextSha256: $contextSha256, ')
          ..write('detailLevel: $detailLevel, ')
          ..write('promptVersion: $promptVersion, ')
          ..write('providerHost: $providerHost, ')
          ..write('model: $model, ')
          ..write('status: $status, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('cardsJson: $cardsJson, ')
          ..write('rawText: $rawText, ')
          ..write('droppedCards: $droppedCards, ')
          ..write('promptTokens: $promptTokens, ')
          ..write('completionTokens: $completionTokens, ')
          ..write('reasoningTokens: $reasoningTokens, ')
          ..write('cost: $cost, ')
          ..write('costCurrency: $costCurrency, ')
          ..write('costSource: $costSource, ')
          ..write('durationMs: $durationMs, ')
          ..write('errorKind: $errorKind')
          ..write(')'))
        .toString();
  }
}

class $MealAnalysesTable extends MealAnalyses
    with TableInfo<$MealAnalysesTable, MealAnalysisRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MealAnalysesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _mealIdMeta = const VerificationMeta('mealId');
  @override
  late final GeneratedColumn<int> mealId = GeneratedColumn<int>(
    'meal_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES meals (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _photoNameMeta = const VerificationMeta(
    'photoName',
  );
  @override
  late final GeneratedColumn<String> photoName = GeneratedColumn<String>(
    'photo_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _providerHostMeta = const VerificationMeta(
    'providerHost',
  );
  @override
  late final GeneratedColumn<String> providerHost = GeneratedColumn<String>(
    'provider_host',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modelMeta = const VerificationMeta('model');
  @override
  late final GeneratedColumn<String> model = GeneratedColumn<String>(
    'model',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _promptVersionMeta = const VerificationMeta(
    'promptVersion',
  );
  @override
  late final GeneratedColumn<int> promptVersion = GeneratedColumn<int>(
    'prompt_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outputSchemaMeta = const VerificationMeta(
    'outputSchema',
  );
  @override
  late final GeneratedColumn<int> outputSchema = GeneratedColumn<int>(
    'output_schema',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sentSha256Meta = const VerificationMeta(
    'sentSha256',
  );
  @override
  late final GeneratedColumn<String> sentSha256 = GeneratedColumn<String>(
    'sent_sha256',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sentWidthMeta = const VerificationMeta(
    'sentWidth',
  );
  @override
  late final GeneratedColumn<int> sentWidth = GeneratedColumn<int>(
    'sent_width',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sentHeightMeta = const VerificationMeta(
    'sentHeight',
  );
  @override
  late final GeneratedColumn<int> sentHeight = GeneratedColumn<int>(
    'sent_height',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sentBytesMeta = const VerificationMeta(
    'sentBytes',
  );
  @override
  late final GeneratedColumn<int> sentBytes = GeneratedColumn<int>(
    'sent_bytes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _resultJsonMeta = const VerificationMeta(
    'resultJson',
  );
  @override
  late final GeneratedColumn<String> resultJson = GeneratedColumn<String>(
    'result_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rawTextMeta = const VerificationMeta(
    'rawText',
  );
  @override
  late final GeneratedColumn<String> rawText = GeneratedColumn<String>(
    'raw_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _confidenceMeta = const VerificationMeta(
    'confidence',
  );
  @override
  late final GeneratedColumn<String> confidence = GeneratedColumn<String>(
    'confidence',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _promptTokensMeta = const VerificationMeta(
    'promptTokens',
  );
  @override
  late final GeneratedColumn<int> promptTokens = GeneratedColumn<int>(
    'prompt_tokens',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _completionTokensMeta = const VerificationMeta(
    'completionTokens',
  );
  @override
  late final GeneratedColumn<int> completionTokens = GeneratedColumn<int>(
    'completion_tokens',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reasoningTokensMeta = const VerificationMeta(
    'reasoningTokens',
  );
  @override
  late final GeneratedColumn<int> reasoningTokens = GeneratedColumn<int>(
    'reasoning_tokens',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _costMeta = const VerificationMeta('cost');
  @override
  late final GeneratedColumn<double> cost = GeneratedColumn<double>(
    'cost',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _costCurrencyMeta = const VerificationMeta(
    'costCurrency',
  );
  @override
  late final GeneratedColumn<String> costCurrency = GeneratedColumn<String>(
    'cost_currency',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _costSourceMeta = const VerificationMeta(
    'costSource',
  );
  @override
  late final GeneratedColumn<String> costSource = GeneratedColumn<String>(
    'cost_source',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _attemptsMeta = const VerificationMeta(
    'attempts',
  );
  @override
  late final GeneratedColumn<int> attempts = GeneratedColumn<int>(
    'attempts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _errorKindMeta = const VerificationMeta(
    'errorKind',
  );
  @override
  late final GeneratedColumn<String> errorKind = GeneratedColumn<String>(
    'error_kind',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hiddenOilMeta = const VerificationMeta(
    'hiddenOil',
  );
  @override
  late final GeneratedColumn<bool> hiddenOil = GeneratedColumn<bool>(
    'hidden_oil',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("hidden_oil" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hiddenSauceMeta = const VerificationMeta(
    'hiddenSauce',
  );
  @override
  late final GeneratedColumn<bool> hiddenSauce = GeneratedColumn<bool>(
    'hidden_sauce',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("hidden_sauce" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hiddenSugarMeta = const VerificationMeta(
    'hiddenSugar',
  );
  @override
  late final GeneratedColumn<bool> hiddenSugar = GeneratedColumn<bool>(
    'hidden_sugar',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("hidden_sugar" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _queuedAtUtcMsMeta = const VerificationMeta(
    'queuedAtUtcMs',
  );
  @override
  late final GeneratedColumn<int> queuedAtUtcMs = GeneratedColumn<int>(
    'queued_at_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtUtcMsMeta = const VerificationMeta(
    'updatedAtUtcMs',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtcMs = GeneratedColumn<int>(
    'updated_at_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    mealId,
    photoName,
    status,
    providerHost,
    model,
    promptVersion,
    outputSchema,
    sentSha256,
    sentWidth,
    sentHeight,
    sentBytes,
    resultJson,
    rawText,
    confidence,
    promptTokens,
    completionTokens,
    reasoningTokens,
    cost,
    costCurrency,
    costSource,
    attempts,
    errorKind,
    hiddenOil,
    hiddenSauce,
    hiddenSugar,
    queuedAtUtcMs,
    updatedAtUtcMs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meal_analyses';
  @override
  VerificationContext validateIntegrity(
    Insertable<MealAnalysisRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('meal_id')) {
      context.handle(
        _mealIdMeta,
        mealId.isAcceptableOrUnknown(data['meal_id']!, _mealIdMeta),
      );
    } else if (isInserting) {
      context.missing(_mealIdMeta);
    }
    if (data.containsKey('photo_name')) {
      context.handle(
        _photoNameMeta,
        photoName.isAcceptableOrUnknown(data['photo_name']!, _photoNameMeta),
      );
    } else if (isInserting) {
      context.missing(_photoNameMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('provider_host')) {
      context.handle(
        _providerHostMeta,
        providerHost.isAcceptableOrUnknown(
          data['provider_host']!,
          _providerHostMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_providerHostMeta);
    }
    if (data.containsKey('model')) {
      context.handle(
        _modelMeta,
        model.isAcceptableOrUnknown(data['model']!, _modelMeta),
      );
    } else if (isInserting) {
      context.missing(_modelMeta);
    }
    if (data.containsKey('prompt_version')) {
      context.handle(
        _promptVersionMeta,
        promptVersion.isAcceptableOrUnknown(
          data['prompt_version']!,
          _promptVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_promptVersionMeta);
    }
    if (data.containsKey('output_schema')) {
      context.handle(
        _outputSchemaMeta,
        outputSchema.isAcceptableOrUnknown(
          data['output_schema']!,
          _outputSchemaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_outputSchemaMeta);
    }
    if (data.containsKey('sent_sha256')) {
      context.handle(
        _sentSha256Meta,
        sentSha256.isAcceptableOrUnknown(data['sent_sha256']!, _sentSha256Meta),
      );
    }
    if (data.containsKey('sent_width')) {
      context.handle(
        _sentWidthMeta,
        sentWidth.isAcceptableOrUnknown(data['sent_width']!, _sentWidthMeta),
      );
    }
    if (data.containsKey('sent_height')) {
      context.handle(
        _sentHeightMeta,
        sentHeight.isAcceptableOrUnknown(data['sent_height']!, _sentHeightMeta),
      );
    }
    if (data.containsKey('sent_bytes')) {
      context.handle(
        _sentBytesMeta,
        sentBytes.isAcceptableOrUnknown(data['sent_bytes']!, _sentBytesMeta),
      );
    }
    if (data.containsKey('result_json')) {
      context.handle(
        _resultJsonMeta,
        resultJson.isAcceptableOrUnknown(data['result_json']!, _resultJsonMeta),
      );
    }
    if (data.containsKey('raw_text')) {
      context.handle(
        _rawTextMeta,
        rawText.isAcceptableOrUnknown(data['raw_text']!, _rawTextMeta),
      );
    }
    if (data.containsKey('confidence')) {
      context.handle(
        _confidenceMeta,
        confidence.isAcceptableOrUnknown(data['confidence']!, _confidenceMeta),
      );
    }
    if (data.containsKey('prompt_tokens')) {
      context.handle(
        _promptTokensMeta,
        promptTokens.isAcceptableOrUnknown(
          data['prompt_tokens']!,
          _promptTokensMeta,
        ),
      );
    }
    if (data.containsKey('completion_tokens')) {
      context.handle(
        _completionTokensMeta,
        completionTokens.isAcceptableOrUnknown(
          data['completion_tokens']!,
          _completionTokensMeta,
        ),
      );
    }
    if (data.containsKey('reasoning_tokens')) {
      context.handle(
        _reasoningTokensMeta,
        reasoningTokens.isAcceptableOrUnknown(
          data['reasoning_tokens']!,
          _reasoningTokensMeta,
        ),
      );
    }
    if (data.containsKey('cost')) {
      context.handle(
        _costMeta,
        cost.isAcceptableOrUnknown(data['cost']!, _costMeta),
      );
    }
    if (data.containsKey('cost_currency')) {
      context.handle(
        _costCurrencyMeta,
        costCurrency.isAcceptableOrUnknown(
          data['cost_currency']!,
          _costCurrencyMeta,
        ),
      );
    }
    if (data.containsKey('cost_source')) {
      context.handle(
        _costSourceMeta,
        costSource.isAcceptableOrUnknown(data['cost_source']!, _costSourceMeta),
      );
    }
    if (data.containsKey('attempts')) {
      context.handle(
        _attemptsMeta,
        attempts.isAcceptableOrUnknown(data['attempts']!, _attemptsMeta),
      );
    }
    if (data.containsKey('error_kind')) {
      context.handle(
        _errorKindMeta,
        errorKind.isAcceptableOrUnknown(data['error_kind']!, _errorKindMeta),
      );
    }
    if (data.containsKey('hidden_oil')) {
      context.handle(
        _hiddenOilMeta,
        hiddenOil.isAcceptableOrUnknown(data['hidden_oil']!, _hiddenOilMeta),
      );
    }
    if (data.containsKey('hidden_sauce')) {
      context.handle(
        _hiddenSauceMeta,
        hiddenSauce.isAcceptableOrUnknown(
          data['hidden_sauce']!,
          _hiddenSauceMeta,
        ),
      );
    }
    if (data.containsKey('hidden_sugar')) {
      context.handle(
        _hiddenSugarMeta,
        hiddenSugar.isAcceptableOrUnknown(
          data['hidden_sugar']!,
          _hiddenSugarMeta,
        ),
      );
    }
    if (data.containsKey('queued_at_utc_ms')) {
      context.handle(
        _queuedAtUtcMsMeta,
        queuedAtUtcMs.isAcceptableOrUnknown(
          data['queued_at_utc_ms']!,
          _queuedAtUtcMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_queuedAtUtcMsMeta);
    }
    if (data.containsKey('updated_at_utc_ms')) {
      context.handle(
        _updatedAtUtcMsMeta,
        updatedAtUtcMs.isAcceptableOrUnknown(
          data['updated_at_utc_ms']!,
          _updatedAtUtcMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MealAnalysisRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MealAnalysisRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      mealId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}meal_id'],
      )!,
      photoName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_name'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      providerHost: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}provider_host'],
      )!,
      model: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model'],
      )!,
      promptVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}prompt_version'],
      )!,
      outputSchema: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}output_schema'],
      )!,
      sentSha256: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sent_sha256'],
      ),
      sentWidth: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sent_width'],
      ),
      sentHeight: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sent_height'],
      ),
      sentBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sent_bytes'],
      ),
      resultJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}result_json'],
      ),
      rawText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}raw_text'],
      ),
      confidence: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}confidence'],
      ),
      promptTokens: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}prompt_tokens'],
      ),
      completionTokens: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}completion_tokens'],
      ),
      reasoningTokens: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reasoning_tokens'],
      ),
      cost: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}cost'],
      ),
      costCurrency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cost_currency'],
      ),
      costSource: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cost_source'],
      ),
      attempts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attempts'],
      )!,
      errorKind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}error_kind'],
      ),
      hiddenOil: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}hidden_oil'],
      )!,
      hiddenSauce: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}hidden_sauce'],
      )!,
      hiddenSugar: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}hidden_sugar'],
      )!,
      queuedAtUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}queued_at_utc_ms'],
      )!,
      updatedAtUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc_ms'],
      )!,
    );
  }

  @override
  $MealAnalysesTable createAlias(String alias) {
    return $MealAnalysesTable(attachedDatabase, alias);
  }
}

class MealAnalysisRow extends DataClass implements Insertable<MealAnalysisRow> {
  final int id;
  final int mealId;
  final String photoName;
  final String status;
  final String providerHost;
  final String model;
  final int promptVersion;
  final int outputSchema;
  final String? sentSha256;
  final int? sentWidth;
  final int? sentHeight;
  final int? sentBytes;
  final String? resultJson;
  final String? rawText;
  final String? confidence;
  final int? promptTokens;
  final int? completionTokens;
  final int? reasoningTokens;
  final double? cost;
  final String? costCurrency;
  final String? costSource;
  final int attempts;
  final String? errorKind;
  final bool hiddenOil;
  final bool hiddenSauce;
  final bool hiddenSugar;
  final int queuedAtUtcMs;
  final int updatedAtUtcMs;
  const MealAnalysisRow({
    required this.id,
    required this.mealId,
    required this.photoName,
    required this.status,
    required this.providerHost,
    required this.model,
    required this.promptVersion,
    required this.outputSchema,
    this.sentSha256,
    this.sentWidth,
    this.sentHeight,
    this.sentBytes,
    this.resultJson,
    this.rawText,
    this.confidence,
    this.promptTokens,
    this.completionTokens,
    this.reasoningTokens,
    this.cost,
    this.costCurrency,
    this.costSource,
    required this.attempts,
    this.errorKind,
    required this.hiddenOil,
    required this.hiddenSauce,
    required this.hiddenSugar,
    required this.queuedAtUtcMs,
    required this.updatedAtUtcMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['meal_id'] = Variable<int>(mealId);
    map['photo_name'] = Variable<String>(photoName);
    map['status'] = Variable<String>(status);
    map['provider_host'] = Variable<String>(providerHost);
    map['model'] = Variable<String>(model);
    map['prompt_version'] = Variable<int>(promptVersion);
    map['output_schema'] = Variable<int>(outputSchema);
    if (!nullToAbsent || sentSha256 != null) {
      map['sent_sha256'] = Variable<String>(sentSha256);
    }
    if (!nullToAbsent || sentWidth != null) {
      map['sent_width'] = Variable<int>(sentWidth);
    }
    if (!nullToAbsent || sentHeight != null) {
      map['sent_height'] = Variable<int>(sentHeight);
    }
    if (!nullToAbsent || sentBytes != null) {
      map['sent_bytes'] = Variable<int>(sentBytes);
    }
    if (!nullToAbsent || resultJson != null) {
      map['result_json'] = Variable<String>(resultJson);
    }
    if (!nullToAbsent || rawText != null) {
      map['raw_text'] = Variable<String>(rawText);
    }
    if (!nullToAbsent || confidence != null) {
      map['confidence'] = Variable<String>(confidence);
    }
    if (!nullToAbsent || promptTokens != null) {
      map['prompt_tokens'] = Variable<int>(promptTokens);
    }
    if (!nullToAbsent || completionTokens != null) {
      map['completion_tokens'] = Variable<int>(completionTokens);
    }
    if (!nullToAbsent || reasoningTokens != null) {
      map['reasoning_tokens'] = Variable<int>(reasoningTokens);
    }
    if (!nullToAbsent || cost != null) {
      map['cost'] = Variable<double>(cost);
    }
    if (!nullToAbsent || costCurrency != null) {
      map['cost_currency'] = Variable<String>(costCurrency);
    }
    if (!nullToAbsent || costSource != null) {
      map['cost_source'] = Variable<String>(costSource);
    }
    map['attempts'] = Variable<int>(attempts);
    if (!nullToAbsent || errorKind != null) {
      map['error_kind'] = Variable<String>(errorKind);
    }
    map['hidden_oil'] = Variable<bool>(hiddenOil);
    map['hidden_sauce'] = Variable<bool>(hiddenSauce);
    map['hidden_sugar'] = Variable<bool>(hiddenSugar);
    map['queued_at_utc_ms'] = Variable<int>(queuedAtUtcMs);
    map['updated_at_utc_ms'] = Variable<int>(updatedAtUtcMs);
    return map;
  }

  MealAnalysesCompanion toCompanion(bool nullToAbsent) {
    return MealAnalysesCompanion(
      id: Value(id),
      mealId: Value(mealId),
      photoName: Value(photoName),
      status: Value(status),
      providerHost: Value(providerHost),
      model: Value(model),
      promptVersion: Value(promptVersion),
      outputSchema: Value(outputSchema),
      sentSha256: sentSha256 == null && nullToAbsent
          ? const Value.absent()
          : Value(sentSha256),
      sentWidth: sentWidth == null && nullToAbsent
          ? const Value.absent()
          : Value(sentWidth),
      sentHeight: sentHeight == null && nullToAbsent
          ? const Value.absent()
          : Value(sentHeight),
      sentBytes: sentBytes == null && nullToAbsent
          ? const Value.absent()
          : Value(sentBytes),
      resultJson: resultJson == null && nullToAbsent
          ? const Value.absent()
          : Value(resultJson),
      rawText: rawText == null && nullToAbsent
          ? const Value.absent()
          : Value(rawText),
      confidence: confidence == null && nullToAbsent
          ? const Value.absent()
          : Value(confidence),
      promptTokens: promptTokens == null && nullToAbsent
          ? const Value.absent()
          : Value(promptTokens),
      completionTokens: completionTokens == null && nullToAbsent
          ? const Value.absent()
          : Value(completionTokens),
      reasoningTokens: reasoningTokens == null && nullToAbsent
          ? const Value.absent()
          : Value(reasoningTokens),
      cost: cost == null && nullToAbsent ? const Value.absent() : Value(cost),
      costCurrency: costCurrency == null && nullToAbsent
          ? const Value.absent()
          : Value(costCurrency),
      costSource: costSource == null && nullToAbsent
          ? const Value.absent()
          : Value(costSource),
      attempts: Value(attempts),
      errorKind: errorKind == null && nullToAbsent
          ? const Value.absent()
          : Value(errorKind),
      hiddenOil: Value(hiddenOil),
      hiddenSauce: Value(hiddenSauce),
      hiddenSugar: Value(hiddenSugar),
      queuedAtUtcMs: Value(queuedAtUtcMs),
      updatedAtUtcMs: Value(updatedAtUtcMs),
    );
  }

  factory MealAnalysisRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MealAnalysisRow(
      id: serializer.fromJson<int>(json['id']),
      mealId: serializer.fromJson<int>(json['mealId']),
      photoName: serializer.fromJson<String>(json['photoName']),
      status: serializer.fromJson<String>(json['status']),
      providerHost: serializer.fromJson<String>(json['providerHost']),
      model: serializer.fromJson<String>(json['model']),
      promptVersion: serializer.fromJson<int>(json['promptVersion']),
      outputSchema: serializer.fromJson<int>(json['outputSchema']),
      sentSha256: serializer.fromJson<String?>(json['sentSha256']),
      sentWidth: serializer.fromJson<int?>(json['sentWidth']),
      sentHeight: serializer.fromJson<int?>(json['sentHeight']),
      sentBytes: serializer.fromJson<int?>(json['sentBytes']),
      resultJson: serializer.fromJson<String?>(json['resultJson']),
      rawText: serializer.fromJson<String?>(json['rawText']),
      confidence: serializer.fromJson<String?>(json['confidence']),
      promptTokens: serializer.fromJson<int?>(json['promptTokens']),
      completionTokens: serializer.fromJson<int?>(json['completionTokens']),
      reasoningTokens: serializer.fromJson<int?>(json['reasoningTokens']),
      cost: serializer.fromJson<double?>(json['cost']),
      costCurrency: serializer.fromJson<String?>(json['costCurrency']),
      costSource: serializer.fromJson<String?>(json['costSource']),
      attempts: serializer.fromJson<int>(json['attempts']),
      errorKind: serializer.fromJson<String?>(json['errorKind']),
      hiddenOil: serializer.fromJson<bool>(json['hiddenOil']),
      hiddenSauce: serializer.fromJson<bool>(json['hiddenSauce']),
      hiddenSugar: serializer.fromJson<bool>(json['hiddenSugar']),
      queuedAtUtcMs: serializer.fromJson<int>(json['queuedAtUtcMs']),
      updatedAtUtcMs: serializer.fromJson<int>(json['updatedAtUtcMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'mealId': serializer.toJson<int>(mealId),
      'photoName': serializer.toJson<String>(photoName),
      'status': serializer.toJson<String>(status),
      'providerHost': serializer.toJson<String>(providerHost),
      'model': serializer.toJson<String>(model),
      'promptVersion': serializer.toJson<int>(promptVersion),
      'outputSchema': serializer.toJson<int>(outputSchema),
      'sentSha256': serializer.toJson<String?>(sentSha256),
      'sentWidth': serializer.toJson<int?>(sentWidth),
      'sentHeight': serializer.toJson<int?>(sentHeight),
      'sentBytes': serializer.toJson<int?>(sentBytes),
      'resultJson': serializer.toJson<String?>(resultJson),
      'rawText': serializer.toJson<String?>(rawText),
      'confidence': serializer.toJson<String?>(confidence),
      'promptTokens': serializer.toJson<int?>(promptTokens),
      'completionTokens': serializer.toJson<int?>(completionTokens),
      'reasoningTokens': serializer.toJson<int?>(reasoningTokens),
      'cost': serializer.toJson<double?>(cost),
      'costCurrency': serializer.toJson<String?>(costCurrency),
      'costSource': serializer.toJson<String?>(costSource),
      'attempts': serializer.toJson<int>(attempts),
      'errorKind': serializer.toJson<String?>(errorKind),
      'hiddenOil': serializer.toJson<bool>(hiddenOil),
      'hiddenSauce': serializer.toJson<bool>(hiddenSauce),
      'hiddenSugar': serializer.toJson<bool>(hiddenSugar),
      'queuedAtUtcMs': serializer.toJson<int>(queuedAtUtcMs),
      'updatedAtUtcMs': serializer.toJson<int>(updatedAtUtcMs),
    };
  }

  MealAnalysisRow copyWith({
    int? id,
    int? mealId,
    String? photoName,
    String? status,
    String? providerHost,
    String? model,
    int? promptVersion,
    int? outputSchema,
    Value<String?> sentSha256 = const Value.absent(),
    Value<int?> sentWidth = const Value.absent(),
    Value<int?> sentHeight = const Value.absent(),
    Value<int?> sentBytes = const Value.absent(),
    Value<String?> resultJson = const Value.absent(),
    Value<String?> rawText = const Value.absent(),
    Value<String?> confidence = const Value.absent(),
    Value<int?> promptTokens = const Value.absent(),
    Value<int?> completionTokens = const Value.absent(),
    Value<int?> reasoningTokens = const Value.absent(),
    Value<double?> cost = const Value.absent(),
    Value<String?> costCurrency = const Value.absent(),
    Value<String?> costSource = const Value.absent(),
    int? attempts,
    Value<String?> errorKind = const Value.absent(),
    bool? hiddenOil,
    bool? hiddenSauce,
    bool? hiddenSugar,
    int? queuedAtUtcMs,
    int? updatedAtUtcMs,
  }) => MealAnalysisRow(
    id: id ?? this.id,
    mealId: mealId ?? this.mealId,
    photoName: photoName ?? this.photoName,
    status: status ?? this.status,
    providerHost: providerHost ?? this.providerHost,
    model: model ?? this.model,
    promptVersion: promptVersion ?? this.promptVersion,
    outputSchema: outputSchema ?? this.outputSchema,
    sentSha256: sentSha256.present ? sentSha256.value : this.sentSha256,
    sentWidth: sentWidth.present ? sentWidth.value : this.sentWidth,
    sentHeight: sentHeight.present ? sentHeight.value : this.sentHeight,
    sentBytes: sentBytes.present ? sentBytes.value : this.sentBytes,
    resultJson: resultJson.present ? resultJson.value : this.resultJson,
    rawText: rawText.present ? rawText.value : this.rawText,
    confidence: confidence.present ? confidence.value : this.confidence,
    promptTokens: promptTokens.present ? promptTokens.value : this.promptTokens,
    completionTokens: completionTokens.present
        ? completionTokens.value
        : this.completionTokens,
    reasoningTokens: reasoningTokens.present
        ? reasoningTokens.value
        : this.reasoningTokens,
    cost: cost.present ? cost.value : this.cost,
    costCurrency: costCurrency.present ? costCurrency.value : this.costCurrency,
    costSource: costSource.present ? costSource.value : this.costSource,
    attempts: attempts ?? this.attempts,
    errorKind: errorKind.present ? errorKind.value : this.errorKind,
    hiddenOil: hiddenOil ?? this.hiddenOil,
    hiddenSauce: hiddenSauce ?? this.hiddenSauce,
    hiddenSugar: hiddenSugar ?? this.hiddenSugar,
    queuedAtUtcMs: queuedAtUtcMs ?? this.queuedAtUtcMs,
    updatedAtUtcMs: updatedAtUtcMs ?? this.updatedAtUtcMs,
  );
  MealAnalysisRow copyWithCompanion(MealAnalysesCompanion data) {
    return MealAnalysisRow(
      id: data.id.present ? data.id.value : this.id,
      mealId: data.mealId.present ? data.mealId.value : this.mealId,
      photoName: data.photoName.present ? data.photoName.value : this.photoName,
      status: data.status.present ? data.status.value : this.status,
      providerHost: data.providerHost.present
          ? data.providerHost.value
          : this.providerHost,
      model: data.model.present ? data.model.value : this.model,
      promptVersion: data.promptVersion.present
          ? data.promptVersion.value
          : this.promptVersion,
      outputSchema: data.outputSchema.present
          ? data.outputSchema.value
          : this.outputSchema,
      sentSha256: data.sentSha256.present
          ? data.sentSha256.value
          : this.sentSha256,
      sentWidth: data.sentWidth.present ? data.sentWidth.value : this.sentWidth,
      sentHeight: data.sentHeight.present
          ? data.sentHeight.value
          : this.sentHeight,
      sentBytes: data.sentBytes.present ? data.sentBytes.value : this.sentBytes,
      resultJson: data.resultJson.present
          ? data.resultJson.value
          : this.resultJson,
      rawText: data.rawText.present ? data.rawText.value : this.rawText,
      confidence: data.confidence.present
          ? data.confidence.value
          : this.confidence,
      promptTokens: data.promptTokens.present
          ? data.promptTokens.value
          : this.promptTokens,
      completionTokens: data.completionTokens.present
          ? data.completionTokens.value
          : this.completionTokens,
      reasoningTokens: data.reasoningTokens.present
          ? data.reasoningTokens.value
          : this.reasoningTokens,
      cost: data.cost.present ? data.cost.value : this.cost,
      costCurrency: data.costCurrency.present
          ? data.costCurrency.value
          : this.costCurrency,
      costSource: data.costSource.present
          ? data.costSource.value
          : this.costSource,
      attempts: data.attempts.present ? data.attempts.value : this.attempts,
      errorKind: data.errorKind.present ? data.errorKind.value : this.errorKind,
      hiddenOil: data.hiddenOil.present ? data.hiddenOil.value : this.hiddenOil,
      hiddenSauce: data.hiddenSauce.present
          ? data.hiddenSauce.value
          : this.hiddenSauce,
      hiddenSugar: data.hiddenSugar.present
          ? data.hiddenSugar.value
          : this.hiddenSugar,
      queuedAtUtcMs: data.queuedAtUtcMs.present
          ? data.queuedAtUtcMs.value
          : this.queuedAtUtcMs,
      updatedAtUtcMs: data.updatedAtUtcMs.present
          ? data.updatedAtUtcMs.value
          : this.updatedAtUtcMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MealAnalysisRow(')
          ..write('id: $id, ')
          ..write('mealId: $mealId, ')
          ..write('photoName: $photoName, ')
          ..write('status: $status, ')
          ..write('providerHost: $providerHost, ')
          ..write('model: $model, ')
          ..write('promptVersion: $promptVersion, ')
          ..write('outputSchema: $outputSchema, ')
          ..write('sentSha256: $sentSha256, ')
          ..write('sentWidth: $sentWidth, ')
          ..write('sentHeight: $sentHeight, ')
          ..write('sentBytes: $sentBytes, ')
          ..write('resultJson: $resultJson, ')
          ..write('rawText: $rawText, ')
          ..write('confidence: $confidence, ')
          ..write('promptTokens: $promptTokens, ')
          ..write('completionTokens: $completionTokens, ')
          ..write('reasoningTokens: $reasoningTokens, ')
          ..write('cost: $cost, ')
          ..write('costCurrency: $costCurrency, ')
          ..write('costSource: $costSource, ')
          ..write('attempts: $attempts, ')
          ..write('errorKind: $errorKind, ')
          ..write('hiddenOil: $hiddenOil, ')
          ..write('hiddenSauce: $hiddenSauce, ')
          ..write('hiddenSugar: $hiddenSugar, ')
          ..write('queuedAtUtcMs: $queuedAtUtcMs, ')
          ..write('updatedAtUtcMs: $updatedAtUtcMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    mealId,
    photoName,
    status,
    providerHost,
    model,
    promptVersion,
    outputSchema,
    sentSha256,
    sentWidth,
    sentHeight,
    sentBytes,
    resultJson,
    rawText,
    confidence,
    promptTokens,
    completionTokens,
    reasoningTokens,
    cost,
    costCurrency,
    costSource,
    attempts,
    errorKind,
    hiddenOil,
    hiddenSauce,
    hiddenSugar,
    queuedAtUtcMs,
    updatedAtUtcMs,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MealAnalysisRow &&
          other.id == this.id &&
          other.mealId == this.mealId &&
          other.photoName == this.photoName &&
          other.status == this.status &&
          other.providerHost == this.providerHost &&
          other.model == this.model &&
          other.promptVersion == this.promptVersion &&
          other.outputSchema == this.outputSchema &&
          other.sentSha256 == this.sentSha256 &&
          other.sentWidth == this.sentWidth &&
          other.sentHeight == this.sentHeight &&
          other.sentBytes == this.sentBytes &&
          other.resultJson == this.resultJson &&
          other.rawText == this.rawText &&
          other.confidence == this.confidence &&
          other.promptTokens == this.promptTokens &&
          other.completionTokens == this.completionTokens &&
          other.reasoningTokens == this.reasoningTokens &&
          other.cost == this.cost &&
          other.costCurrency == this.costCurrency &&
          other.costSource == this.costSource &&
          other.attempts == this.attempts &&
          other.errorKind == this.errorKind &&
          other.hiddenOil == this.hiddenOil &&
          other.hiddenSauce == this.hiddenSauce &&
          other.hiddenSugar == this.hiddenSugar &&
          other.queuedAtUtcMs == this.queuedAtUtcMs &&
          other.updatedAtUtcMs == this.updatedAtUtcMs);
}

class MealAnalysesCompanion extends UpdateCompanion<MealAnalysisRow> {
  final Value<int> id;
  final Value<int> mealId;
  final Value<String> photoName;
  final Value<String> status;
  final Value<String> providerHost;
  final Value<String> model;
  final Value<int> promptVersion;
  final Value<int> outputSchema;
  final Value<String?> sentSha256;
  final Value<int?> sentWidth;
  final Value<int?> sentHeight;
  final Value<int?> sentBytes;
  final Value<String?> resultJson;
  final Value<String?> rawText;
  final Value<String?> confidence;
  final Value<int?> promptTokens;
  final Value<int?> completionTokens;
  final Value<int?> reasoningTokens;
  final Value<double?> cost;
  final Value<String?> costCurrency;
  final Value<String?> costSource;
  final Value<int> attempts;
  final Value<String?> errorKind;
  final Value<bool> hiddenOil;
  final Value<bool> hiddenSauce;
  final Value<bool> hiddenSugar;
  final Value<int> queuedAtUtcMs;
  final Value<int> updatedAtUtcMs;
  const MealAnalysesCompanion({
    this.id = const Value.absent(),
    this.mealId = const Value.absent(),
    this.photoName = const Value.absent(),
    this.status = const Value.absent(),
    this.providerHost = const Value.absent(),
    this.model = const Value.absent(),
    this.promptVersion = const Value.absent(),
    this.outputSchema = const Value.absent(),
    this.sentSha256 = const Value.absent(),
    this.sentWidth = const Value.absent(),
    this.sentHeight = const Value.absent(),
    this.sentBytes = const Value.absent(),
    this.resultJson = const Value.absent(),
    this.rawText = const Value.absent(),
    this.confidence = const Value.absent(),
    this.promptTokens = const Value.absent(),
    this.completionTokens = const Value.absent(),
    this.reasoningTokens = const Value.absent(),
    this.cost = const Value.absent(),
    this.costCurrency = const Value.absent(),
    this.costSource = const Value.absent(),
    this.attempts = const Value.absent(),
    this.errorKind = const Value.absent(),
    this.hiddenOil = const Value.absent(),
    this.hiddenSauce = const Value.absent(),
    this.hiddenSugar = const Value.absent(),
    this.queuedAtUtcMs = const Value.absent(),
    this.updatedAtUtcMs = const Value.absent(),
  });
  MealAnalysesCompanion.insert({
    this.id = const Value.absent(),
    required int mealId,
    required String photoName,
    required String status,
    required String providerHost,
    required String model,
    required int promptVersion,
    required int outputSchema,
    this.sentSha256 = const Value.absent(),
    this.sentWidth = const Value.absent(),
    this.sentHeight = const Value.absent(),
    this.sentBytes = const Value.absent(),
    this.resultJson = const Value.absent(),
    this.rawText = const Value.absent(),
    this.confidence = const Value.absent(),
    this.promptTokens = const Value.absent(),
    this.completionTokens = const Value.absent(),
    this.reasoningTokens = const Value.absent(),
    this.cost = const Value.absent(),
    this.costCurrency = const Value.absent(),
    this.costSource = const Value.absent(),
    this.attempts = const Value.absent(),
    this.errorKind = const Value.absent(),
    this.hiddenOil = const Value.absent(),
    this.hiddenSauce = const Value.absent(),
    this.hiddenSugar = const Value.absent(),
    required int queuedAtUtcMs,
    required int updatedAtUtcMs,
  }) : mealId = Value(mealId),
       photoName = Value(photoName),
       status = Value(status),
       providerHost = Value(providerHost),
       model = Value(model),
       promptVersion = Value(promptVersion),
       outputSchema = Value(outputSchema),
       queuedAtUtcMs = Value(queuedAtUtcMs),
       updatedAtUtcMs = Value(updatedAtUtcMs);
  static Insertable<MealAnalysisRow> custom({
    Expression<int>? id,
    Expression<int>? mealId,
    Expression<String>? photoName,
    Expression<String>? status,
    Expression<String>? providerHost,
    Expression<String>? model,
    Expression<int>? promptVersion,
    Expression<int>? outputSchema,
    Expression<String>? sentSha256,
    Expression<int>? sentWidth,
    Expression<int>? sentHeight,
    Expression<int>? sentBytes,
    Expression<String>? resultJson,
    Expression<String>? rawText,
    Expression<String>? confidence,
    Expression<int>? promptTokens,
    Expression<int>? completionTokens,
    Expression<int>? reasoningTokens,
    Expression<double>? cost,
    Expression<String>? costCurrency,
    Expression<String>? costSource,
    Expression<int>? attempts,
    Expression<String>? errorKind,
    Expression<bool>? hiddenOil,
    Expression<bool>? hiddenSauce,
    Expression<bool>? hiddenSugar,
    Expression<int>? queuedAtUtcMs,
    Expression<int>? updatedAtUtcMs,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (mealId != null) 'meal_id': mealId,
      if (photoName != null) 'photo_name': photoName,
      if (status != null) 'status': status,
      if (providerHost != null) 'provider_host': providerHost,
      if (model != null) 'model': model,
      if (promptVersion != null) 'prompt_version': promptVersion,
      if (outputSchema != null) 'output_schema': outputSchema,
      if (sentSha256 != null) 'sent_sha256': sentSha256,
      if (sentWidth != null) 'sent_width': sentWidth,
      if (sentHeight != null) 'sent_height': sentHeight,
      if (sentBytes != null) 'sent_bytes': sentBytes,
      if (resultJson != null) 'result_json': resultJson,
      if (rawText != null) 'raw_text': rawText,
      if (confidence != null) 'confidence': confidence,
      if (promptTokens != null) 'prompt_tokens': promptTokens,
      if (completionTokens != null) 'completion_tokens': completionTokens,
      if (reasoningTokens != null) 'reasoning_tokens': reasoningTokens,
      if (cost != null) 'cost': cost,
      if (costCurrency != null) 'cost_currency': costCurrency,
      if (costSource != null) 'cost_source': costSource,
      if (attempts != null) 'attempts': attempts,
      if (errorKind != null) 'error_kind': errorKind,
      if (hiddenOil != null) 'hidden_oil': hiddenOil,
      if (hiddenSauce != null) 'hidden_sauce': hiddenSauce,
      if (hiddenSugar != null) 'hidden_sugar': hiddenSugar,
      if (queuedAtUtcMs != null) 'queued_at_utc_ms': queuedAtUtcMs,
      if (updatedAtUtcMs != null) 'updated_at_utc_ms': updatedAtUtcMs,
    });
  }

  MealAnalysesCompanion copyWith({
    Value<int>? id,
    Value<int>? mealId,
    Value<String>? photoName,
    Value<String>? status,
    Value<String>? providerHost,
    Value<String>? model,
    Value<int>? promptVersion,
    Value<int>? outputSchema,
    Value<String?>? sentSha256,
    Value<int?>? sentWidth,
    Value<int?>? sentHeight,
    Value<int?>? sentBytes,
    Value<String?>? resultJson,
    Value<String?>? rawText,
    Value<String?>? confidence,
    Value<int?>? promptTokens,
    Value<int?>? completionTokens,
    Value<int?>? reasoningTokens,
    Value<double?>? cost,
    Value<String?>? costCurrency,
    Value<String?>? costSource,
    Value<int>? attempts,
    Value<String?>? errorKind,
    Value<bool>? hiddenOil,
    Value<bool>? hiddenSauce,
    Value<bool>? hiddenSugar,
    Value<int>? queuedAtUtcMs,
    Value<int>? updatedAtUtcMs,
  }) {
    return MealAnalysesCompanion(
      id: id ?? this.id,
      mealId: mealId ?? this.mealId,
      photoName: photoName ?? this.photoName,
      status: status ?? this.status,
      providerHost: providerHost ?? this.providerHost,
      model: model ?? this.model,
      promptVersion: promptVersion ?? this.promptVersion,
      outputSchema: outputSchema ?? this.outputSchema,
      sentSha256: sentSha256 ?? this.sentSha256,
      sentWidth: sentWidth ?? this.sentWidth,
      sentHeight: sentHeight ?? this.sentHeight,
      sentBytes: sentBytes ?? this.sentBytes,
      resultJson: resultJson ?? this.resultJson,
      rawText: rawText ?? this.rawText,
      confidence: confidence ?? this.confidence,
      promptTokens: promptTokens ?? this.promptTokens,
      completionTokens: completionTokens ?? this.completionTokens,
      reasoningTokens: reasoningTokens ?? this.reasoningTokens,
      cost: cost ?? this.cost,
      costCurrency: costCurrency ?? this.costCurrency,
      costSource: costSource ?? this.costSource,
      attempts: attempts ?? this.attempts,
      errorKind: errorKind ?? this.errorKind,
      hiddenOil: hiddenOil ?? this.hiddenOil,
      hiddenSauce: hiddenSauce ?? this.hiddenSauce,
      hiddenSugar: hiddenSugar ?? this.hiddenSugar,
      queuedAtUtcMs: queuedAtUtcMs ?? this.queuedAtUtcMs,
      updatedAtUtcMs: updatedAtUtcMs ?? this.updatedAtUtcMs,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (mealId.present) {
      map['meal_id'] = Variable<int>(mealId.value);
    }
    if (photoName.present) {
      map['photo_name'] = Variable<String>(photoName.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (providerHost.present) {
      map['provider_host'] = Variable<String>(providerHost.value);
    }
    if (model.present) {
      map['model'] = Variable<String>(model.value);
    }
    if (promptVersion.present) {
      map['prompt_version'] = Variable<int>(promptVersion.value);
    }
    if (outputSchema.present) {
      map['output_schema'] = Variable<int>(outputSchema.value);
    }
    if (sentSha256.present) {
      map['sent_sha256'] = Variable<String>(sentSha256.value);
    }
    if (sentWidth.present) {
      map['sent_width'] = Variable<int>(sentWidth.value);
    }
    if (sentHeight.present) {
      map['sent_height'] = Variable<int>(sentHeight.value);
    }
    if (sentBytes.present) {
      map['sent_bytes'] = Variable<int>(sentBytes.value);
    }
    if (resultJson.present) {
      map['result_json'] = Variable<String>(resultJson.value);
    }
    if (rawText.present) {
      map['raw_text'] = Variable<String>(rawText.value);
    }
    if (confidence.present) {
      map['confidence'] = Variable<String>(confidence.value);
    }
    if (promptTokens.present) {
      map['prompt_tokens'] = Variable<int>(promptTokens.value);
    }
    if (completionTokens.present) {
      map['completion_tokens'] = Variable<int>(completionTokens.value);
    }
    if (reasoningTokens.present) {
      map['reasoning_tokens'] = Variable<int>(reasoningTokens.value);
    }
    if (cost.present) {
      map['cost'] = Variable<double>(cost.value);
    }
    if (costCurrency.present) {
      map['cost_currency'] = Variable<String>(costCurrency.value);
    }
    if (costSource.present) {
      map['cost_source'] = Variable<String>(costSource.value);
    }
    if (attempts.present) {
      map['attempts'] = Variable<int>(attempts.value);
    }
    if (errorKind.present) {
      map['error_kind'] = Variable<String>(errorKind.value);
    }
    if (hiddenOil.present) {
      map['hidden_oil'] = Variable<bool>(hiddenOil.value);
    }
    if (hiddenSauce.present) {
      map['hidden_sauce'] = Variable<bool>(hiddenSauce.value);
    }
    if (hiddenSugar.present) {
      map['hidden_sugar'] = Variable<bool>(hiddenSugar.value);
    }
    if (queuedAtUtcMs.present) {
      map['queued_at_utc_ms'] = Variable<int>(queuedAtUtcMs.value);
    }
    if (updatedAtUtcMs.present) {
      map['updated_at_utc_ms'] = Variable<int>(updatedAtUtcMs.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MealAnalysesCompanion(')
          ..write('id: $id, ')
          ..write('mealId: $mealId, ')
          ..write('photoName: $photoName, ')
          ..write('status: $status, ')
          ..write('providerHost: $providerHost, ')
          ..write('model: $model, ')
          ..write('promptVersion: $promptVersion, ')
          ..write('outputSchema: $outputSchema, ')
          ..write('sentSha256: $sentSha256, ')
          ..write('sentWidth: $sentWidth, ')
          ..write('sentHeight: $sentHeight, ')
          ..write('sentBytes: $sentBytes, ')
          ..write('resultJson: $resultJson, ')
          ..write('rawText: $rawText, ')
          ..write('confidence: $confidence, ')
          ..write('promptTokens: $promptTokens, ')
          ..write('completionTokens: $completionTokens, ')
          ..write('reasoningTokens: $reasoningTokens, ')
          ..write('cost: $cost, ')
          ..write('costCurrency: $costCurrency, ')
          ..write('costSource: $costSource, ')
          ..write('attempts: $attempts, ')
          ..write('errorKind: $errorKind, ')
          ..write('hiddenOil: $hiddenOil, ')
          ..write('hiddenSauce: $hiddenSauce, ')
          ..write('hiddenSugar: $hiddenSugar, ')
          ..write('queuedAtUtcMs: $queuedAtUtcMs, ')
          ..write('updatedAtUtcMs: $updatedAtUtcMs')
          ..write(')'))
        .toString();
  }
}

class $MealItemsTable extends MealItems
    with TableInfo<$MealItemsTable, MealItemRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MealItemsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _analysisIdMeta = const VerificationMeta(
    'analysisId',
  );
  @override
  late final GeneratedColumn<int> analysisId = GeneratedColumn<int>(
    'analysis_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES meal_analyses (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _measureMeta = const VerificationMeta(
    'measure',
  );
  @override
  late final GeneratedColumn<String> measure = GeneratedColumn<String>(
    'measure',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _countX2Meta = const VerificationMeta(
    'countX2',
  );
  @override
  late final GeneratedColumn<int> countX2 = GeneratedColumn<int>(
    'count_x2',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gramsMeta = const VerificationMeta('grams');
  @override
  late final GeneratedColumn<int> grams = GeneratedColumn<int>(
    'grams',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _originMeta = const VerificationMeta('origin');
  @override
  late final GeneratedColumn<String> origin = GeneratedColumn<String>(
    'origin',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _confirmedMeta = const VerificationMeta(
    'confirmed',
  );
  @override
  late final GeneratedColumn<bool> confirmed = GeneratedColumn<bool>(
    'confirmed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("confirmed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _foodGroupMeta = const VerificationMeta(
    'foodGroup',
  );
  @override
  late final GeneratedColumn<String> foodGroup = GeneratedColumn<String>(
    'food_group',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    analysisId,
    position,
    name,
    measure,
    countX2,
    grams,
    origin,
    confirmed,
    foodGroup,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meal_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<MealItemRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('analysis_id')) {
      context.handle(
        _analysisIdMeta,
        analysisId.isAcceptableOrUnknown(data['analysis_id']!, _analysisIdMeta),
      );
    } else if (isInserting) {
      context.missing(_analysisIdMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('measure')) {
      context.handle(
        _measureMeta,
        measure.isAcceptableOrUnknown(data['measure']!, _measureMeta),
      );
    } else if (isInserting) {
      context.missing(_measureMeta);
    }
    if (data.containsKey('count_x2')) {
      context.handle(
        _countX2Meta,
        countX2.isAcceptableOrUnknown(data['count_x2']!, _countX2Meta),
      );
    } else if (isInserting) {
      context.missing(_countX2Meta);
    }
    if (data.containsKey('grams')) {
      context.handle(
        _gramsMeta,
        grams.isAcceptableOrUnknown(data['grams']!, _gramsMeta),
      );
    } else if (isInserting) {
      context.missing(_gramsMeta);
    }
    if (data.containsKey('origin')) {
      context.handle(
        _originMeta,
        origin.isAcceptableOrUnknown(data['origin']!, _originMeta),
      );
    } else if (isInserting) {
      context.missing(_originMeta);
    }
    if (data.containsKey('confirmed')) {
      context.handle(
        _confirmedMeta,
        confirmed.isAcceptableOrUnknown(data['confirmed']!, _confirmedMeta),
      );
    }
    if (data.containsKey('food_group')) {
      context.handle(
        _foodGroupMeta,
        foodGroup.isAcceptableOrUnknown(data['food_group']!, _foodGroupMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MealItemRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MealItemRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      analysisId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}analysis_id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      measure: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}measure'],
      )!,
      countX2: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}count_x2'],
      )!,
      grams: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}grams'],
      )!,
      origin: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}origin'],
      )!,
      confirmed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}confirmed'],
      )!,
      foodGroup: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}food_group'],
      ),
    );
  }

  @override
  $MealItemsTable createAlias(String alias) {
    return $MealItemsTable(attachedDatabase, alias);
  }
}

class MealItemRow extends DataClass implements Insertable<MealItemRow> {
  final int id;
  final int analysisId;
  final int position;
  final String name;
  final String measure;
  final int countX2;
  final int grams;
  final String origin;
  final bool confirmed;
  final String? foodGroup;
  const MealItemRow({
    required this.id,
    required this.analysisId,
    required this.position,
    required this.name,
    required this.measure,
    required this.countX2,
    required this.grams,
    required this.origin,
    required this.confirmed,
    this.foodGroup,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['analysis_id'] = Variable<int>(analysisId);
    map['position'] = Variable<int>(position);
    map['name'] = Variable<String>(name);
    map['measure'] = Variable<String>(measure);
    map['count_x2'] = Variable<int>(countX2);
    map['grams'] = Variable<int>(grams);
    map['origin'] = Variable<String>(origin);
    map['confirmed'] = Variable<bool>(confirmed);
    if (!nullToAbsent || foodGroup != null) {
      map['food_group'] = Variable<String>(foodGroup);
    }
    return map;
  }

  MealItemsCompanion toCompanion(bool nullToAbsent) {
    return MealItemsCompanion(
      id: Value(id),
      analysisId: Value(analysisId),
      position: Value(position),
      name: Value(name),
      measure: Value(measure),
      countX2: Value(countX2),
      grams: Value(grams),
      origin: Value(origin),
      confirmed: Value(confirmed),
      foodGroup: foodGroup == null && nullToAbsent
          ? const Value.absent()
          : Value(foodGroup),
    );
  }

  factory MealItemRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MealItemRow(
      id: serializer.fromJson<int>(json['id']),
      analysisId: serializer.fromJson<int>(json['analysisId']),
      position: serializer.fromJson<int>(json['position']),
      name: serializer.fromJson<String>(json['name']),
      measure: serializer.fromJson<String>(json['measure']),
      countX2: serializer.fromJson<int>(json['countX2']),
      grams: serializer.fromJson<int>(json['grams']),
      origin: serializer.fromJson<String>(json['origin']),
      confirmed: serializer.fromJson<bool>(json['confirmed']),
      foodGroup: serializer.fromJson<String?>(json['foodGroup']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'analysisId': serializer.toJson<int>(analysisId),
      'position': serializer.toJson<int>(position),
      'name': serializer.toJson<String>(name),
      'measure': serializer.toJson<String>(measure),
      'countX2': serializer.toJson<int>(countX2),
      'grams': serializer.toJson<int>(grams),
      'origin': serializer.toJson<String>(origin),
      'confirmed': serializer.toJson<bool>(confirmed),
      'foodGroup': serializer.toJson<String?>(foodGroup),
    };
  }

  MealItemRow copyWith({
    int? id,
    int? analysisId,
    int? position,
    String? name,
    String? measure,
    int? countX2,
    int? grams,
    String? origin,
    bool? confirmed,
    Value<String?> foodGroup = const Value.absent(),
  }) => MealItemRow(
    id: id ?? this.id,
    analysisId: analysisId ?? this.analysisId,
    position: position ?? this.position,
    name: name ?? this.name,
    measure: measure ?? this.measure,
    countX2: countX2 ?? this.countX2,
    grams: grams ?? this.grams,
    origin: origin ?? this.origin,
    confirmed: confirmed ?? this.confirmed,
    foodGroup: foodGroup.present ? foodGroup.value : this.foodGroup,
  );
  MealItemRow copyWithCompanion(MealItemsCompanion data) {
    return MealItemRow(
      id: data.id.present ? data.id.value : this.id,
      analysisId: data.analysisId.present
          ? data.analysisId.value
          : this.analysisId,
      position: data.position.present ? data.position.value : this.position,
      name: data.name.present ? data.name.value : this.name,
      measure: data.measure.present ? data.measure.value : this.measure,
      countX2: data.countX2.present ? data.countX2.value : this.countX2,
      grams: data.grams.present ? data.grams.value : this.grams,
      origin: data.origin.present ? data.origin.value : this.origin,
      confirmed: data.confirmed.present ? data.confirmed.value : this.confirmed,
      foodGroup: data.foodGroup.present ? data.foodGroup.value : this.foodGroup,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MealItemRow(')
          ..write('id: $id, ')
          ..write('analysisId: $analysisId, ')
          ..write('position: $position, ')
          ..write('name: $name, ')
          ..write('measure: $measure, ')
          ..write('countX2: $countX2, ')
          ..write('grams: $grams, ')
          ..write('origin: $origin, ')
          ..write('confirmed: $confirmed, ')
          ..write('foodGroup: $foodGroup')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    analysisId,
    position,
    name,
    measure,
    countX2,
    grams,
    origin,
    confirmed,
    foodGroup,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MealItemRow &&
          other.id == this.id &&
          other.analysisId == this.analysisId &&
          other.position == this.position &&
          other.name == this.name &&
          other.measure == this.measure &&
          other.countX2 == this.countX2 &&
          other.grams == this.grams &&
          other.origin == this.origin &&
          other.confirmed == this.confirmed &&
          other.foodGroup == this.foodGroup);
}

class MealItemsCompanion extends UpdateCompanion<MealItemRow> {
  final Value<int> id;
  final Value<int> analysisId;
  final Value<int> position;
  final Value<String> name;
  final Value<String> measure;
  final Value<int> countX2;
  final Value<int> grams;
  final Value<String> origin;
  final Value<bool> confirmed;
  final Value<String?> foodGroup;
  const MealItemsCompanion({
    this.id = const Value.absent(),
    this.analysisId = const Value.absent(),
    this.position = const Value.absent(),
    this.name = const Value.absent(),
    this.measure = const Value.absent(),
    this.countX2 = const Value.absent(),
    this.grams = const Value.absent(),
    this.origin = const Value.absent(),
    this.confirmed = const Value.absent(),
    this.foodGroup = const Value.absent(),
  });
  MealItemsCompanion.insert({
    this.id = const Value.absent(),
    required int analysisId,
    required int position,
    required String name,
    required String measure,
    required int countX2,
    required int grams,
    required String origin,
    this.confirmed = const Value.absent(),
    this.foodGroup = const Value.absent(),
  }) : analysisId = Value(analysisId),
       position = Value(position),
       name = Value(name),
       measure = Value(measure),
       countX2 = Value(countX2),
       grams = Value(grams),
       origin = Value(origin);
  static Insertable<MealItemRow> custom({
    Expression<int>? id,
    Expression<int>? analysisId,
    Expression<int>? position,
    Expression<String>? name,
    Expression<String>? measure,
    Expression<int>? countX2,
    Expression<int>? grams,
    Expression<String>? origin,
    Expression<bool>? confirmed,
    Expression<String>? foodGroup,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (analysisId != null) 'analysis_id': analysisId,
      if (position != null) 'position': position,
      if (name != null) 'name': name,
      if (measure != null) 'measure': measure,
      if (countX2 != null) 'count_x2': countX2,
      if (grams != null) 'grams': grams,
      if (origin != null) 'origin': origin,
      if (confirmed != null) 'confirmed': confirmed,
      if (foodGroup != null) 'food_group': foodGroup,
    });
  }

  MealItemsCompanion copyWith({
    Value<int>? id,
    Value<int>? analysisId,
    Value<int>? position,
    Value<String>? name,
    Value<String>? measure,
    Value<int>? countX2,
    Value<int>? grams,
    Value<String>? origin,
    Value<bool>? confirmed,
    Value<String?>? foodGroup,
  }) {
    return MealItemsCompanion(
      id: id ?? this.id,
      analysisId: analysisId ?? this.analysisId,
      position: position ?? this.position,
      name: name ?? this.name,
      measure: measure ?? this.measure,
      countX2: countX2 ?? this.countX2,
      grams: grams ?? this.grams,
      origin: origin ?? this.origin,
      confirmed: confirmed ?? this.confirmed,
      foodGroup: foodGroup ?? this.foodGroup,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (analysisId.present) {
      map['analysis_id'] = Variable<int>(analysisId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (measure.present) {
      map['measure'] = Variable<String>(measure.value);
    }
    if (countX2.present) {
      map['count_x2'] = Variable<int>(countX2.value);
    }
    if (grams.present) {
      map['grams'] = Variable<int>(grams.value);
    }
    if (origin.present) {
      map['origin'] = Variable<String>(origin.value);
    }
    if (confirmed.present) {
      map['confirmed'] = Variable<bool>(confirmed.value);
    }
    if (foodGroup.present) {
      map['food_group'] = Variable<String>(foodGroup.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MealItemsCompanion(')
          ..write('id: $id, ')
          ..write('analysisId: $analysisId, ')
          ..write('position: $position, ')
          ..write('name: $name, ')
          ..write('measure: $measure, ')
          ..write('countX2: $countX2, ')
          ..write('grams: $grams, ')
          ..write('origin: $origin, ')
          ..write('confirmed: $confirmed, ')
          ..write('foodGroup: $foodGroup')
          ..write(')'))
        .toString();
  }
}

class $TrajectoryProjectionsTable extends TrajectoryProjections
    with TableInfo<$TrajectoryProjectionsTable, TrajectoryProjectionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TrajectoryProjectionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _mondayMeta = const VerificationMeta('monday');
  @override
  late final GeneratedColumn<String> monday = GeneratedColumn<String>(
    'monday',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _trendKgMeta = const VerificationMeta(
    'trendKg',
  );
  @override
  late final GeneratedColumn<double> trendKg = GeneratedColumn<double>(
    'trend_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rateKgPerWeekMeta = const VerificationMeta(
    'rateKgPerWeek',
  );
  @override
  late final GeneratedColumn<double> rateKgPerWeek = GeneratedColumn<double>(
    'rate_kg_per_week',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lowKgMeta = const VerificationMeta('lowKg');
  @override
  late final GeneratedColumn<double> lowKg = GeneratedColumn<double>(
    'low_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _midKgMeta = const VerificationMeta('midKg');
  @override
  late final GeneratedColumn<double> midKg = GeneratedColumn<double>(
    'mid_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _highKgMeta = const VerificationMeta('highKg');
  @override
  late final GeneratedColumn<double> highKg = GeneratedColumn<double>(
    'high_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtUtcMsMeta = const VerificationMeta(
    'createdAtUtcMs',
  );
  @override
  late final GeneratedColumn<int> createdAtUtcMs = GeneratedColumn<int>(
    'created_at_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    monday,
    trendKg,
    rateKgPerWeek,
    lowKg,
    midKg,
    highKg,
    createdAtUtcMs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'trajectory_projections';
  @override
  VerificationContext validateIntegrity(
    Insertable<TrajectoryProjectionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('monday')) {
      context.handle(
        _mondayMeta,
        monday.isAcceptableOrUnknown(data['monday']!, _mondayMeta),
      );
    } else if (isInserting) {
      context.missing(_mondayMeta);
    }
    if (data.containsKey('trend_kg')) {
      context.handle(
        _trendKgMeta,
        trendKg.isAcceptableOrUnknown(data['trend_kg']!, _trendKgMeta),
      );
    } else if (isInserting) {
      context.missing(_trendKgMeta);
    }
    if (data.containsKey('rate_kg_per_week')) {
      context.handle(
        _rateKgPerWeekMeta,
        rateKgPerWeek.isAcceptableOrUnknown(
          data['rate_kg_per_week']!,
          _rateKgPerWeekMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_rateKgPerWeekMeta);
    }
    if (data.containsKey('low_kg')) {
      context.handle(
        _lowKgMeta,
        lowKg.isAcceptableOrUnknown(data['low_kg']!, _lowKgMeta),
      );
    } else if (isInserting) {
      context.missing(_lowKgMeta);
    }
    if (data.containsKey('mid_kg')) {
      context.handle(
        _midKgMeta,
        midKg.isAcceptableOrUnknown(data['mid_kg']!, _midKgMeta),
      );
    } else if (isInserting) {
      context.missing(_midKgMeta);
    }
    if (data.containsKey('high_kg')) {
      context.handle(
        _highKgMeta,
        highKg.isAcceptableOrUnknown(data['high_kg']!, _highKgMeta),
      );
    } else if (isInserting) {
      context.missing(_highKgMeta);
    }
    if (data.containsKey('created_at_utc_ms')) {
      context.handle(
        _createdAtUtcMsMeta,
        createdAtUtcMs.isAcceptableOrUnknown(
          data['created_at_utc_ms']!,
          _createdAtUtcMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {monday};
  @override
  TrajectoryProjectionRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TrajectoryProjectionRow(
      monday: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}monday'],
      )!,
      trendKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}trend_kg'],
      )!,
      rateKgPerWeek: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rate_kg_per_week'],
      )!,
      lowKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}low_kg'],
      )!,
      midKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}mid_kg'],
      )!,
      highKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}high_kg'],
      )!,
      createdAtUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc_ms'],
      )!,
    );
  }

  @override
  $TrajectoryProjectionsTable createAlias(String alias) {
    return $TrajectoryProjectionsTable(attachedDatabase, alias);
  }
}

class TrajectoryProjectionRow extends DataClass
    implements Insertable<TrajectoryProjectionRow> {
  final String monday;
  final double trendKg;
  final double rateKgPerWeek;
  final double lowKg;
  final double midKg;
  final double highKg;
  final int createdAtUtcMs;
  const TrajectoryProjectionRow({
    required this.monday,
    required this.trendKg,
    required this.rateKgPerWeek,
    required this.lowKg,
    required this.midKg,
    required this.highKg,
    required this.createdAtUtcMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['monday'] = Variable<String>(monday);
    map['trend_kg'] = Variable<double>(trendKg);
    map['rate_kg_per_week'] = Variable<double>(rateKgPerWeek);
    map['low_kg'] = Variable<double>(lowKg);
    map['mid_kg'] = Variable<double>(midKg);
    map['high_kg'] = Variable<double>(highKg);
    map['created_at_utc_ms'] = Variable<int>(createdAtUtcMs);
    return map;
  }

  TrajectoryProjectionsCompanion toCompanion(bool nullToAbsent) {
    return TrajectoryProjectionsCompanion(
      monday: Value(monday),
      trendKg: Value(trendKg),
      rateKgPerWeek: Value(rateKgPerWeek),
      lowKg: Value(lowKg),
      midKg: Value(midKg),
      highKg: Value(highKg),
      createdAtUtcMs: Value(createdAtUtcMs),
    );
  }

  factory TrajectoryProjectionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TrajectoryProjectionRow(
      monday: serializer.fromJson<String>(json['monday']),
      trendKg: serializer.fromJson<double>(json['trendKg']),
      rateKgPerWeek: serializer.fromJson<double>(json['rateKgPerWeek']),
      lowKg: serializer.fromJson<double>(json['lowKg']),
      midKg: serializer.fromJson<double>(json['midKg']),
      highKg: serializer.fromJson<double>(json['highKg']),
      createdAtUtcMs: serializer.fromJson<int>(json['createdAtUtcMs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'monday': serializer.toJson<String>(monday),
      'trendKg': serializer.toJson<double>(trendKg),
      'rateKgPerWeek': serializer.toJson<double>(rateKgPerWeek),
      'lowKg': serializer.toJson<double>(lowKg),
      'midKg': serializer.toJson<double>(midKg),
      'highKg': serializer.toJson<double>(highKg),
      'createdAtUtcMs': serializer.toJson<int>(createdAtUtcMs),
    };
  }

  TrajectoryProjectionRow copyWith({
    String? monday,
    double? trendKg,
    double? rateKgPerWeek,
    double? lowKg,
    double? midKg,
    double? highKg,
    int? createdAtUtcMs,
  }) => TrajectoryProjectionRow(
    monday: monday ?? this.monday,
    trendKg: trendKg ?? this.trendKg,
    rateKgPerWeek: rateKgPerWeek ?? this.rateKgPerWeek,
    lowKg: lowKg ?? this.lowKg,
    midKg: midKg ?? this.midKg,
    highKg: highKg ?? this.highKg,
    createdAtUtcMs: createdAtUtcMs ?? this.createdAtUtcMs,
  );
  TrajectoryProjectionRow copyWithCompanion(
    TrajectoryProjectionsCompanion data,
  ) {
    return TrajectoryProjectionRow(
      monday: data.monday.present ? data.monday.value : this.monday,
      trendKg: data.trendKg.present ? data.trendKg.value : this.trendKg,
      rateKgPerWeek: data.rateKgPerWeek.present
          ? data.rateKgPerWeek.value
          : this.rateKgPerWeek,
      lowKg: data.lowKg.present ? data.lowKg.value : this.lowKg,
      midKg: data.midKg.present ? data.midKg.value : this.midKg,
      highKg: data.highKg.present ? data.highKg.value : this.highKg,
      createdAtUtcMs: data.createdAtUtcMs.present
          ? data.createdAtUtcMs.value
          : this.createdAtUtcMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TrajectoryProjectionRow(')
          ..write('monday: $monday, ')
          ..write('trendKg: $trendKg, ')
          ..write('rateKgPerWeek: $rateKgPerWeek, ')
          ..write('lowKg: $lowKg, ')
          ..write('midKg: $midKg, ')
          ..write('highKg: $highKg, ')
          ..write('createdAtUtcMs: $createdAtUtcMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    monday,
    trendKg,
    rateKgPerWeek,
    lowKg,
    midKg,
    highKg,
    createdAtUtcMs,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrajectoryProjectionRow &&
          other.monday == this.monday &&
          other.trendKg == this.trendKg &&
          other.rateKgPerWeek == this.rateKgPerWeek &&
          other.lowKg == this.lowKg &&
          other.midKg == this.midKg &&
          other.highKg == this.highKg &&
          other.createdAtUtcMs == this.createdAtUtcMs);
}

class TrajectoryProjectionsCompanion
    extends UpdateCompanion<TrajectoryProjectionRow> {
  final Value<String> monday;
  final Value<double> trendKg;
  final Value<double> rateKgPerWeek;
  final Value<double> lowKg;
  final Value<double> midKg;
  final Value<double> highKg;
  final Value<int> createdAtUtcMs;
  final Value<int> rowid;
  const TrajectoryProjectionsCompanion({
    this.monday = const Value.absent(),
    this.trendKg = const Value.absent(),
    this.rateKgPerWeek = const Value.absent(),
    this.lowKg = const Value.absent(),
    this.midKg = const Value.absent(),
    this.highKg = const Value.absent(),
    this.createdAtUtcMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TrajectoryProjectionsCompanion.insert({
    required String monday,
    required double trendKg,
    required double rateKgPerWeek,
    required double lowKg,
    required double midKg,
    required double highKg,
    required int createdAtUtcMs,
    this.rowid = const Value.absent(),
  }) : monday = Value(monday),
       trendKg = Value(trendKg),
       rateKgPerWeek = Value(rateKgPerWeek),
       lowKg = Value(lowKg),
       midKg = Value(midKg),
       highKg = Value(highKg),
       createdAtUtcMs = Value(createdAtUtcMs);
  static Insertable<TrajectoryProjectionRow> custom({
    Expression<String>? monday,
    Expression<double>? trendKg,
    Expression<double>? rateKgPerWeek,
    Expression<double>? lowKg,
    Expression<double>? midKg,
    Expression<double>? highKg,
    Expression<int>? createdAtUtcMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (monday != null) 'monday': monday,
      if (trendKg != null) 'trend_kg': trendKg,
      if (rateKgPerWeek != null) 'rate_kg_per_week': rateKgPerWeek,
      if (lowKg != null) 'low_kg': lowKg,
      if (midKg != null) 'mid_kg': midKg,
      if (highKg != null) 'high_kg': highKg,
      if (createdAtUtcMs != null) 'created_at_utc_ms': createdAtUtcMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TrajectoryProjectionsCompanion copyWith({
    Value<String>? monday,
    Value<double>? trendKg,
    Value<double>? rateKgPerWeek,
    Value<double>? lowKg,
    Value<double>? midKg,
    Value<double>? highKg,
    Value<int>? createdAtUtcMs,
    Value<int>? rowid,
  }) {
    return TrajectoryProjectionsCompanion(
      monday: monday ?? this.monday,
      trendKg: trendKg ?? this.trendKg,
      rateKgPerWeek: rateKgPerWeek ?? this.rateKgPerWeek,
      lowKg: lowKg ?? this.lowKg,
      midKg: midKg ?? this.midKg,
      highKg: highKg ?? this.highKg,
      createdAtUtcMs: createdAtUtcMs ?? this.createdAtUtcMs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (monday.present) {
      map['monday'] = Variable<String>(monday.value);
    }
    if (trendKg.present) {
      map['trend_kg'] = Variable<double>(trendKg.value);
    }
    if (rateKgPerWeek.present) {
      map['rate_kg_per_week'] = Variable<double>(rateKgPerWeek.value);
    }
    if (lowKg.present) {
      map['low_kg'] = Variable<double>(lowKg.value);
    }
    if (midKg.present) {
      map['mid_kg'] = Variable<double>(midKg.value);
    }
    if (highKg.present) {
      map['high_kg'] = Variable<double>(highKg.value);
    }
    if (createdAtUtcMs.present) {
      map['created_at_utc_ms'] = Variable<int>(createdAtUtcMs.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TrajectoryProjectionsCompanion(')
          ..write('monday: $monday, ')
          ..write('trendKg: $trendKg, ')
          ..write('rateKgPerWeek: $rateKgPerWeek, ')
          ..write('lowKg: $lowKg, ')
          ..write('midKg: $midKg, ')
          ..write('highKg: $highKg, ')
          ..write('createdAtUtcMs: $createdAtUtcMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  late final $RingDevicesTable ringDevices = $RingDevicesTable(this);
  late final $SyncCursorsTable syncCursors = $SyncCursorsTable(this);
  late final $SyncLocksTable syncLocks = $SyncLocksTable(this);
  late final $SyncRunsTable syncRuns = $SyncRunsTable(this);
  late final $ActivityBucketsTable activityBuckets = $ActivityBucketsTable(
    this,
  );
  late final $HrSamplesTable hrSamples = $HrSamplesTable(this);
  late final $Spo2SamplesTable spo2Samples = $Spo2SamplesTable(this);
  late final $StressSamplesTable stressSamples = $StressSamplesTable(this);
  late final $HrvSamplesTable hrvSamples = $HrvSamplesTable(this);
  late final $SleepSessionsTable sleepSessions = $SleepSessionsTable(this);
  late final $SleepSegmentsTable sleepSegments = $SleepSegmentsTable(this);
  late final $WorkoutsTable workouts = $WorkoutsTable(this);
  late final $WorkoutHrSamplesTable workoutHrSamples = $WorkoutHrSamplesTable(
    this,
  );
  late final $WorkoutRoutePointsTable workoutRoutePoints =
      $WorkoutRoutePointsTable(this);
  late final $WorkoutPausesTable workoutPauses = $WorkoutPausesTable(this);
  late final $HealthOutboxTable healthOutbox = $HealthOutboxTable(this);
  late final $SourcePrioritiesTable sourcePriorities = $SourcePrioritiesTable(
    this,
  );
  late final $UserProfileTable userProfile = $UserProfileTable(this);
  late final $ImportedSleepSessionsTable importedSleepSessions =
      $ImportedSleepSessionsTable(this);
  late final $ImportedSleepStagesTable importedSleepStages =
      $ImportedSleepStagesTable(this);
  late final $HealthReadsTable healthReads = $HealthReadsTable(this);
  late final $ImportedWorkoutsTable importedWorkouts = $ImportedWorkoutsTable(
    this,
  );
  late final $WeighInsTable weighIns = $WeighInsTable(this);
  late final $DayTagsTable dayTags = $DayTagsTable(this);
  late final $StepGoalChangesTable stepGoalChanges = $StepGoalChangesTable(
    this,
  );
  late final $GoalsTable goals = $GoalsTable(this);
  late final $GoalWeeksTable goalWeeks = $GoalWeeksTable(this);
  late final $GoalScreeningsTable goalScreenings = $GoalScreeningsTable(this);
  late final $MealsTable meals = $MealsTable(this);
  late final $AiReportsTable aiReports = $AiReportsTable(this);
  late final $MealAnalysesTable mealAnalyses = $MealAnalysesTable(this);
  late final $MealItemsTable mealItems = $MealItemsTable(this);
  late final $TrajectoryProjectionsTable trajectoryProjections =
      $TrajectoryProjectionsTable(this);
  late final Index aiReportsCacheKey = Index(
    'ai_reports_cache_key',
    'CREATE INDEX ai_reports_cache_key ON ai_reports (kind, context_sha256, prompt_version, provider_host, model, created_at_utc_ms)',
  );
  late final Index mealAnalysesCacheKey = Index(
    'meal_analyses_cache_key',
    'CREATE UNIQUE INDEX meal_analyses_cache_key ON meal_analyses (meal_id, provider_host, model, prompt_version)',
  );
  late final Index mealAnalysesStatus = Index(
    'meal_analyses_status',
    'CREATE INDEX meal_analyses_status ON meal_analyses (status)',
  );
  late final Index mealItemsAnalysis = Index(
    'meal_items_analysis',
    'CREATE INDEX meal_items_analysis ON meal_items (analysis_id)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    ringDevices,
    syncCursors,
    syncLocks,
    syncRuns,
    activityBuckets,
    hrSamples,
    spo2Samples,
    stressSamples,
    hrvSamples,
    sleepSessions,
    sleepSegments,
    workouts,
    workoutHrSamples,
    workoutRoutePoints,
    workoutPauses,
    healthOutbox,
    sourcePriorities,
    userProfile,
    importedSleepSessions,
    importedSleepStages,
    healthReads,
    importedWorkouts,
    weighIns,
    dayTags,
    stepGoalChanges,
    goals,
    goalWeeks,
    goalScreenings,
    meals,
    aiReports,
    mealAnalyses,
    mealItems,
    trajectoryProjections,
    aiReportsCacheKey,
    mealAnalysesCacheKey,
    mealAnalysesStatus,
    mealItemsAnalysis,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'workouts',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('workout_hr_samples', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'workouts',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('workout_route_points', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'workouts',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('workout_pauses', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'imported_sleep_sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('imported_sleep_stages', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'goals',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('goal_weeks', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'meals',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('meal_analyses', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'meal_analyses',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('meal_items', kind: UpdateKind.delete)],
    ),
  ]);
}
