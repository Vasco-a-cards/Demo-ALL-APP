// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calendar_database.dart';

// ignore_for_file: type=lint
class $LocalMedicationsTable extends LocalMedications
    with TableInfo<$LocalMedicationsTable, LocalMedicationData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalMedicationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _groupIdMeta =
      const VerificationMeta('groupId');
  @override
  late final GeneratedColumn<String> groupId = GeneratedColumn<String>(
      'group_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _frequencyJsonMeta =
      const VerificationMeta('frequencyJson');
  @override
  late final GeneratedColumn<String> frequencyJson = GeneratedColumn<String>(
      'frequency_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
      'is_active', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_active" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _startDateMeta =
      const VerificationMeta('startDate');
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
      'start_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _timeZoneMeta =
      const VerificationMeta('timeZone');
  @override
  late final GeneratedColumn<String> timeZone = GeneratedColumn<String>(
      'time_zone', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _occurrencesGeneratedUntilMeta =
      const VerificationMeta('occurrencesGeneratedUntil');
  @override
  late final GeneratedColumn<DateTime> occurrencesGeneratedUntil =
      GeneratedColumn<DateTime>(
          'occurrences_generated_until', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _endDateMeta =
      const VerificationMeta('endDate');
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
      'end_date', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _reminderMinutesBeforeMeta =
      const VerificationMeta('reminderMinutesBefore');
  @override
  late final GeneratedColumn<int> reminderMinutesBefore = GeneratedColumn<int>(
      'reminder_minutes_before', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(15));
  static const VerificationMeta _useAlarmMeta =
      const VerificationMeta('useAlarm');
  @override
  late final GeneratedColumn<bool> useAlarm = GeneratedColumn<bool>(
      'use_alarm', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("use_alarm" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _foodTimingMeta =
      const VerificationMeta('foodTiming');
  @override
  late final GeneratedColumn<String> foodTiming = GeneratedColumn<String>(
      'food_timing', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('anytime'));
  static const VerificationMeta _foodTimingNotesMeta =
      const VerificationMeta('foodTimingNotes');
  @override
  late final GeneratedColumn<String> foodTimingNotes = GeneratedColumn<String>(
      'food_timing_notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _lastSyncedAtMeta =
      const VerificationMeta('lastSyncedAt');
  @override
  late final GeneratedColumn<DateTime> lastSyncedAt = GeneratedColumn<DateTime>(
      'last_synced_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _isDirtyMeta =
      const VerificationMeta('isDirty');
  @override
  late final GeneratedColumn<bool> isDirty = GeneratedColumn<bool>(
      'is_dirty', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_dirty" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('synced'));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        type,
        groupId,
        frequencyJson,
        isActive,
        createdAt,
        startDate,
        timeZone,
        occurrencesGeneratedUntil,
        endDate,
        reminderMinutesBefore,
        useAlarm,
        foodTiming,
        foodTimingNotes,
        lastSyncedAt,
        isDirty,
        syncStatus
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_medications';
  @override
  VerificationContext validateIntegrity(
      Insertable<LocalMedicationData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('group_id')) {
      context.handle(_groupIdMeta,
          groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta));
    } else if (isInserting) {
      context.missing(_groupIdMeta);
    }
    if (data.containsKey('frequency_json')) {
      context.handle(
          _frequencyJsonMeta,
          frequencyJson.isAcceptableOrUnknown(
              data['frequency_json']!, _frequencyJsonMeta));
    } else if (isInserting) {
      context.missing(_frequencyJsonMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(_startDateMeta,
          startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta));
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('time_zone')) {
      context.handle(_timeZoneMeta,
          timeZone.isAcceptableOrUnknown(data['time_zone']!, _timeZoneMeta));
    } else if (isInserting) {
      context.missing(_timeZoneMeta);
    }
    if (data.containsKey('occurrences_generated_until')) {
      context.handle(
          _occurrencesGeneratedUntilMeta,
          occurrencesGeneratedUntil.isAcceptableOrUnknown(
              data['occurrences_generated_until']!,
              _occurrencesGeneratedUntilMeta));
    }
    if (data.containsKey('end_date')) {
      context.handle(_endDateMeta,
          endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta));
    }
    if (data.containsKey('reminder_minutes_before')) {
      context.handle(
          _reminderMinutesBeforeMeta,
          reminderMinutesBefore.isAcceptableOrUnknown(
              data['reminder_minutes_before']!, _reminderMinutesBeforeMeta));
    }
    if (data.containsKey('use_alarm')) {
      context.handle(_useAlarmMeta,
          useAlarm.isAcceptableOrUnknown(data['use_alarm']!, _useAlarmMeta));
    }
    if (data.containsKey('food_timing')) {
      context.handle(
          _foodTimingMeta,
          foodTiming.isAcceptableOrUnknown(
              data['food_timing']!, _foodTimingMeta));
    }
    if (data.containsKey('food_timing_notes')) {
      context.handle(
          _foodTimingNotesMeta,
          foodTimingNotes.isAcceptableOrUnknown(
              data['food_timing_notes']!, _foodTimingNotesMeta));
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
          _lastSyncedAtMeta,
          lastSyncedAt.isAcceptableOrUnknown(
              data['last_synced_at']!, _lastSyncedAtMeta));
    } else if (isInserting) {
      context.missing(_lastSyncedAtMeta);
    }
    if (data.containsKey('is_dirty')) {
      context.handle(_isDirtyMeta,
          isDirty.isAcceptableOrUnknown(data['is_dirty']!, _isDirtyMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalMedicationData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalMedicationData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      groupId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}group_id'])!,
      frequencyJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}frequency_json'])!,
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_active'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      startDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}start_date'])!,
      timeZone: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}time_zone'])!,
      occurrencesGeneratedUntil: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime,
          data['${effectivePrefix}occurrences_generated_until']),
      endDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}end_date']),
      reminderMinutesBefore: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}reminder_minutes_before'])!,
      useAlarm: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}use_alarm'])!,
      foodTiming: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}food_timing'])!,
      foodTimingNotes: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}food_timing_notes']),
      lastSyncedAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_synced_at'])!,
      isDirty: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_dirty'])!,
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
    );
  }

  @override
  $LocalMedicationsTable createAlias(String alias) {
    return $LocalMedicationsTable(attachedDatabase, alias);
  }
}

class LocalMedicationData extends DataClass
    implements Insertable<LocalMedicationData> {
  final String id;
  final String name;
  final String type;
  final String groupId;
  final String frequencyJson;
  final bool isActive;
  final DateTime createdAt;
  final DateTime startDate;
  final String timeZone;
  final DateTime? occurrencesGeneratedUntil;
  final DateTime? endDate;
  final int reminderMinutesBefore;
  final bool useAlarm;
  final String foodTiming;
  final String? foodTimingNotes;
  final DateTime lastSyncedAt;
  final bool isDirty;
  final String syncStatus;
  const LocalMedicationData(
      {required this.id,
      required this.name,
      required this.type,
      required this.groupId,
      required this.frequencyJson,
      required this.isActive,
      required this.createdAt,
      required this.startDate,
      required this.timeZone,
      this.occurrencesGeneratedUntil,
      this.endDate,
      required this.reminderMinutesBefore,
      required this.useAlarm,
      required this.foodTiming,
      this.foodTimingNotes,
      required this.lastSyncedAt,
      required this.isDirty,
      required this.syncStatus});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['type'] = Variable<String>(type);
    map['group_id'] = Variable<String>(groupId);
    map['frequency_json'] = Variable<String>(frequencyJson);
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['start_date'] = Variable<DateTime>(startDate);
    map['time_zone'] = Variable<String>(timeZone);
    if (!nullToAbsent || occurrencesGeneratedUntil != null) {
      map['occurrences_generated_until'] =
          Variable<DateTime>(occurrencesGeneratedUntil);
    }
    if (!nullToAbsent || endDate != null) {
      map['end_date'] = Variable<DateTime>(endDate);
    }
    map['reminder_minutes_before'] = Variable<int>(reminderMinutesBefore);
    map['use_alarm'] = Variable<bool>(useAlarm);
    map['food_timing'] = Variable<String>(foodTiming);
    if (!nullToAbsent || foodTimingNotes != null) {
      map['food_timing_notes'] = Variable<String>(foodTimingNotes);
    }
    map['last_synced_at'] = Variable<DateTime>(lastSyncedAt);
    map['is_dirty'] = Variable<bool>(isDirty);
    map['sync_status'] = Variable<String>(syncStatus);
    return map;
  }

  LocalMedicationsCompanion toCompanion(bool nullToAbsent) {
    return LocalMedicationsCompanion(
      id: Value(id),
      name: Value(name),
      type: Value(type),
      groupId: Value(groupId),
      frequencyJson: Value(frequencyJson),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      startDate: Value(startDate),
      timeZone: Value(timeZone),
      occurrencesGeneratedUntil:
          occurrencesGeneratedUntil == null && nullToAbsent
              ? const Value.absent()
              : Value(occurrencesGeneratedUntil),
      endDate: endDate == null && nullToAbsent
          ? const Value.absent()
          : Value(endDate),
      reminderMinutesBefore: Value(reminderMinutesBefore),
      useAlarm: Value(useAlarm),
      foodTiming: Value(foodTiming),
      foodTimingNotes: foodTimingNotes == null && nullToAbsent
          ? const Value.absent()
          : Value(foodTimingNotes),
      lastSyncedAt: Value(lastSyncedAt),
      isDirty: Value(isDirty),
      syncStatus: Value(syncStatus),
    );
  }

  factory LocalMedicationData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalMedicationData(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      type: serializer.fromJson<String>(json['type']),
      groupId: serializer.fromJson<String>(json['groupId']),
      frequencyJson: serializer.fromJson<String>(json['frequencyJson']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      timeZone: serializer.fromJson<String>(json['timeZone']),
      occurrencesGeneratedUntil:
          serializer.fromJson<DateTime?>(json['occurrencesGeneratedUntil']),
      endDate: serializer.fromJson<DateTime?>(json['endDate']),
      reminderMinutesBefore:
          serializer.fromJson<int>(json['reminderMinutesBefore']),
      useAlarm: serializer.fromJson<bool>(json['useAlarm']),
      foodTiming: serializer.fromJson<String>(json['foodTiming']),
      foodTimingNotes: serializer.fromJson<String?>(json['foodTimingNotes']),
      lastSyncedAt: serializer.fromJson<DateTime>(json['lastSyncedAt']),
      isDirty: serializer.fromJson<bool>(json['isDirty']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<String>(type),
      'groupId': serializer.toJson<String>(groupId),
      'frequencyJson': serializer.toJson<String>(frequencyJson),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'startDate': serializer.toJson<DateTime>(startDate),
      'timeZone': serializer.toJson<String>(timeZone),
      'occurrencesGeneratedUntil':
          serializer.toJson<DateTime?>(occurrencesGeneratedUntil),
      'endDate': serializer.toJson<DateTime?>(endDate),
      'reminderMinutesBefore': serializer.toJson<int>(reminderMinutesBefore),
      'useAlarm': serializer.toJson<bool>(useAlarm),
      'foodTiming': serializer.toJson<String>(foodTiming),
      'foodTimingNotes': serializer.toJson<String?>(foodTimingNotes),
      'lastSyncedAt': serializer.toJson<DateTime>(lastSyncedAt),
      'isDirty': serializer.toJson<bool>(isDirty),
      'syncStatus': serializer.toJson<String>(syncStatus),
    };
  }

  LocalMedicationData copyWith(
          {String? id,
          String? name,
          String? type,
          String? groupId,
          String? frequencyJson,
          bool? isActive,
          DateTime? createdAt,
          DateTime? startDate,
          String? timeZone,
          Value<DateTime?> occurrencesGeneratedUntil = const Value.absent(),
          Value<DateTime?> endDate = const Value.absent(),
          int? reminderMinutesBefore,
          bool? useAlarm,
          String? foodTiming,
          Value<String?> foodTimingNotes = const Value.absent(),
          DateTime? lastSyncedAt,
          bool? isDirty,
          String? syncStatus}) =>
      LocalMedicationData(
        id: id ?? this.id,
        name: name ?? this.name,
        type: type ?? this.type,
        groupId: groupId ?? this.groupId,
        frequencyJson: frequencyJson ?? this.frequencyJson,
        isActive: isActive ?? this.isActive,
        createdAt: createdAt ?? this.createdAt,
        startDate: startDate ?? this.startDate,
        timeZone: timeZone ?? this.timeZone,
        occurrencesGeneratedUntil: occurrencesGeneratedUntil.present
            ? occurrencesGeneratedUntil.value
            : this.occurrencesGeneratedUntil,
        endDate: endDate.present ? endDate.value : this.endDate,
        reminderMinutesBefore:
            reminderMinutesBefore ?? this.reminderMinutesBefore,
        useAlarm: useAlarm ?? this.useAlarm,
        foodTiming: foodTiming ?? this.foodTiming,
        foodTimingNotes: foodTimingNotes.present
            ? foodTimingNotes.value
            : this.foodTimingNotes,
        lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
        isDirty: isDirty ?? this.isDirty,
        syncStatus: syncStatus ?? this.syncStatus,
      );
  LocalMedicationData copyWithCompanion(LocalMedicationsCompanion data) {
    return LocalMedicationData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      frequencyJson: data.frequencyJson.present
          ? data.frequencyJson.value
          : this.frequencyJson,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      timeZone: data.timeZone.present ? data.timeZone.value : this.timeZone,
      occurrencesGeneratedUntil: data.occurrencesGeneratedUntil.present
          ? data.occurrencesGeneratedUntil.value
          : this.occurrencesGeneratedUntil,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      reminderMinutesBefore: data.reminderMinutesBefore.present
          ? data.reminderMinutesBefore.value
          : this.reminderMinutesBefore,
      useAlarm: data.useAlarm.present ? data.useAlarm.value : this.useAlarm,
      foodTiming:
          data.foodTiming.present ? data.foodTiming.value : this.foodTiming,
      foodTimingNotes: data.foodTimingNotes.present
          ? data.foodTimingNotes.value
          : this.foodTimingNotes,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
      isDirty: data.isDirty.present ? data.isDirty.value : this.isDirty,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalMedicationData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('groupId: $groupId, ')
          ..write('frequencyJson: $frequencyJson, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('startDate: $startDate, ')
          ..write('timeZone: $timeZone, ')
          ..write('occurrencesGeneratedUntil: $occurrencesGeneratedUntil, ')
          ..write('endDate: $endDate, ')
          ..write('reminderMinutesBefore: $reminderMinutesBefore, ')
          ..write('useAlarm: $useAlarm, ')
          ..write('foodTiming: $foodTiming, ')
          ..write('foodTimingNotes: $foodTimingNotes, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('isDirty: $isDirty, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      name,
      type,
      groupId,
      frequencyJson,
      isActive,
      createdAt,
      startDate,
      timeZone,
      occurrencesGeneratedUntil,
      endDate,
      reminderMinutesBefore,
      useAlarm,
      foodTiming,
      foodTimingNotes,
      lastSyncedAt,
      isDirty,
      syncStatus);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalMedicationData &&
          other.id == this.id &&
          other.name == this.name &&
          other.type == this.type &&
          other.groupId == this.groupId &&
          other.frequencyJson == this.frequencyJson &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.startDate == this.startDate &&
          other.timeZone == this.timeZone &&
          other.occurrencesGeneratedUntil == this.occurrencesGeneratedUntil &&
          other.endDate == this.endDate &&
          other.reminderMinutesBefore == this.reminderMinutesBefore &&
          other.useAlarm == this.useAlarm &&
          other.foodTiming == this.foodTiming &&
          other.foodTimingNotes == this.foodTimingNotes &&
          other.lastSyncedAt == this.lastSyncedAt &&
          other.isDirty == this.isDirty &&
          other.syncStatus == this.syncStatus);
}

class LocalMedicationsCompanion extends UpdateCompanion<LocalMedicationData> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> type;
  final Value<String> groupId;
  final Value<String> frequencyJson;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  final Value<DateTime> startDate;
  final Value<String> timeZone;
  final Value<DateTime?> occurrencesGeneratedUntil;
  final Value<DateTime?> endDate;
  final Value<int> reminderMinutesBefore;
  final Value<bool> useAlarm;
  final Value<String> foodTiming;
  final Value<String?> foodTimingNotes;
  final Value<DateTime> lastSyncedAt;
  final Value<bool> isDirty;
  final Value<String> syncStatus;
  final Value<int> rowid;
  const LocalMedicationsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.groupId = const Value.absent(),
    this.frequencyJson = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.startDate = const Value.absent(),
    this.timeZone = const Value.absent(),
    this.occurrencesGeneratedUntil = const Value.absent(),
    this.endDate = const Value.absent(),
    this.reminderMinutesBefore = const Value.absent(),
    this.useAlarm = const Value.absent(),
    this.foodTiming = const Value.absent(),
    this.foodTimingNotes = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.isDirty = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalMedicationsCompanion.insert({
    required String id,
    required String name,
    required String type,
    required String groupId,
    required String frequencyJson,
    this.isActive = const Value.absent(),
    required DateTime createdAt,
    required DateTime startDate,
    required String timeZone,
    this.occurrencesGeneratedUntil = const Value.absent(),
    this.endDate = const Value.absent(),
    this.reminderMinutesBefore = const Value.absent(),
    this.useAlarm = const Value.absent(),
    this.foodTiming = const Value.absent(),
    this.foodTimingNotes = const Value.absent(),
    required DateTime lastSyncedAt,
    this.isDirty = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        type = Value(type),
        groupId = Value(groupId),
        frequencyJson = Value(frequencyJson),
        createdAt = Value(createdAt),
        startDate = Value(startDate),
        timeZone = Value(timeZone),
        lastSyncedAt = Value(lastSyncedAt);
  static Insertable<LocalMedicationData> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? type,
    Expression<String>? groupId,
    Expression<String>? frequencyJson,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? startDate,
    Expression<String>? timeZone,
    Expression<DateTime>? occurrencesGeneratedUntil,
    Expression<DateTime>? endDate,
    Expression<int>? reminderMinutesBefore,
    Expression<bool>? useAlarm,
    Expression<String>? foodTiming,
    Expression<String>? foodTimingNotes,
    Expression<DateTime>? lastSyncedAt,
    Expression<bool>? isDirty,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (groupId != null) 'group_id': groupId,
      if (frequencyJson != null) 'frequency_json': frequencyJson,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (startDate != null) 'start_date': startDate,
      if (timeZone != null) 'time_zone': timeZone,
      if (occurrencesGeneratedUntil != null)
        'occurrences_generated_until': occurrencesGeneratedUntil,
      if (endDate != null) 'end_date': endDate,
      if (reminderMinutesBefore != null)
        'reminder_minutes_before': reminderMinutesBefore,
      if (useAlarm != null) 'use_alarm': useAlarm,
      if (foodTiming != null) 'food_timing': foodTiming,
      if (foodTimingNotes != null) 'food_timing_notes': foodTimingNotes,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (isDirty != null) 'is_dirty': isDirty,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalMedicationsCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<String>? type,
      Value<String>? groupId,
      Value<String>? frequencyJson,
      Value<bool>? isActive,
      Value<DateTime>? createdAt,
      Value<DateTime>? startDate,
      Value<String>? timeZone,
      Value<DateTime?>? occurrencesGeneratedUntil,
      Value<DateTime?>? endDate,
      Value<int>? reminderMinutesBefore,
      Value<bool>? useAlarm,
      Value<String>? foodTiming,
      Value<String?>? foodTimingNotes,
      Value<DateTime>? lastSyncedAt,
      Value<bool>? isDirty,
      Value<String>? syncStatus,
      Value<int>? rowid}) {
    return LocalMedicationsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      groupId: groupId ?? this.groupId,
      frequencyJson: frequencyJson ?? this.frequencyJson,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      startDate: startDate ?? this.startDate,
      timeZone: timeZone ?? this.timeZone,
      occurrencesGeneratedUntil:
          occurrencesGeneratedUntil ?? this.occurrencesGeneratedUntil,
      endDate: endDate ?? this.endDate,
      reminderMinutesBefore:
          reminderMinutesBefore ?? this.reminderMinutesBefore,
      useAlarm: useAlarm ?? this.useAlarm,
      foodTiming: foodTiming ?? this.foodTiming,
      foodTimingNotes: foodTimingNotes ?? this.foodTimingNotes,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      isDirty: isDirty ?? this.isDirty,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (groupId.present) {
      map['group_id'] = Variable<String>(groupId.value);
    }
    if (frequencyJson.present) {
      map['frequency_json'] = Variable<String>(frequencyJson.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (timeZone.present) {
      map['time_zone'] = Variable<String>(timeZone.value);
    }
    if (occurrencesGeneratedUntil.present) {
      map['occurrences_generated_until'] =
          Variable<DateTime>(occurrencesGeneratedUntil.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (reminderMinutesBefore.present) {
      map['reminder_minutes_before'] =
          Variable<int>(reminderMinutesBefore.value);
    }
    if (useAlarm.present) {
      map['use_alarm'] = Variable<bool>(useAlarm.value);
    }
    if (foodTiming.present) {
      map['food_timing'] = Variable<String>(foodTiming.value);
    }
    if (foodTimingNotes.present) {
      map['food_timing_notes'] = Variable<String>(foodTimingNotes.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt.value);
    }
    if (isDirty.present) {
      map['is_dirty'] = Variable<bool>(isDirty.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalMedicationsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('groupId: $groupId, ')
          ..write('frequencyJson: $frequencyJson, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('startDate: $startDate, ')
          ..write('timeZone: $timeZone, ')
          ..write('occurrencesGeneratedUntil: $occurrencesGeneratedUntil, ')
          ..write('endDate: $endDate, ')
          ..write('reminderMinutesBefore: $reminderMinutesBefore, ')
          ..write('useAlarm: $useAlarm, ')
          ..write('foodTiming: $foodTiming, ')
          ..write('foodTimingNotes: $foodTimingNotes, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('isDirty: $isDirty, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalMedicationOccurrencesTable extends LocalMedicationOccurrences
    with
        TableInfo<$LocalMedicationOccurrencesTable,
            LocalMedicationOccurrenceData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalMedicationOccurrencesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _medicationIdMeta =
      const VerificationMeta('medicationId');
  @override
  late final GeneratedColumn<String> medicationId = GeneratedColumn<String>(
      'medication_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _groupIdMeta =
      const VerificationMeta('groupId');
  @override
  late final GeneratedColumn<String> groupId = GeneratedColumn<String>(
      'group_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _medicationNameMeta =
      const VerificationMeta('medicationName');
  @override
  late final GeneratedColumn<String> medicationName = GeneratedColumn<String>(
      'medication_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _medicationTypeMeta =
      const VerificationMeta('medicationType');
  @override
  late final GeneratedColumn<String> medicationType = GeneratedColumn<String>(
      'medication_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _scheduledTimeMeta =
      const VerificationMeta('scheduledTime');
  @override
  late final GeneratedColumn<DateTime> scheduledTime =
      GeneratedColumn<DateTime>('scheduled_time', aliasedName, false,
          type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _quantityMeta =
      const VerificationMeta('quantity');
  @override
  late final GeneratedColumn<double> quantity = GeneratedColumn<double>(
      'quantity', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('scheduled'));
  static const VerificationMeta _foodTimingMeta =
      const VerificationMeta('foodTiming');
  @override
  late final GeneratedColumn<String> foodTiming = GeneratedColumn<String>(
      'food_timing', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('anytime'));
  static const VerificationMeta _foodTimingNotesMeta =
      const VerificationMeta('foodTimingNotes');
  @override
  late final GeneratedColumn<String> foodTimingNotes = GeneratedColumn<String>(
      'food_timing_notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _confirmationsJsonMeta =
      const VerificationMeta('confirmationsJson');
  @override
  late final GeneratedColumn<String> confirmationsJson =
      GeneratedColumn<String>('confirmations_json', aliasedName, false,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultValue: const Constant('[]'));
  static const VerificationMeta _cancellationJsonMeta =
      const VerificationMeta('cancellationJson');
  @override
  late final GeneratedColumn<String> cancellationJson = GeneratedColumn<String>(
      'cancellation_json', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _rescheduleJsonMeta =
      const VerificationMeta('rescheduleJson');
  @override
  late final GeneratedColumn<String> rescheduleJson = GeneratedColumn<String>(
      'reschedule_json', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _confirmedAtMeta =
      const VerificationMeta('confirmedAt');
  @override
  late final GeneratedColumn<DateTime> confirmedAt = GeneratedColumn<DateTime>(
      'confirmed_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _takenAtMeta =
      const VerificationMeta('takenAt');
  @override
  late final GeneratedColumn<DateTime> takenAt = GeneratedColumn<DateTime>(
      'taken_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _lastSyncedAtMeta =
      const VerificationMeta('lastSyncedAt');
  @override
  late final GeneratedColumn<DateTime> lastSyncedAt = GeneratedColumn<DateTime>(
      'last_synced_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _isDirtyMeta =
      const VerificationMeta('isDirty');
  @override
  late final GeneratedColumn<bool> isDirty = GeneratedColumn<bool>(
      'is_dirty', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_dirty" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('synced'));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        medicationId,
        groupId,
        medicationName,
        medicationType,
        scheduledTime,
        quantity,
        status,
        foodTiming,
        foodTimingNotes,
        confirmationsJson,
        cancellationJson,
        rescheduleJson,
        confirmedAt,
        takenAt,
        lastSyncedAt,
        isDirty,
        syncStatus
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_medication_occurrences';
  @override
  VerificationContext validateIntegrity(
      Insertable<LocalMedicationOccurrenceData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('medication_id')) {
      context.handle(
          _medicationIdMeta,
          medicationId.isAcceptableOrUnknown(
              data['medication_id']!, _medicationIdMeta));
    } else if (isInserting) {
      context.missing(_medicationIdMeta);
    }
    if (data.containsKey('group_id')) {
      context.handle(_groupIdMeta,
          groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta));
    } else if (isInserting) {
      context.missing(_groupIdMeta);
    }
    if (data.containsKey('medication_name')) {
      context.handle(
          _medicationNameMeta,
          medicationName.isAcceptableOrUnknown(
              data['medication_name']!, _medicationNameMeta));
    } else if (isInserting) {
      context.missing(_medicationNameMeta);
    }
    if (data.containsKey('medication_type')) {
      context.handle(
          _medicationTypeMeta,
          medicationType.isAcceptableOrUnknown(
              data['medication_type']!, _medicationTypeMeta));
    } else if (isInserting) {
      context.missing(_medicationTypeMeta);
    }
    if (data.containsKey('scheduled_time')) {
      context.handle(
          _scheduledTimeMeta,
          scheduledTime.isAcceptableOrUnknown(
              data['scheduled_time']!, _scheduledTimeMeta));
    } else if (isInserting) {
      context.missing(_scheduledTimeMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(_quantityMeta,
          quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta));
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('food_timing')) {
      context.handle(
          _foodTimingMeta,
          foodTiming.isAcceptableOrUnknown(
              data['food_timing']!, _foodTimingMeta));
    }
    if (data.containsKey('food_timing_notes')) {
      context.handle(
          _foodTimingNotesMeta,
          foodTimingNotes.isAcceptableOrUnknown(
              data['food_timing_notes']!, _foodTimingNotesMeta));
    }
    if (data.containsKey('confirmations_json')) {
      context.handle(
          _confirmationsJsonMeta,
          confirmationsJson.isAcceptableOrUnknown(
              data['confirmations_json']!, _confirmationsJsonMeta));
    }
    if (data.containsKey('cancellation_json')) {
      context.handle(
          _cancellationJsonMeta,
          cancellationJson.isAcceptableOrUnknown(
              data['cancellation_json']!, _cancellationJsonMeta));
    }
    if (data.containsKey('reschedule_json')) {
      context.handle(
          _rescheduleJsonMeta,
          rescheduleJson.isAcceptableOrUnknown(
              data['reschedule_json']!, _rescheduleJsonMeta));
    }
    if (data.containsKey('confirmed_at')) {
      context.handle(
          _confirmedAtMeta,
          confirmedAt.isAcceptableOrUnknown(
              data['confirmed_at']!, _confirmedAtMeta));
    }
    if (data.containsKey('taken_at')) {
      context.handle(_takenAtMeta,
          takenAt.isAcceptableOrUnknown(data['taken_at']!, _takenAtMeta));
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
          _lastSyncedAtMeta,
          lastSyncedAt.isAcceptableOrUnknown(
              data['last_synced_at']!, _lastSyncedAtMeta));
    } else if (isInserting) {
      context.missing(_lastSyncedAtMeta);
    }
    if (data.containsKey('is_dirty')) {
      context.handle(_isDirtyMeta,
          isDirty.isAcceptableOrUnknown(data['is_dirty']!, _isDirtyMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalMedicationOccurrenceData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalMedicationOccurrenceData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      medicationId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}medication_id'])!,
      groupId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}group_id'])!,
      medicationName: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}medication_name'])!,
      medicationType: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}medication_type'])!,
      scheduledTime: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}scheduled_time'])!,
      quantity: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}quantity'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      foodTiming: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}food_timing'])!,
      foodTimingNotes: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}food_timing_notes']),
      confirmationsJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}confirmations_json'])!,
      cancellationJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}cancellation_json']),
      rescheduleJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}reschedule_json']),
      confirmedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}confirmed_at']),
      takenAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}taken_at']),
      lastSyncedAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_synced_at'])!,
      isDirty: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_dirty'])!,
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
    );
  }

  @override
  $LocalMedicationOccurrencesTable createAlias(String alias) {
    return $LocalMedicationOccurrencesTable(attachedDatabase, alias);
  }
}

class LocalMedicationOccurrenceData extends DataClass
    implements Insertable<LocalMedicationOccurrenceData> {
  final String id;
  final String medicationId;
  final String groupId;
  final String medicationName;
  final String medicationType;
  final DateTime scheduledTime;
  final double quantity;
  final String status;
  final String foodTiming;
  final String? foodTimingNotes;
  final String confirmationsJson;
  final String? cancellationJson;
  final String? rescheduleJson;
  final DateTime? confirmedAt;
  final DateTime? takenAt;
  final DateTime lastSyncedAt;
  final bool isDirty;
  final String syncStatus;
  const LocalMedicationOccurrenceData(
      {required this.id,
      required this.medicationId,
      required this.groupId,
      required this.medicationName,
      required this.medicationType,
      required this.scheduledTime,
      required this.quantity,
      required this.status,
      required this.foodTiming,
      this.foodTimingNotes,
      required this.confirmationsJson,
      this.cancellationJson,
      this.rescheduleJson,
      this.confirmedAt,
      this.takenAt,
      required this.lastSyncedAt,
      required this.isDirty,
      required this.syncStatus});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['medication_id'] = Variable<String>(medicationId);
    map['group_id'] = Variable<String>(groupId);
    map['medication_name'] = Variable<String>(medicationName);
    map['medication_type'] = Variable<String>(medicationType);
    map['scheduled_time'] = Variable<DateTime>(scheduledTime);
    map['quantity'] = Variable<double>(quantity);
    map['status'] = Variable<String>(status);
    map['food_timing'] = Variable<String>(foodTiming);
    if (!nullToAbsent || foodTimingNotes != null) {
      map['food_timing_notes'] = Variable<String>(foodTimingNotes);
    }
    map['confirmations_json'] = Variable<String>(confirmationsJson);
    if (!nullToAbsent || cancellationJson != null) {
      map['cancellation_json'] = Variable<String>(cancellationJson);
    }
    if (!nullToAbsent || rescheduleJson != null) {
      map['reschedule_json'] = Variable<String>(rescheduleJson);
    }
    if (!nullToAbsent || confirmedAt != null) {
      map['confirmed_at'] = Variable<DateTime>(confirmedAt);
    }
    if (!nullToAbsent || takenAt != null) {
      map['taken_at'] = Variable<DateTime>(takenAt);
    }
    map['last_synced_at'] = Variable<DateTime>(lastSyncedAt);
    map['is_dirty'] = Variable<bool>(isDirty);
    map['sync_status'] = Variable<String>(syncStatus);
    return map;
  }

  LocalMedicationOccurrencesCompanion toCompanion(bool nullToAbsent) {
    return LocalMedicationOccurrencesCompanion(
      id: Value(id),
      medicationId: Value(medicationId),
      groupId: Value(groupId),
      medicationName: Value(medicationName),
      medicationType: Value(medicationType),
      scheduledTime: Value(scheduledTime),
      quantity: Value(quantity),
      status: Value(status),
      foodTiming: Value(foodTiming),
      foodTimingNotes: foodTimingNotes == null && nullToAbsent
          ? const Value.absent()
          : Value(foodTimingNotes),
      confirmationsJson: Value(confirmationsJson),
      cancellationJson: cancellationJson == null && nullToAbsent
          ? const Value.absent()
          : Value(cancellationJson),
      rescheduleJson: rescheduleJson == null && nullToAbsent
          ? const Value.absent()
          : Value(rescheduleJson),
      confirmedAt: confirmedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(confirmedAt),
      takenAt: takenAt == null && nullToAbsent
          ? const Value.absent()
          : Value(takenAt),
      lastSyncedAt: Value(lastSyncedAt),
      isDirty: Value(isDirty),
      syncStatus: Value(syncStatus),
    );
  }

  factory LocalMedicationOccurrenceData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalMedicationOccurrenceData(
      id: serializer.fromJson<String>(json['id']),
      medicationId: serializer.fromJson<String>(json['medicationId']),
      groupId: serializer.fromJson<String>(json['groupId']),
      medicationName: serializer.fromJson<String>(json['medicationName']),
      medicationType: serializer.fromJson<String>(json['medicationType']),
      scheduledTime: serializer.fromJson<DateTime>(json['scheduledTime']),
      quantity: serializer.fromJson<double>(json['quantity']),
      status: serializer.fromJson<String>(json['status']),
      foodTiming: serializer.fromJson<String>(json['foodTiming']),
      foodTimingNotes: serializer.fromJson<String?>(json['foodTimingNotes']),
      confirmationsJson: serializer.fromJson<String>(json['confirmationsJson']),
      cancellationJson: serializer.fromJson<String?>(json['cancellationJson']),
      rescheduleJson: serializer.fromJson<String?>(json['rescheduleJson']),
      confirmedAt: serializer.fromJson<DateTime?>(json['confirmedAt']),
      takenAt: serializer.fromJson<DateTime?>(json['takenAt']),
      lastSyncedAt: serializer.fromJson<DateTime>(json['lastSyncedAt']),
      isDirty: serializer.fromJson<bool>(json['isDirty']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'medicationId': serializer.toJson<String>(medicationId),
      'groupId': serializer.toJson<String>(groupId),
      'medicationName': serializer.toJson<String>(medicationName),
      'medicationType': serializer.toJson<String>(medicationType),
      'scheduledTime': serializer.toJson<DateTime>(scheduledTime),
      'quantity': serializer.toJson<double>(quantity),
      'status': serializer.toJson<String>(status),
      'foodTiming': serializer.toJson<String>(foodTiming),
      'foodTimingNotes': serializer.toJson<String?>(foodTimingNotes),
      'confirmationsJson': serializer.toJson<String>(confirmationsJson),
      'cancellationJson': serializer.toJson<String?>(cancellationJson),
      'rescheduleJson': serializer.toJson<String?>(rescheduleJson),
      'confirmedAt': serializer.toJson<DateTime?>(confirmedAt),
      'takenAt': serializer.toJson<DateTime?>(takenAt),
      'lastSyncedAt': serializer.toJson<DateTime>(lastSyncedAt),
      'isDirty': serializer.toJson<bool>(isDirty),
      'syncStatus': serializer.toJson<String>(syncStatus),
    };
  }

  LocalMedicationOccurrenceData copyWith(
          {String? id,
          String? medicationId,
          String? groupId,
          String? medicationName,
          String? medicationType,
          DateTime? scheduledTime,
          double? quantity,
          String? status,
          String? foodTiming,
          Value<String?> foodTimingNotes = const Value.absent(),
          String? confirmationsJson,
          Value<String?> cancellationJson = const Value.absent(),
          Value<String?> rescheduleJson = const Value.absent(),
          Value<DateTime?> confirmedAt = const Value.absent(),
          Value<DateTime?> takenAt = const Value.absent(),
          DateTime? lastSyncedAt,
          bool? isDirty,
          String? syncStatus}) =>
      LocalMedicationOccurrenceData(
        id: id ?? this.id,
        medicationId: medicationId ?? this.medicationId,
        groupId: groupId ?? this.groupId,
        medicationName: medicationName ?? this.medicationName,
        medicationType: medicationType ?? this.medicationType,
        scheduledTime: scheduledTime ?? this.scheduledTime,
        quantity: quantity ?? this.quantity,
        status: status ?? this.status,
        foodTiming: foodTiming ?? this.foodTiming,
        foodTimingNotes: foodTimingNotes.present
            ? foodTimingNotes.value
            : this.foodTimingNotes,
        confirmationsJson: confirmationsJson ?? this.confirmationsJson,
        cancellationJson: cancellationJson.present
            ? cancellationJson.value
            : this.cancellationJson,
        rescheduleJson:
            rescheduleJson.present ? rescheduleJson.value : this.rescheduleJson,
        confirmedAt: confirmedAt.present ? confirmedAt.value : this.confirmedAt,
        takenAt: takenAt.present ? takenAt.value : this.takenAt,
        lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
        isDirty: isDirty ?? this.isDirty,
        syncStatus: syncStatus ?? this.syncStatus,
      );
  LocalMedicationOccurrenceData copyWithCompanion(
      LocalMedicationOccurrencesCompanion data) {
    return LocalMedicationOccurrenceData(
      id: data.id.present ? data.id.value : this.id,
      medicationId: data.medicationId.present
          ? data.medicationId.value
          : this.medicationId,
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      medicationName: data.medicationName.present
          ? data.medicationName.value
          : this.medicationName,
      medicationType: data.medicationType.present
          ? data.medicationType.value
          : this.medicationType,
      scheduledTime: data.scheduledTime.present
          ? data.scheduledTime.value
          : this.scheduledTime,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      status: data.status.present ? data.status.value : this.status,
      foodTiming:
          data.foodTiming.present ? data.foodTiming.value : this.foodTiming,
      foodTimingNotes: data.foodTimingNotes.present
          ? data.foodTimingNotes.value
          : this.foodTimingNotes,
      confirmationsJson: data.confirmationsJson.present
          ? data.confirmationsJson.value
          : this.confirmationsJson,
      cancellationJson: data.cancellationJson.present
          ? data.cancellationJson.value
          : this.cancellationJson,
      rescheduleJson: data.rescheduleJson.present
          ? data.rescheduleJson.value
          : this.rescheduleJson,
      confirmedAt:
          data.confirmedAt.present ? data.confirmedAt.value : this.confirmedAt,
      takenAt: data.takenAt.present ? data.takenAt.value : this.takenAt,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
      isDirty: data.isDirty.present ? data.isDirty.value : this.isDirty,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalMedicationOccurrenceData(')
          ..write('id: $id, ')
          ..write('medicationId: $medicationId, ')
          ..write('groupId: $groupId, ')
          ..write('medicationName: $medicationName, ')
          ..write('medicationType: $medicationType, ')
          ..write('scheduledTime: $scheduledTime, ')
          ..write('quantity: $quantity, ')
          ..write('status: $status, ')
          ..write('foodTiming: $foodTiming, ')
          ..write('foodTimingNotes: $foodTimingNotes, ')
          ..write('confirmationsJson: $confirmationsJson, ')
          ..write('cancellationJson: $cancellationJson, ')
          ..write('rescheduleJson: $rescheduleJson, ')
          ..write('confirmedAt: $confirmedAt, ')
          ..write('takenAt: $takenAt, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('isDirty: $isDirty, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      medicationId,
      groupId,
      medicationName,
      medicationType,
      scheduledTime,
      quantity,
      status,
      foodTiming,
      foodTimingNotes,
      confirmationsJson,
      cancellationJson,
      rescheduleJson,
      confirmedAt,
      takenAt,
      lastSyncedAt,
      isDirty,
      syncStatus);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalMedicationOccurrenceData &&
          other.id == this.id &&
          other.medicationId == this.medicationId &&
          other.groupId == this.groupId &&
          other.medicationName == this.medicationName &&
          other.medicationType == this.medicationType &&
          other.scheduledTime == this.scheduledTime &&
          other.quantity == this.quantity &&
          other.status == this.status &&
          other.foodTiming == this.foodTiming &&
          other.foodTimingNotes == this.foodTimingNotes &&
          other.confirmationsJson == this.confirmationsJson &&
          other.cancellationJson == this.cancellationJson &&
          other.rescheduleJson == this.rescheduleJson &&
          other.confirmedAt == this.confirmedAt &&
          other.takenAt == this.takenAt &&
          other.lastSyncedAt == this.lastSyncedAt &&
          other.isDirty == this.isDirty &&
          other.syncStatus == this.syncStatus);
}

class LocalMedicationOccurrencesCompanion
    extends UpdateCompanion<LocalMedicationOccurrenceData> {
  final Value<String> id;
  final Value<String> medicationId;
  final Value<String> groupId;
  final Value<String> medicationName;
  final Value<String> medicationType;
  final Value<DateTime> scheduledTime;
  final Value<double> quantity;
  final Value<String> status;
  final Value<String> foodTiming;
  final Value<String?> foodTimingNotes;
  final Value<String> confirmationsJson;
  final Value<String?> cancellationJson;
  final Value<String?> rescheduleJson;
  final Value<DateTime?> confirmedAt;
  final Value<DateTime?> takenAt;
  final Value<DateTime> lastSyncedAt;
  final Value<bool> isDirty;
  final Value<String> syncStatus;
  final Value<int> rowid;
  const LocalMedicationOccurrencesCompanion({
    this.id = const Value.absent(),
    this.medicationId = const Value.absent(),
    this.groupId = const Value.absent(),
    this.medicationName = const Value.absent(),
    this.medicationType = const Value.absent(),
    this.scheduledTime = const Value.absent(),
    this.quantity = const Value.absent(),
    this.status = const Value.absent(),
    this.foodTiming = const Value.absent(),
    this.foodTimingNotes = const Value.absent(),
    this.confirmationsJson = const Value.absent(),
    this.cancellationJson = const Value.absent(),
    this.rescheduleJson = const Value.absent(),
    this.confirmedAt = const Value.absent(),
    this.takenAt = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.isDirty = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalMedicationOccurrencesCompanion.insert({
    required String id,
    required String medicationId,
    required String groupId,
    required String medicationName,
    required String medicationType,
    required DateTime scheduledTime,
    required double quantity,
    this.status = const Value.absent(),
    this.foodTiming = const Value.absent(),
    this.foodTimingNotes = const Value.absent(),
    this.confirmationsJson = const Value.absent(),
    this.cancellationJson = const Value.absent(),
    this.rescheduleJson = const Value.absent(),
    this.confirmedAt = const Value.absent(),
    this.takenAt = const Value.absent(),
    required DateTime lastSyncedAt,
    this.isDirty = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        medicationId = Value(medicationId),
        groupId = Value(groupId),
        medicationName = Value(medicationName),
        medicationType = Value(medicationType),
        scheduledTime = Value(scheduledTime),
        quantity = Value(quantity),
        lastSyncedAt = Value(lastSyncedAt);
  static Insertable<LocalMedicationOccurrenceData> custom({
    Expression<String>? id,
    Expression<String>? medicationId,
    Expression<String>? groupId,
    Expression<String>? medicationName,
    Expression<String>? medicationType,
    Expression<DateTime>? scheduledTime,
    Expression<double>? quantity,
    Expression<String>? status,
    Expression<String>? foodTiming,
    Expression<String>? foodTimingNotes,
    Expression<String>? confirmationsJson,
    Expression<String>? cancellationJson,
    Expression<String>? rescheduleJson,
    Expression<DateTime>? confirmedAt,
    Expression<DateTime>? takenAt,
    Expression<DateTime>? lastSyncedAt,
    Expression<bool>? isDirty,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (medicationId != null) 'medication_id': medicationId,
      if (groupId != null) 'group_id': groupId,
      if (medicationName != null) 'medication_name': medicationName,
      if (medicationType != null) 'medication_type': medicationType,
      if (scheduledTime != null) 'scheduled_time': scheduledTime,
      if (quantity != null) 'quantity': quantity,
      if (status != null) 'status': status,
      if (foodTiming != null) 'food_timing': foodTiming,
      if (foodTimingNotes != null) 'food_timing_notes': foodTimingNotes,
      if (confirmationsJson != null) 'confirmations_json': confirmationsJson,
      if (cancellationJson != null) 'cancellation_json': cancellationJson,
      if (rescheduleJson != null) 'reschedule_json': rescheduleJson,
      if (confirmedAt != null) 'confirmed_at': confirmedAt,
      if (takenAt != null) 'taken_at': takenAt,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (isDirty != null) 'is_dirty': isDirty,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalMedicationOccurrencesCompanion copyWith(
      {Value<String>? id,
      Value<String>? medicationId,
      Value<String>? groupId,
      Value<String>? medicationName,
      Value<String>? medicationType,
      Value<DateTime>? scheduledTime,
      Value<double>? quantity,
      Value<String>? status,
      Value<String>? foodTiming,
      Value<String?>? foodTimingNotes,
      Value<String>? confirmationsJson,
      Value<String?>? cancellationJson,
      Value<String?>? rescheduleJson,
      Value<DateTime?>? confirmedAt,
      Value<DateTime?>? takenAt,
      Value<DateTime>? lastSyncedAt,
      Value<bool>? isDirty,
      Value<String>? syncStatus,
      Value<int>? rowid}) {
    return LocalMedicationOccurrencesCompanion(
      id: id ?? this.id,
      medicationId: medicationId ?? this.medicationId,
      groupId: groupId ?? this.groupId,
      medicationName: medicationName ?? this.medicationName,
      medicationType: medicationType ?? this.medicationType,
      scheduledTime: scheduledTime ?? this.scheduledTime,
      quantity: quantity ?? this.quantity,
      status: status ?? this.status,
      foodTiming: foodTiming ?? this.foodTiming,
      foodTimingNotes: foodTimingNotes ?? this.foodTimingNotes,
      confirmationsJson: confirmationsJson ?? this.confirmationsJson,
      cancellationJson: cancellationJson ?? this.cancellationJson,
      rescheduleJson: rescheduleJson ?? this.rescheduleJson,
      confirmedAt: confirmedAt ?? this.confirmedAt,
      takenAt: takenAt ?? this.takenAt,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      isDirty: isDirty ?? this.isDirty,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (medicationId.present) {
      map['medication_id'] = Variable<String>(medicationId.value);
    }
    if (groupId.present) {
      map['group_id'] = Variable<String>(groupId.value);
    }
    if (medicationName.present) {
      map['medication_name'] = Variable<String>(medicationName.value);
    }
    if (medicationType.present) {
      map['medication_type'] = Variable<String>(medicationType.value);
    }
    if (scheduledTime.present) {
      map['scheduled_time'] = Variable<DateTime>(scheduledTime.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<double>(quantity.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (foodTiming.present) {
      map['food_timing'] = Variable<String>(foodTiming.value);
    }
    if (foodTimingNotes.present) {
      map['food_timing_notes'] = Variable<String>(foodTimingNotes.value);
    }
    if (confirmationsJson.present) {
      map['confirmations_json'] = Variable<String>(confirmationsJson.value);
    }
    if (cancellationJson.present) {
      map['cancellation_json'] = Variable<String>(cancellationJson.value);
    }
    if (rescheduleJson.present) {
      map['reschedule_json'] = Variable<String>(rescheduleJson.value);
    }
    if (confirmedAt.present) {
      map['confirmed_at'] = Variable<DateTime>(confirmedAt.value);
    }
    if (takenAt.present) {
      map['taken_at'] = Variable<DateTime>(takenAt.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt.value);
    }
    if (isDirty.present) {
      map['is_dirty'] = Variable<bool>(isDirty.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalMedicationOccurrencesCompanion(')
          ..write('id: $id, ')
          ..write('medicationId: $medicationId, ')
          ..write('groupId: $groupId, ')
          ..write('medicationName: $medicationName, ')
          ..write('medicationType: $medicationType, ')
          ..write('scheduledTime: $scheduledTime, ')
          ..write('quantity: $quantity, ')
          ..write('status: $status, ')
          ..write('foodTiming: $foodTiming, ')
          ..write('foodTimingNotes: $foodTimingNotes, ')
          ..write('confirmationsJson: $confirmationsJson, ')
          ..write('cancellationJson: $cancellationJson, ')
          ..write('rescheduleJson: $rescheduleJson, ')
          ..write('confirmedAt: $confirmedAt, ')
          ..write('takenAt: $takenAt, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('isDirty: $isDirty, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalEventsTable extends LocalEvents
    with TableInfo<$LocalEventsTable, LocalEventData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _categoryMeta =
      const VerificationMeta('category');
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
      'category', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _groupIdMeta =
      const VerificationMeta('groupId');
  @override
  late final GeneratedColumn<String> groupId = GeneratedColumn<String>(
      'group_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _frequencyJsonMeta =
      const VerificationMeta('frequencyJson');
  @override
  late final GeneratedColumn<String> frequencyJson = GeneratedColumn<String>(
      'frequency_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
      'is_active', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_active" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _timeZoneMeta =
      const VerificationMeta('timeZone');
  @override
  late final GeneratedColumn<String> timeZone = GeneratedColumn<String>(
      'time_zone', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _occurrencesGeneratedUntilMeta =
      const VerificationMeta('occurrencesGeneratedUntil');
  @override
  late final GeneratedColumn<DateTime> occurrencesGeneratedUntil =
      GeneratedColumn<DateTime>(
          'occurrences_generated_until', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _locationMeta =
      const VerificationMeta('location');
  @override
  late final GeneratedColumn<String> location = GeneratedColumn<String>(
      'location', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _participantsJsonMeta =
      const VerificationMeta('participantsJson');
  @override
  late final GeneratedColumn<String> participantsJson = GeneratedColumn<String>(
      'participants_json', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('[]'));
  static const VerificationMeta _reminderMinutesBeforeMeta =
      const VerificationMeta('reminderMinutesBefore');
  @override
  late final GeneratedColumn<int> reminderMinutesBefore = GeneratedColumn<int>(
      'reminder_minutes_before', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(15));
  static const VerificationMeta _useAlarmMeta =
      const VerificationMeta('useAlarm');
  @override
  late final GeneratedColumn<bool> useAlarm = GeneratedColumn<bool>(
      'use_alarm', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("use_alarm" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _createdByMeta =
      const VerificationMeta('createdBy');
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
      'created_by', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _lastSyncedAtMeta =
      const VerificationMeta('lastSyncedAt');
  @override
  late final GeneratedColumn<DateTime> lastSyncedAt = GeneratedColumn<DateTime>(
      'last_synced_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _isDirtyMeta =
      const VerificationMeta('isDirty');
  @override
  late final GeneratedColumn<bool> isDirty = GeneratedColumn<bool>(
      'is_dirty', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_dirty" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('synced'));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        title,
        category,
        groupId,
        frequencyJson,
        isActive,
        createdAt,
        timeZone,
        occurrencesGeneratedUntil,
        description,
        location,
        participantsJson,
        reminderMinutesBefore,
        useAlarm,
        createdBy,
        lastSyncedAt,
        isDirty,
        syncStatus
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_events';
  @override
  VerificationContext validateIntegrity(Insertable<LocalEventData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('group_id')) {
      context.handle(_groupIdMeta,
          groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta));
    } else if (isInserting) {
      context.missing(_groupIdMeta);
    }
    if (data.containsKey('frequency_json')) {
      context.handle(
          _frequencyJsonMeta,
          frequencyJson.isAcceptableOrUnknown(
              data['frequency_json']!, _frequencyJsonMeta));
    } else if (isInserting) {
      context.missing(_frequencyJsonMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('time_zone')) {
      context.handle(_timeZoneMeta,
          timeZone.isAcceptableOrUnknown(data['time_zone']!, _timeZoneMeta));
    } else if (isInserting) {
      context.missing(_timeZoneMeta);
    }
    if (data.containsKey('occurrences_generated_until')) {
      context.handle(
          _occurrencesGeneratedUntilMeta,
          occurrencesGeneratedUntil.isAcceptableOrUnknown(
              data['occurrences_generated_until']!,
              _occurrencesGeneratedUntilMeta));
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    if (data.containsKey('location')) {
      context.handle(_locationMeta,
          location.isAcceptableOrUnknown(data['location']!, _locationMeta));
    }
    if (data.containsKey('participants_json')) {
      context.handle(
          _participantsJsonMeta,
          participantsJson.isAcceptableOrUnknown(
              data['participants_json']!, _participantsJsonMeta));
    }
    if (data.containsKey('reminder_minutes_before')) {
      context.handle(
          _reminderMinutesBeforeMeta,
          reminderMinutesBefore.isAcceptableOrUnknown(
              data['reminder_minutes_before']!, _reminderMinutesBeforeMeta));
    }
    if (data.containsKey('use_alarm')) {
      context.handle(_useAlarmMeta,
          useAlarm.isAcceptableOrUnknown(data['use_alarm']!, _useAlarmMeta));
    }
    if (data.containsKey('created_by')) {
      context.handle(_createdByMeta,
          createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta));
    } else if (isInserting) {
      context.missing(_createdByMeta);
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
          _lastSyncedAtMeta,
          lastSyncedAt.isAcceptableOrUnknown(
              data['last_synced_at']!, _lastSyncedAtMeta));
    } else if (isInserting) {
      context.missing(_lastSyncedAtMeta);
    }
    if (data.containsKey('is_dirty')) {
      context.handle(_isDirtyMeta,
          isDirty.isAcceptableOrUnknown(data['is_dirty']!, _isDirtyMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalEventData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalEventData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      category: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category'])!,
      groupId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}group_id'])!,
      frequencyJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}frequency_json'])!,
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_active'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      timeZone: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}time_zone'])!,
      occurrencesGeneratedUntil: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime,
          data['${effectivePrefix}occurrences_generated_until']),
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description']),
      location: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}location']),
      participantsJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}participants_json'])!,
      reminderMinutesBefore: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}reminder_minutes_before'])!,
      useAlarm: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}use_alarm'])!,
      createdBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_by'])!,
      lastSyncedAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_synced_at'])!,
      isDirty: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_dirty'])!,
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
    );
  }

  @override
  $LocalEventsTable createAlias(String alias) {
    return $LocalEventsTable(attachedDatabase, alias);
  }
}

class LocalEventData extends DataClass implements Insertable<LocalEventData> {
  final String id;
  final String title;
  final String category;
  final String groupId;
  final String frequencyJson;
  final bool isActive;
  final DateTime createdAt;
  final String timeZone;
  final DateTime? occurrencesGeneratedUntil;
  final String? description;
  final String? location;
  final String participantsJson;
  final int reminderMinutesBefore;
  final bool useAlarm;
  final String createdBy;
  final DateTime lastSyncedAt;
  final bool isDirty;
  final String syncStatus;
  const LocalEventData(
      {required this.id,
      required this.title,
      required this.category,
      required this.groupId,
      required this.frequencyJson,
      required this.isActive,
      required this.createdAt,
      required this.timeZone,
      this.occurrencesGeneratedUntil,
      this.description,
      this.location,
      required this.participantsJson,
      required this.reminderMinutesBefore,
      required this.useAlarm,
      required this.createdBy,
      required this.lastSyncedAt,
      required this.isDirty,
      required this.syncStatus});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['category'] = Variable<String>(category);
    map['group_id'] = Variable<String>(groupId);
    map['frequency_json'] = Variable<String>(frequencyJson);
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['time_zone'] = Variable<String>(timeZone);
    if (!nullToAbsent || occurrencesGeneratedUntil != null) {
      map['occurrences_generated_until'] =
          Variable<DateTime>(occurrencesGeneratedUntil);
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || location != null) {
      map['location'] = Variable<String>(location);
    }
    map['participants_json'] = Variable<String>(participantsJson);
    map['reminder_minutes_before'] = Variable<int>(reminderMinutesBefore);
    map['use_alarm'] = Variable<bool>(useAlarm);
    map['created_by'] = Variable<String>(createdBy);
    map['last_synced_at'] = Variable<DateTime>(lastSyncedAt);
    map['is_dirty'] = Variable<bool>(isDirty);
    map['sync_status'] = Variable<String>(syncStatus);
    return map;
  }

  LocalEventsCompanion toCompanion(bool nullToAbsent) {
    return LocalEventsCompanion(
      id: Value(id),
      title: Value(title),
      category: Value(category),
      groupId: Value(groupId),
      frequencyJson: Value(frequencyJson),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      timeZone: Value(timeZone),
      occurrencesGeneratedUntil:
          occurrencesGeneratedUntil == null && nullToAbsent
              ? const Value.absent()
              : Value(occurrencesGeneratedUntil),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      location: location == null && nullToAbsent
          ? const Value.absent()
          : Value(location),
      participantsJson: Value(participantsJson),
      reminderMinutesBefore: Value(reminderMinutesBefore),
      useAlarm: Value(useAlarm),
      createdBy: Value(createdBy),
      lastSyncedAt: Value(lastSyncedAt),
      isDirty: Value(isDirty),
      syncStatus: Value(syncStatus),
    );
  }

  factory LocalEventData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalEventData(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      category: serializer.fromJson<String>(json['category']),
      groupId: serializer.fromJson<String>(json['groupId']),
      frequencyJson: serializer.fromJson<String>(json['frequencyJson']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      timeZone: serializer.fromJson<String>(json['timeZone']),
      occurrencesGeneratedUntil:
          serializer.fromJson<DateTime?>(json['occurrencesGeneratedUntil']),
      description: serializer.fromJson<String?>(json['description']),
      location: serializer.fromJson<String?>(json['location']),
      participantsJson: serializer.fromJson<String>(json['participantsJson']),
      reminderMinutesBefore:
          serializer.fromJson<int>(json['reminderMinutesBefore']),
      useAlarm: serializer.fromJson<bool>(json['useAlarm']),
      createdBy: serializer.fromJson<String>(json['createdBy']),
      lastSyncedAt: serializer.fromJson<DateTime>(json['lastSyncedAt']),
      isDirty: serializer.fromJson<bool>(json['isDirty']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'category': serializer.toJson<String>(category),
      'groupId': serializer.toJson<String>(groupId),
      'frequencyJson': serializer.toJson<String>(frequencyJson),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'timeZone': serializer.toJson<String>(timeZone),
      'occurrencesGeneratedUntil':
          serializer.toJson<DateTime?>(occurrencesGeneratedUntil),
      'description': serializer.toJson<String?>(description),
      'location': serializer.toJson<String?>(location),
      'participantsJson': serializer.toJson<String>(participantsJson),
      'reminderMinutesBefore': serializer.toJson<int>(reminderMinutesBefore),
      'useAlarm': serializer.toJson<bool>(useAlarm),
      'createdBy': serializer.toJson<String>(createdBy),
      'lastSyncedAt': serializer.toJson<DateTime>(lastSyncedAt),
      'isDirty': serializer.toJson<bool>(isDirty),
      'syncStatus': serializer.toJson<String>(syncStatus),
    };
  }

  LocalEventData copyWith(
          {String? id,
          String? title,
          String? category,
          String? groupId,
          String? frequencyJson,
          bool? isActive,
          DateTime? createdAt,
          String? timeZone,
          Value<DateTime?> occurrencesGeneratedUntil = const Value.absent(),
          Value<String?> description = const Value.absent(),
          Value<String?> location = const Value.absent(),
          String? participantsJson,
          int? reminderMinutesBefore,
          bool? useAlarm,
          String? createdBy,
          DateTime? lastSyncedAt,
          bool? isDirty,
          String? syncStatus}) =>
      LocalEventData(
        id: id ?? this.id,
        title: title ?? this.title,
        category: category ?? this.category,
        groupId: groupId ?? this.groupId,
        frequencyJson: frequencyJson ?? this.frequencyJson,
        isActive: isActive ?? this.isActive,
        createdAt: createdAt ?? this.createdAt,
        timeZone: timeZone ?? this.timeZone,
        occurrencesGeneratedUntil: occurrencesGeneratedUntil.present
            ? occurrencesGeneratedUntil.value
            : this.occurrencesGeneratedUntil,
        description: description.present ? description.value : this.description,
        location: location.present ? location.value : this.location,
        participantsJson: participantsJson ?? this.participantsJson,
        reminderMinutesBefore:
            reminderMinutesBefore ?? this.reminderMinutesBefore,
        useAlarm: useAlarm ?? this.useAlarm,
        createdBy: createdBy ?? this.createdBy,
        lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
        isDirty: isDirty ?? this.isDirty,
        syncStatus: syncStatus ?? this.syncStatus,
      );
  LocalEventData copyWithCompanion(LocalEventsCompanion data) {
    return LocalEventData(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      category: data.category.present ? data.category.value : this.category,
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      frequencyJson: data.frequencyJson.present
          ? data.frequencyJson.value
          : this.frequencyJson,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      timeZone: data.timeZone.present ? data.timeZone.value : this.timeZone,
      occurrencesGeneratedUntil: data.occurrencesGeneratedUntil.present
          ? data.occurrencesGeneratedUntil.value
          : this.occurrencesGeneratedUntil,
      description:
          data.description.present ? data.description.value : this.description,
      location: data.location.present ? data.location.value : this.location,
      participantsJson: data.participantsJson.present
          ? data.participantsJson.value
          : this.participantsJson,
      reminderMinutesBefore: data.reminderMinutesBefore.present
          ? data.reminderMinutesBefore.value
          : this.reminderMinutesBefore,
      useAlarm: data.useAlarm.present ? data.useAlarm.value : this.useAlarm,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
      isDirty: data.isDirty.present ? data.isDirty.value : this.isDirty,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalEventData(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('groupId: $groupId, ')
          ..write('frequencyJson: $frequencyJson, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('timeZone: $timeZone, ')
          ..write('occurrencesGeneratedUntil: $occurrencesGeneratedUntil, ')
          ..write('description: $description, ')
          ..write('location: $location, ')
          ..write('participantsJson: $participantsJson, ')
          ..write('reminderMinutesBefore: $reminderMinutesBefore, ')
          ..write('useAlarm: $useAlarm, ')
          ..write('createdBy: $createdBy, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('isDirty: $isDirty, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      title,
      category,
      groupId,
      frequencyJson,
      isActive,
      createdAt,
      timeZone,
      occurrencesGeneratedUntil,
      description,
      location,
      participantsJson,
      reminderMinutesBefore,
      useAlarm,
      createdBy,
      lastSyncedAt,
      isDirty,
      syncStatus);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalEventData &&
          other.id == this.id &&
          other.title == this.title &&
          other.category == this.category &&
          other.groupId == this.groupId &&
          other.frequencyJson == this.frequencyJson &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.timeZone == this.timeZone &&
          other.occurrencesGeneratedUntil == this.occurrencesGeneratedUntil &&
          other.description == this.description &&
          other.location == this.location &&
          other.participantsJson == this.participantsJson &&
          other.reminderMinutesBefore == this.reminderMinutesBefore &&
          other.useAlarm == this.useAlarm &&
          other.createdBy == this.createdBy &&
          other.lastSyncedAt == this.lastSyncedAt &&
          other.isDirty == this.isDirty &&
          other.syncStatus == this.syncStatus);
}

class LocalEventsCompanion extends UpdateCompanion<LocalEventData> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> category;
  final Value<String> groupId;
  final Value<String> frequencyJson;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  final Value<String> timeZone;
  final Value<DateTime?> occurrencesGeneratedUntil;
  final Value<String?> description;
  final Value<String?> location;
  final Value<String> participantsJson;
  final Value<int> reminderMinutesBefore;
  final Value<bool> useAlarm;
  final Value<String> createdBy;
  final Value<DateTime> lastSyncedAt;
  final Value<bool> isDirty;
  final Value<String> syncStatus;
  final Value<int> rowid;
  const LocalEventsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.category = const Value.absent(),
    this.groupId = const Value.absent(),
    this.frequencyJson = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.timeZone = const Value.absent(),
    this.occurrencesGeneratedUntil = const Value.absent(),
    this.description = const Value.absent(),
    this.location = const Value.absent(),
    this.participantsJson = const Value.absent(),
    this.reminderMinutesBefore = const Value.absent(),
    this.useAlarm = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.isDirty = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalEventsCompanion.insert({
    required String id,
    required String title,
    required String category,
    required String groupId,
    required String frequencyJson,
    this.isActive = const Value.absent(),
    required DateTime createdAt,
    required String timeZone,
    this.occurrencesGeneratedUntil = const Value.absent(),
    this.description = const Value.absent(),
    this.location = const Value.absent(),
    this.participantsJson = const Value.absent(),
    this.reminderMinutesBefore = const Value.absent(),
    this.useAlarm = const Value.absent(),
    required String createdBy,
    required DateTime lastSyncedAt,
    this.isDirty = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        title = Value(title),
        category = Value(category),
        groupId = Value(groupId),
        frequencyJson = Value(frequencyJson),
        createdAt = Value(createdAt),
        timeZone = Value(timeZone),
        createdBy = Value(createdBy),
        lastSyncedAt = Value(lastSyncedAt);
  static Insertable<LocalEventData> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? category,
    Expression<String>? groupId,
    Expression<String>? frequencyJson,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
    Expression<String>? timeZone,
    Expression<DateTime>? occurrencesGeneratedUntil,
    Expression<String>? description,
    Expression<String>? location,
    Expression<String>? participantsJson,
    Expression<int>? reminderMinutesBefore,
    Expression<bool>? useAlarm,
    Expression<String>? createdBy,
    Expression<DateTime>? lastSyncedAt,
    Expression<bool>? isDirty,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (category != null) 'category': category,
      if (groupId != null) 'group_id': groupId,
      if (frequencyJson != null) 'frequency_json': frequencyJson,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (timeZone != null) 'time_zone': timeZone,
      if (occurrencesGeneratedUntil != null)
        'occurrences_generated_until': occurrencesGeneratedUntil,
      if (description != null) 'description': description,
      if (location != null) 'location': location,
      if (participantsJson != null) 'participants_json': participantsJson,
      if (reminderMinutesBefore != null)
        'reminder_minutes_before': reminderMinutesBefore,
      if (useAlarm != null) 'use_alarm': useAlarm,
      if (createdBy != null) 'created_by': createdBy,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (isDirty != null) 'is_dirty': isDirty,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalEventsCompanion copyWith(
      {Value<String>? id,
      Value<String>? title,
      Value<String>? category,
      Value<String>? groupId,
      Value<String>? frequencyJson,
      Value<bool>? isActive,
      Value<DateTime>? createdAt,
      Value<String>? timeZone,
      Value<DateTime?>? occurrencesGeneratedUntil,
      Value<String?>? description,
      Value<String?>? location,
      Value<String>? participantsJson,
      Value<int>? reminderMinutesBefore,
      Value<bool>? useAlarm,
      Value<String>? createdBy,
      Value<DateTime>? lastSyncedAt,
      Value<bool>? isDirty,
      Value<String>? syncStatus,
      Value<int>? rowid}) {
    return LocalEventsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      groupId: groupId ?? this.groupId,
      frequencyJson: frequencyJson ?? this.frequencyJson,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      timeZone: timeZone ?? this.timeZone,
      occurrencesGeneratedUntil:
          occurrencesGeneratedUntil ?? this.occurrencesGeneratedUntil,
      description: description ?? this.description,
      location: location ?? this.location,
      participantsJson: participantsJson ?? this.participantsJson,
      reminderMinutesBefore:
          reminderMinutesBefore ?? this.reminderMinutesBefore,
      useAlarm: useAlarm ?? this.useAlarm,
      createdBy: createdBy ?? this.createdBy,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      isDirty: isDirty ?? this.isDirty,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (groupId.present) {
      map['group_id'] = Variable<String>(groupId.value);
    }
    if (frequencyJson.present) {
      map['frequency_json'] = Variable<String>(frequencyJson.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (timeZone.present) {
      map['time_zone'] = Variable<String>(timeZone.value);
    }
    if (occurrencesGeneratedUntil.present) {
      map['occurrences_generated_until'] =
          Variable<DateTime>(occurrencesGeneratedUntil.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (location.present) {
      map['location'] = Variable<String>(location.value);
    }
    if (participantsJson.present) {
      map['participants_json'] = Variable<String>(participantsJson.value);
    }
    if (reminderMinutesBefore.present) {
      map['reminder_minutes_before'] =
          Variable<int>(reminderMinutesBefore.value);
    }
    if (useAlarm.present) {
      map['use_alarm'] = Variable<bool>(useAlarm.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt.value);
    }
    if (isDirty.present) {
      map['is_dirty'] = Variable<bool>(isDirty.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalEventsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('groupId: $groupId, ')
          ..write('frequencyJson: $frequencyJson, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('timeZone: $timeZone, ')
          ..write('occurrencesGeneratedUntil: $occurrencesGeneratedUntil, ')
          ..write('description: $description, ')
          ..write('location: $location, ')
          ..write('participantsJson: $participantsJson, ')
          ..write('reminderMinutesBefore: $reminderMinutesBefore, ')
          ..write('useAlarm: $useAlarm, ')
          ..write('createdBy: $createdBy, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('isDirty: $isDirty, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalEventOccurrencesTable extends LocalEventOccurrences
    with TableInfo<$LocalEventOccurrencesTable, LocalEventOccurrenceData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalEventOccurrencesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _eventIdMeta =
      const VerificationMeta('eventId');
  @override
  late final GeneratedColumn<String> eventId = GeneratedColumn<String>(
      'event_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _groupIdMeta =
      const VerificationMeta('groupId');
  @override
  late final GeneratedColumn<String> groupId = GeneratedColumn<String>(
      'group_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _eventTitleMeta =
      const VerificationMeta('eventTitle');
  @override
  late final GeneratedColumn<String> eventTitle = GeneratedColumn<String>(
      'event_title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _eventCategoryMeta =
      const VerificationMeta('eventCategory');
  @override
  late final GeneratedColumn<String> eventCategory = GeneratedColumn<String>(
      'event_category', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _scheduledTimeMeta =
      const VerificationMeta('scheduledTime');
  @override
  late final GeneratedColumn<DateTime> scheduledTime =
      GeneratedColumn<DateTime>('scheduled_time', aliasedName, false,
          type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _isAllDayMeta =
      const VerificationMeta('isAllDay');
  @override
  late final GeneratedColumn<bool> isAllDay = GeneratedColumn<bool>(
      'is_all_day', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_all_day" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('scheduled'));
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _locationMeta =
      const VerificationMeta('location');
  @override
  late final GeneratedColumn<String> location = GeneratedColumn<String>(
      'location', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _participantsJsonMeta =
      const VerificationMeta('participantsJson');
  @override
  late final GeneratedColumn<String> participantsJson = GeneratedColumn<String>(
      'participants_json', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('[]'));
  static const VerificationMeta _confirmationsJsonMeta =
      const VerificationMeta('confirmationsJson');
  @override
  late final GeneratedColumn<String> confirmationsJson =
      GeneratedColumn<String>('confirmations_json', aliasedName, false,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultValue: const Constant('[]'));
  static const VerificationMeta _cancellationJsonMeta =
      const VerificationMeta('cancellationJson');
  @override
  late final GeneratedColumn<String> cancellationJson = GeneratedColumn<String>(
      'cancellation_json', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _rescheduleJsonMeta =
      const VerificationMeta('rescheduleJson');
  @override
  late final GeneratedColumn<String> rescheduleJson = GeneratedColumn<String>(
      'reschedule_json', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _confirmedAtMeta =
      const VerificationMeta('confirmedAt');
  @override
  late final GeneratedColumn<DateTime> confirmedAt = GeneratedColumn<DateTime>(
      'confirmed_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _completedAtMeta =
      const VerificationMeta('completedAt');
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
      'completed_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _lastSyncedAtMeta =
      const VerificationMeta('lastSyncedAt');
  @override
  late final GeneratedColumn<DateTime> lastSyncedAt = GeneratedColumn<DateTime>(
      'last_synced_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _isDirtyMeta =
      const VerificationMeta('isDirty');
  @override
  late final GeneratedColumn<bool> isDirty = GeneratedColumn<bool>(
      'is_dirty', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_dirty" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('synced'));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        eventId,
        groupId,
        eventTitle,
        eventCategory,
        scheduledTime,
        isAllDay,
        status,
        description,
        location,
        participantsJson,
        confirmationsJson,
        cancellationJson,
        rescheduleJson,
        confirmedAt,
        completedAt,
        lastSyncedAt,
        isDirty,
        syncStatus
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_event_occurrences';
  @override
  VerificationContext validateIntegrity(
      Insertable<LocalEventOccurrenceData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('event_id')) {
      context.handle(_eventIdMeta,
          eventId.isAcceptableOrUnknown(data['event_id']!, _eventIdMeta));
    } else if (isInserting) {
      context.missing(_eventIdMeta);
    }
    if (data.containsKey('group_id')) {
      context.handle(_groupIdMeta,
          groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta));
    } else if (isInserting) {
      context.missing(_groupIdMeta);
    }
    if (data.containsKey('event_title')) {
      context.handle(
          _eventTitleMeta,
          eventTitle.isAcceptableOrUnknown(
              data['event_title']!, _eventTitleMeta));
    } else if (isInserting) {
      context.missing(_eventTitleMeta);
    }
    if (data.containsKey('event_category')) {
      context.handle(
          _eventCategoryMeta,
          eventCategory.isAcceptableOrUnknown(
              data['event_category']!, _eventCategoryMeta));
    } else if (isInserting) {
      context.missing(_eventCategoryMeta);
    }
    if (data.containsKey('scheduled_time')) {
      context.handle(
          _scheduledTimeMeta,
          scheduledTime.isAcceptableOrUnknown(
              data['scheduled_time']!, _scheduledTimeMeta));
    } else if (isInserting) {
      context.missing(_scheduledTimeMeta);
    }
    if (data.containsKey('is_all_day')) {
      context.handle(_isAllDayMeta,
          isAllDay.isAcceptableOrUnknown(data['is_all_day']!, _isAllDayMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    if (data.containsKey('location')) {
      context.handle(_locationMeta,
          location.isAcceptableOrUnknown(data['location']!, _locationMeta));
    }
    if (data.containsKey('participants_json')) {
      context.handle(
          _participantsJsonMeta,
          participantsJson.isAcceptableOrUnknown(
              data['participants_json']!, _participantsJsonMeta));
    }
    if (data.containsKey('confirmations_json')) {
      context.handle(
          _confirmationsJsonMeta,
          confirmationsJson.isAcceptableOrUnknown(
              data['confirmations_json']!, _confirmationsJsonMeta));
    }
    if (data.containsKey('cancellation_json')) {
      context.handle(
          _cancellationJsonMeta,
          cancellationJson.isAcceptableOrUnknown(
              data['cancellation_json']!, _cancellationJsonMeta));
    }
    if (data.containsKey('reschedule_json')) {
      context.handle(
          _rescheduleJsonMeta,
          rescheduleJson.isAcceptableOrUnknown(
              data['reschedule_json']!, _rescheduleJsonMeta));
    }
    if (data.containsKey('confirmed_at')) {
      context.handle(
          _confirmedAtMeta,
          confirmedAt.isAcceptableOrUnknown(
              data['confirmed_at']!, _confirmedAtMeta));
    }
    if (data.containsKey('completed_at')) {
      context.handle(
          _completedAtMeta,
          completedAt.isAcceptableOrUnknown(
              data['completed_at']!, _completedAtMeta));
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
          _lastSyncedAtMeta,
          lastSyncedAt.isAcceptableOrUnknown(
              data['last_synced_at']!, _lastSyncedAtMeta));
    } else if (isInserting) {
      context.missing(_lastSyncedAtMeta);
    }
    if (data.containsKey('is_dirty')) {
      context.handle(_isDirtyMeta,
          isDirty.isAcceptableOrUnknown(data['is_dirty']!, _isDirtyMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalEventOccurrenceData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalEventOccurrenceData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      eventId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}event_id'])!,
      groupId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}group_id'])!,
      eventTitle: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}event_title'])!,
      eventCategory: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}event_category'])!,
      scheduledTime: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}scheduled_time'])!,
      isAllDay: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_all_day'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description']),
      location: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}location']),
      participantsJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}participants_json'])!,
      confirmationsJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}confirmations_json'])!,
      cancellationJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}cancellation_json']),
      rescheduleJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}reschedule_json']),
      confirmedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}confirmed_at']),
      completedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}completed_at']),
      lastSyncedAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_synced_at'])!,
      isDirty: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_dirty'])!,
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
    );
  }

  @override
  $LocalEventOccurrencesTable createAlias(String alias) {
    return $LocalEventOccurrencesTable(attachedDatabase, alias);
  }
}

class LocalEventOccurrenceData extends DataClass
    implements Insertable<LocalEventOccurrenceData> {
  final String id;
  final String eventId;
  final String groupId;
  final String eventTitle;
  final String eventCategory;
  final DateTime scheduledTime;
  final bool isAllDay;
  final String status;
  final String? description;
  final String? location;
  final String participantsJson;
  final String confirmationsJson;
  final String? cancellationJson;
  final String? rescheduleJson;
  final DateTime? confirmedAt;
  final DateTime? completedAt;
  final DateTime lastSyncedAt;
  final bool isDirty;
  final String syncStatus;
  const LocalEventOccurrenceData(
      {required this.id,
      required this.eventId,
      required this.groupId,
      required this.eventTitle,
      required this.eventCategory,
      required this.scheduledTime,
      required this.isAllDay,
      required this.status,
      this.description,
      this.location,
      required this.participantsJson,
      required this.confirmationsJson,
      this.cancellationJson,
      this.rescheduleJson,
      this.confirmedAt,
      this.completedAt,
      required this.lastSyncedAt,
      required this.isDirty,
      required this.syncStatus});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['event_id'] = Variable<String>(eventId);
    map['group_id'] = Variable<String>(groupId);
    map['event_title'] = Variable<String>(eventTitle);
    map['event_category'] = Variable<String>(eventCategory);
    map['scheduled_time'] = Variable<DateTime>(scheduledTime);
    map['is_all_day'] = Variable<bool>(isAllDay);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || location != null) {
      map['location'] = Variable<String>(location);
    }
    map['participants_json'] = Variable<String>(participantsJson);
    map['confirmations_json'] = Variable<String>(confirmationsJson);
    if (!nullToAbsent || cancellationJson != null) {
      map['cancellation_json'] = Variable<String>(cancellationJson);
    }
    if (!nullToAbsent || rescheduleJson != null) {
      map['reschedule_json'] = Variable<String>(rescheduleJson);
    }
    if (!nullToAbsent || confirmedAt != null) {
      map['confirmed_at'] = Variable<DateTime>(confirmedAt);
    }
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    map['last_synced_at'] = Variable<DateTime>(lastSyncedAt);
    map['is_dirty'] = Variable<bool>(isDirty);
    map['sync_status'] = Variable<String>(syncStatus);
    return map;
  }

  LocalEventOccurrencesCompanion toCompanion(bool nullToAbsent) {
    return LocalEventOccurrencesCompanion(
      id: Value(id),
      eventId: Value(eventId),
      groupId: Value(groupId),
      eventTitle: Value(eventTitle),
      eventCategory: Value(eventCategory),
      scheduledTime: Value(scheduledTime),
      isAllDay: Value(isAllDay),
      status: Value(status),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      location: location == null && nullToAbsent
          ? const Value.absent()
          : Value(location),
      participantsJson: Value(participantsJson),
      confirmationsJson: Value(confirmationsJson),
      cancellationJson: cancellationJson == null && nullToAbsent
          ? const Value.absent()
          : Value(cancellationJson),
      rescheduleJson: rescheduleJson == null && nullToAbsent
          ? const Value.absent()
          : Value(rescheduleJson),
      confirmedAt: confirmedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(confirmedAt),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      lastSyncedAt: Value(lastSyncedAt),
      isDirty: Value(isDirty),
      syncStatus: Value(syncStatus),
    );
  }

  factory LocalEventOccurrenceData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalEventOccurrenceData(
      id: serializer.fromJson<String>(json['id']),
      eventId: serializer.fromJson<String>(json['eventId']),
      groupId: serializer.fromJson<String>(json['groupId']),
      eventTitle: serializer.fromJson<String>(json['eventTitle']),
      eventCategory: serializer.fromJson<String>(json['eventCategory']),
      scheduledTime: serializer.fromJson<DateTime>(json['scheduledTime']),
      isAllDay: serializer.fromJson<bool>(json['isAllDay']),
      status: serializer.fromJson<String>(json['status']),
      description: serializer.fromJson<String?>(json['description']),
      location: serializer.fromJson<String?>(json['location']),
      participantsJson: serializer.fromJson<String>(json['participantsJson']),
      confirmationsJson: serializer.fromJson<String>(json['confirmationsJson']),
      cancellationJson: serializer.fromJson<String?>(json['cancellationJson']),
      rescheduleJson: serializer.fromJson<String?>(json['rescheduleJson']),
      confirmedAt: serializer.fromJson<DateTime?>(json['confirmedAt']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
      lastSyncedAt: serializer.fromJson<DateTime>(json['lastSyncedAt']),
      isDirty: serializer.fromJson<bool>(json['isDirty']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'eventId': serializer.toJson<String>(eventId),
      'groupId': serializer.toJson<String>(groupId),
      'eventTitle': serializer.toJson<String>(eventTitle),
      'eventCategory': serializer.toJson<String>(eventCategory),
      'scheduledTime': serializer.toJson<DateTime>(scheduledTime),
      'isAllDay': serializer.toJson<bool>(isAllDay),
      'status': serializer.toJson<String>(status),
      'description': serializer.toJson<String?>(description),
      'location': serializer.toJson<String?>(location),
      'participantsJson': serializer.toJson<String>(participantsJson),
      'confirmationsJson': serializer.toJson<String>(confirmationsJson),
      'cancellationJson': serializer.toJson<String?>(cancellationJson),
      'rescheduleJson': serializer.toJson<String?>(rescheduleJson),
      'confirmedAt': serializer.toJson<DateTime?>(confirmedAt),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
      'lastSyncedAt': serializer.toJson<DateTime>(lastSyncedAt),
      'isDirty': serializer.toJson<bool>(isDirty),
      'syncStatus': serializer.toJson<String>(syncStatus),
    };
  }

  LocalEventOccurrenceData copyWith(
          {String? id,
          String? eventId,
          String? groupId,
          String? eventTitle,
          String? eventCategory,
          DateTime? scheduledTime,
          bool? isAllDay,
          String? status,
          Value<String?> description = const Value.absent(),
          Value<String?> location = const Value.absent(),
          String? participantsJson,
          String? confirmationsJson,
          Value<String?> cancellationJson = const Value.absent(),
          Value<String?> rescheduleJson = const Value.absent(),
          Value<DateTime?> confirmedAt = const Value.absent(),
          Value<DateTime?> completedAt = const Value.absent(),
          DateTime? lastSyncedAt,
          bool? isDirty,
          String? syncStatus}) =>
      LocalEventOccurrenceData(
        id: id ?? this.id,
        eventId: eventId ?? this.eventId,
        groupId: groupId ?? this.groupId,
        eventTitle: eventTitle ?? this.eventTitle,
        eventCategory: eventCategory ?? this.eventCategory,
        scheduledTime: scheduledTime ?? this.scheduledTime,
        isAllDay: isAllDay ?? this.isAllDay,
        status: status ?? this.status,
        description: description.present ? description.value : this.description,
        location: location.present ? location.value : this.location,
        participantsJson: participantsJson ?? this.participantsJson,
        confirmationsJson: confirmationsJson ?? this.confirmationsJson,
        cancellationJson: cancellationJson.present
            ? cancellationJson.value
            : this.cancellationJson,
        rescheduleJson:
            rescheduleJson.present ? rescheduleJson.value : this.rescheduleJson,
        confirmedAt: confirmedAt.present ? confirmedAt.value : this.confirmedAt,
        completedAt: completedAt.present ? completedAt.value : this.completedAt,
        lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
        isDirty: isDirty ?? this.isDirty,
        syncStatus: syncStatus ?? this.syncStatus,
      );
  LocalEventOccurrenceData copyWithCompanion(
      LocalEventOccurrencesCompanion data) {
    return LocalEventOccurrenceData(
      id: data.id.present ? data.id.value : this.id,
      eventId: data.eventId.present ? data.eventId.value : this.eventId,
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      eventTitle:
          data.eventTitle.present ? data.eventTitle.value : this.eventTitle,
      eventCategory: data.eventCategory.present
          ? data.eventCategory.value
          : this.eventCategory,
      scheduledTime: data.scheduledTime.present
          ? data.scheduledTime.value
          : this.scheduledTime,
      isAllDay: data.isAllDay.present ? data.isAllDay.value : this.isAllDay,
      status: data.status.present ? data.status.value : this.status,
      description:
          data.description.present ? data.description.value : this.description,
      location: data.location.present ? data.location.value : this.location,
      participantsJson: data.participantsJson.present
          ? data.participantsJson.value
          : this.participantsJson,
      confirmationsJson: data.confirmationsJson.present
          ? data.confirmationsJson.value
          : this.confirmationsJson,
      cancellationJson: data.cancellationJson.present
          ? data.cancellationJson.value
          : this.cancellationJson,
      rescheduleJson: data.rescheduleJson.present
          ? data.rescheduleJson.value
          : this.rescheduleJson,
      confirmedAt:
          data.confirmedAt.present ? data.confirmedAt.value : this.confirmedAt,
      completedAt:
          data.completedAt.present ? data.completedAt.value : this.completedAt,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
      isDirty: data.isDirty.present ? data.isDirty.value : this.isDirty,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalEventOccurrenceData(')
          ..write('id: $id, ')
          ..write('eventId: $eventId, ')
          ..write('groupId: $groupId, ')
          ..write('eventTitle: $eventTitle, ')
          ..write('eventCategory: $eventCategory, ')
          ..write('scheduledTime: $scheduledTime, ')
          ..write('isAllDay: $isAllDay, ')
          ..write('status: $status, ')
          ..write('description: $description, ')
          ..write('location: $location, ')
          ..write('participantsJson: $participantsJson, ')
          ..write('confirmationsJson: $confirmationsJson, ')
          ..write('cancellationJson: $cancellationJson, ')
          ..write('rescheduleJson: $rescheduleJson, ')
          ..write('confirmedAt: $confirmedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('isDirty: $isDirty, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      eventId,
      groupId,
      eventTitle,
      eventCategory,
      scheduledTime,
      isAllDay,
      status,
      description,
      location,
      participantsJson,
      confirmationsJson,
      cancellationJson,
      rescheduleJson,
      confirmedAt,
      completedAt,
      lastSyncedAt,
      isDirty,
      syncStatus);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalEventOccurrenceData &&
          other.id == this.id &&
          other.eventId == this.eventId &&
          other.groupId == this.groupId &&
          other.eventTitle == this.eventTitle &&
          other.eventCategory == this.eventCategory &&
          other.scheduledTime == this.scheduledTime &&
          other.isAllDay == this.isAllDay &&
          other.status == this.status &&
          other.description == this.description &&
          other.location == this.location &&
          other.participantsJson == this.participantsJson &&
          other.confirmationsJson == this.confirmationsJson &&
          other.cancellationJson == this.cancellationJson &&
          other.rescheduleJson == this.rescheduleJson &&
          other.confirmedAt == this.confirmedAt &&
          other.completedAt == this.completedAt &&
          other.lastSyncedAt == this.lastSyncedAt &&
          other.isDirty == this.isDirty &&
          other.syncStatus == this.syncStatus);
}

class LocalEventOccurrencesCompanion
    extends UpdateCompanion<LocalEventOccurrenceData> {
  final Value<String> id;
  final Value<String> eventId;
  final Value<String> groupId;
  final Value<String> eventTitle;
  final Value<String> eventCategory;
  final Value<DateTime> scheduledTime;
  final Value<bool> isAllDay;
  final Value<String> status;
  final Value<String?> description;
  final Value<String?> location;
  final Value<String> participantsJson;
  final Value<String> confirmationsJson;
  final Value<String?> cancellationJson;
  final Value<String?> rescheduleJson;
  final Value<DateTime?> confirmedAt;
  final Value<DateTime?> completedAt;
  final Value<DateTime> lastSyncedAt;
  final Value<bool> isDirty;
  final Value<String> syncStatus;
  final Value<int> rowid;
  const LocalEventOccurrencesCompanion({
    this.id = const Value.absent(),
    this.eventId = const Value.absent(),
    this.groupId = const Value.absent(),
    this.eventTitle = const Value.absent(),
    this.eventCategory = const Value.absent(),
    this.scheduledTime = const Value.absent(),
    this.isAllDay = const Value.absent(),
    this.status = const Value.absent(),
    this.description = const Value.absent(),
    this.location = const Value.absent(),
    this.participantsJson = const Value.absent(),
    this.confirmationsJson = const Value.absent(),
    this.cancellationJson = const Value.absent(),
    this.rescheduleJson = const Value.absent(),
    this.confirmedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.isDirty = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalEventOccurrencesCompanion.insert({
    required String id,
    required String eventId,
    required String groupId,
    required String eventTitle,
    required String eventCategory,
    required DateTime scheduledTime,
    this.isAllDay = const Value.absent(),
    this.status = const Value.absent(),
    this.description = const Value.absent(),
    this.location = const Value.absent(),
    this.participantsJson = const Value.absent(),
    this.confirmationsJson = const Value.absent(),
    this.cancellationJson = const Value.absent(),
    this.rescheduleJson = const Value.absent(),
    this.confirmedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    required DateTime lastSyncedAt,
    this.isDirty = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        eventId = Value(eventId),
        groupId = Value(groupId),
        eventTitle = Value(eventTitle),
        eventCategory = Value(eventCategory),
        scheduledTime = Value(scheduledTime),
        lastSyncedAt = Value(lastSyncedAt);
  static Insertable<LocalEventOccurrenceData> custom({
    Expression<String>? id,
    Expression<String>? eventId,
    Expression<String>? groupId,
    Expression<String>? eventTitle,
    Expression<String>? eventCategory,
    Expression<DateTime>? scheduledTime,
    Expression<bool>? isAllDay,
    Expression<String>? status,
    Expression<String>? description,
    Expression<String>? location,
    Expression<String>? participantsJson,
    Expression<String>? confirmationsJson,
    Expression<String>? cancellationJson,
    Expression<String>? rescheduleJson,
    Expression<DateTime>? confirmedAt,
    Expression<DateTime>? completedAt,
    Expression<DateTime>? lastSyncedAt,
    Expression<bool>? isDirty,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (eventId != null) 'event_id': eventId,
      if (groupId != null) 'group_id': groupId,
      if (eventTitle != null) 'event_title': eventTitle,
      if (eventCategory != null) 'event_category': eventCategory,
      if (scheduledTime != null) 'scheduled_time': scheduledTime,
      if (isAllDay != null) 'is_all_day': isAllDay,
      if (status != null) 'status': status,
      if (description != null) 'description': description,
      if (location != null) 'location': location,
      if (participantsJson != null) 'participants_json': participantsJson,
      if (confirmationsJson != null) 'confirmations_json': confirmationsJson,
      if (cancellationJson != null) 'cancellation_json': cancellationJson,
      if (rescheduleJson != null) 'reschedule_json': rescheduleJson,
      if (confirmedAt != null) 'confirmed_at': confirmedAt,
      if (completedAt != null) 'completed_at': completedAt,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (isDirty != null) 'is_dirty': isDirty,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalEventOccurrencesCompanion copyWith(
      {Value<String>? id,
      Value<String>? eventId,
      Value<String>? groupId,
      Value<String>? eventTitle,
      Value<String>? eventCategory,
      Value<DateTime>? scheduledTime,
      Value<bool>? isAllDay,
      Value<String>? status,
      Value<String?>? description,
      Value<String?>? location,
      Value<String>? participantsJson,
      Value<String>? confirmationsJson,
      Value<String?>? cancellationJson,
      Value<String?>? rescheduleJson,
      Value<DateTime?>? confirmedAt,
      Value<DateTime?>? completedAt,
      Value<DateTime>? lastSyncedAt,
      Value<bool>? isDirty,
      Value<String>? syncStatus,
      Value<int>? rowid}) {
    return LocalEventOccurrencesCompanion(
      id: id ?? this.id,
      eventId: eventId ?? this.eventId,
      groupId: groupId ?? this.groupId,
      eventTitle: eventTitle ?? this.eventTitle,
      eventCategory: eventCategory ?? this.eventCategory,
      scheduledTime: scheduledTime ?? this.scheduledTime,
      isAllDay: isAllDay ?? this.isAllDay,
      status: status ?? this.status,
      description: description ?? this.description,
      location: location ?? this.location,
      participantsJson: participantsJson ?? this.participantsJson,
      confirmationsJson: confirmationsJson ?? this.confirmationsJson,
      cancellationJson: cancellationJson ?? this.cancellationJson,
      rescheduleJson: rescheduleJson ?? this.rescheduleJson,
      confirmedAt: confirmedAt ?? this.confirmedAt,
      completedAt: completedAt ?? this.completedAt,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      isDirty: isDirty ?? this.isDirty,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (eventId.present) {
      map['event_id'] = Variable<String>(eventId.value);
    }
    if (groupId.present) {
      map['group_id'] = Variable<String>(groupId.value);
    }
    if (eventTitle.present) {
      map['event_title'] = Variable<String>(eventTitle.value);
    }
    if (eventCategory.present) {
      map['event_category'] = Variable<String>(eventCategory.value);
    }
    if (scheduledTime.present) {
      map['scheduled_time'] = Variable<DateTime>(scheduledTime.value);
    }
    if (isAllDay.present) {
      map['is_all_day'] = Variable<bool>(isAllDay.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (location.present) {
      map['location'] = Variable<String>(location.value);
    }
    if (participantsJson.present) {
      map['participants_json'] = Variable<String>(participantsJson.value);
    }
    if (confirmationsJson.present) {
      map['confirmations_json'] = Variable<String>(confirmationsJson.value);
    }
    if (cancellationJson.present) {
      map['cancellation_json'] = Variable<String>(cancellationJson.value);
    }
    if (rescheduleJson.present) {
      map['reschedule_json'] = Variable<String>(rescheduleJson.value);
    }
    if (confirmedAt.present) {
      map['confirmed_at'] = Variable<DateTime>(confirmedAt.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt.value);
    }
    if (isDirty.present) {
      map['is_dirty'] = Variable<bool>(isDirty.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalEventOccurrencesCompanion(')
          ..write('id: $id, ')
          ..write('eventId: $eventId, ')
          ..write('groupId: $groupId, ')
          ..write('eventTitle: $eventTitle, ')
          ..write('eventCategory: $eventCategory, ')
          ..write('scheduledTime: $scheduledTime, ')
          ..write('isAllDay: $isAllDay, ')
          ..write('status: $status, ')
          ..write('description: $description, ')
          ..write('location: $location, ')
          ..write('participantsJson: $participantsJson, ')
          ..write('confirmationsJson: $confirmationsJson, ')
          ..write('cancellationJson: $cancellationJson, ')
          ..write('rescheduleJson: $rescheduleJson, ')
          ..write('confirmedAt: $confirmedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('isDirty: $isDirty, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalRoutinesTable extends LocalRoutines
    with TableInfo<$LocalRoutinesTable, LocalRoutineData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalRoutinesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _groupIdMeta =
      const VerificationMeta('groupId');
  @override
  late final GeneratedColumn<String> groupId = GeneratedColumn<String>(
      'group_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _patientIdMeta =
      const VerificationMeta('patientId');
  @override
  late final GeneratedColumn<String> patientId = GeneratedColumn<String>(
      'patient_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _goalMeta = const VerificationMeta('goal');
  @override
  late final GeneratedColumn<String> goal = GeneratedColumn<String>(
      'goal', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _categoryMeta =
      const VerificationMeta('category');
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
      'category', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('personalCare'));
  static const VerificationMeta _stepsJsonMeta =
      const VerificationMeta('stepsJson');
  @override
  late final GeneratedColumn<String> stepsJson = GeneratedColumn<String>(
      'steps_json', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('[]'));
  static const VerificationMeta _frequencyJsonMeta =
      const VerificationMeta('frequencyJson');
  @override
  late final GeneratedColumn<String> frequencyJson = GeneratedColumn<String>(
      'frequency_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
      'is_active', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_active" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _startDateMeta =
      const VerificationMeta('startDate');
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
      'start_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _timeZoneMeta =
      const VerificationMeta('timeZone');
  @override
  late final GeneratedColumn<String> timeZone = GeneratedColumn<String>(
      'time_zone', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _occurrencesGeneratedUntilMeta =
      const VerificationMeta('occurrencesGeneratedUntil');
  @override
  late final GeneratedColumn<DateTime> occurrencesGeneratedUntil =
      GeneratedColumn<DateTime>(
          'occurrences_generated_until', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _endDateMeta =
      const VerificationMeta('endDate');
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
      'end_date', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _participantsJsonMeta =
      const VerificationMeta('participantsJson');
  @override
  late final GeneratedColumn<String> participantsJson = GeneratedColumn<String>(
      'participants_json', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('[]'));
  static const VerificationMeta _positiveReinforcementMeta =
      const VerificationMeta('positiveReinforcement');
  @override
  late final GeneratedColumn<String> positiveReinforcement =
      GeneratedColumn<String>('positive_reinforcement', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _reminderMinutesBeforeMeta =
      const VerificationMeta('reminderMinutesBefore');
  @override
  late final GeneratedColumn<int> reminderMinutesBefore = GeneratedColumn<int>(
      'reminder_minutes_before', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(15));
  static const VerificationMeta _useAlarmMeta =
      const VerificationMeta('useAlarm');
  @override
  late final GeneratedColumn<bool> useAlarm = GeneratedColumn<bool>(
      'use_alarm', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("use_alarm" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _createdByMeta =
      const VerificationMeta('createdBy');
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
      'created_by', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _lastSyncedAtMeta =
      const VerificationMeta('lastSyncedAt');
  @override
  late final GeneratedColumn<DateTime> lastSyncedAt = GeneratedColumn<DateTime>(
      'last_synced_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _isDirtyMeta =
      const VerificationMeta('isDirty');
  @override
  late final GeneratedColumn<bool> isDirty = GeneratedColumn<bool>(
      'is_dirty', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_dirty" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('synced'));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        groupId,
        patientId,
        title,
        goal,
        category,
        stepsJson,
        frequencyJson,
        isActive,
        createdAt,
        startDate,
        timeZone,
        occurrencesGeneratedUntil,
        endDate,
        participantsJson,
        positiveReinforcement,
        reminderMinutesBefore,
        useAlarm,
        createdBy,
        lastSyncedAt,
        isDirty,
        syncStatus
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_routines';
  @override
  VerificationContext validateIntegrity(Insertable<LocalRoutineData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('group_id')) {
      context.handle(_groupIdMeta,
          groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta));
    } else if (isInserting) {
      context.missing(_groupIdMeta);
    }
    if (data.containsKey('patient_id')) {
      context.handle(_patientIdMeta,
          patientId.isAcceptableOrUnknown(data['patient_id']!, _patientIdMeta));
    } else if (isInserting) {
      context.missing(_patientIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('goal')) {
      context.handle(
          _goalMeta, goal.isAcceptableOrUnknown(data['goal']!, _goalMeta));
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    }
    if (data.containsKey('steps_json')) {
      context.handle(_stepsJsonMeta,
          stepsJson.isAcceptableOrUnknown(data['steps_json']!, _stepsJsonMeta));
    }
    if (data.containsKey('frequency_json')) {
      context.handle(
          _frequencyJsonMeta,
          frequencyJson.isAcceptableOrUnknown(
              data['frequency_json']!, _frequencyJsonMeta));
    } else if (isInserting) {
      context.missing(_frequencyJsonMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(_startDateMeta,
          startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta));
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('time_zone')) {
      context.handle(_timeZoneMeta,
          timeZone.isAcceptableOrUnknown(data['time_zone']!, _timeZoneMeta));
    } else if (isInserting) {
      context.missing(_timeZoneMeta);
    }
    if (data.containsKey('occurrences_generated_until')) {
      context.handle(
          _occurrencesGeneratedUntilMeta,
          occurrencesGeneratedUntil.isAcceptableOrUnknown(
              data['occurrences_generated_until']!,
              _occurrencesGeneratedUntilMeta));
    }
    if (data.containsKey('end_date')) {
      context.handle(_endDateMeta,
          endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta));
    }
    if (data.containsKey('participants_json')) {
      context.handle(
          _participantsJsonMeta,
          participantsJson.isAcceptableOrUnknown(
              data['participants_json']!, _participantsJsonMeta));
    }
    if (data.containsKey('positive_reinforcement')) {
      context.handle(
          _positiveReinforcementMeta,
          positiveReinforcement.isAcceptableOrUnknown(
              data['positive_reinforcement']!, _positiveReinforcementMeta));
    }
    if (data.containsKey('reminder_minutes_before')) {
      context.handle(
          _reminderMinutesBeforeMeta,
          reminderMinutesBefore.isAcceptableOrUnknown(
              data['reminder_minutes_before']!, _reminderMinutesBeforeMeta));
    }
    if (data.containsKey('use_alarm')) {
      context.handle(_useAlarmMeta,
          useAlarm.isAcceptableOrUnknown(data['use_alarm']!, _useAlarmMeta));
    }
    if (data.containsKey('created_by')) {
      context.handle(_createdByMeta,
          createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta));
    } else if (isInserting) {
      context.missing(_createdByMeta);
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
          _lastSyncedAtMeta,
          lastSyncedAt.isAcceptableOrUnknown(
              data['last_synced_at']!, _lastSyncedAtMeta));
    } else if (isInserting) {
      context.missing(_lastSyncedAtMeta);
    }
    if (data.containsKey('is_dirty')) {
      context.handle(_isDirtyMeta,
          isDirty.isAcceptableOrUnknown(data['is_dirty']!, _isDirtyMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalRoutineData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalRoutineData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      groupId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}group_id'])!,
      patientId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}patient_id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      goal: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}goal']),
      category: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category'])!,
      stepsJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}steps_json'])!,
      frequencyJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}frequency_json'])!,
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_active'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      startDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}start_date'])!,
      timeZone: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}time_zone'])!,
      occurrencesGeneratedUntil: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime,
          data['${effectivePrefix}occurrences_generated_until']),
      endDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}end_date']),
      participantsJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}participants_json'])!,
      positiveReinforcement: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}positive_reinforcement']),
      reminderMinutesBefore: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}reminder_minutes_before'])!,
      useAlarm: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}use_alarm'])!,
      createdBy: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}created_by'])!,
      lastSyncedAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_synced_at'])!,
      isDirty: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_dirty'])!,
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
    );
  }

  @override
  $LocalRoutinesTable createAlias(String alias) {
    return $LocalRoutinesTable(attachedDatabase, alias);
  }
}

class LocalRoutineData extends DataClass
    implements Insertable<LocalRoutineData> {
  final String id;
  final String groupId;
  final String patientId;
  final String title;
  final String? goal;
  final String category;
  final String stepsJson;
  final String frequencyJson;
  final bool isActive;
  final DateTime createdAt;
  final DateTime startDate;
  final String timeZone;
  final DateTime? occurrencesGeneratedUntil;
  final DateTime? endDate;
  final String participantsJson;
  final String? positiveReinforcement;
  final int reminderMinutesBefore;
  final bool useAlarm;
  final String createdBy;
  final DateTime lastSyncedAt;
  final bool isDirty;
  final String syncStatus;
  const LocalRoutineData(
      {required this.id,
      required this.groupId,
      required this.patientId,
      required this.title,
      this.goal,
      required this.category,
      required this.stepsJson,
      required this.frequencyJson,
      required this.isActive,
      required this.createdAt,
      required this.startDate,
      required this.timeZone,
      this.occurrencesGeneratedUntil,
      this.endDate,
      required this.participantsJson,
      this.positiveReinforcement,
      required this.reminderMinutesBefore,
      required this.useAlarm,
      required this.createdBy,
      required this.lastSyncedAt,
      required this.isDirty,
      required this.syncStatus});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['group_id'] = Variable<String>(groupId);
    map['patient_id'] = Variable<String>(patientId);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || goal != null) {
      map['goal'] = Variable<String>(goal);
    }
    map['category'] = Variable<String>(category);
    map['steps_json'] = Variable<String>(stepsJson);
    map['frequency_json'] = Variable<String>(frequencyJson);
    map['is_active'] = Variable<bool>(isActive);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['start_date'] = Variable<DateTime>(startDate);
    map['time_zone'] = Variable<String>(timeZone);
    if (!nullToAbsent || occurrencesGeneratedUntil != null) {
      map['occurrences_generated_until'] =
          Variable<DateTime>(occurrencesGeneratedUntil);
    }
    if (!nullToAbsent || endDate != null) {
      map['end_date'] = Variable<DateTime>(endDate);
    }
    map['participants_json'] = Variable<String>(participantsJson);
    if (!nullToAbsent || positiveReinforcement != null) {
      map['positive_reinforcement'] = Variable<String>(positiveReinforcement);
    }
    map['reminder_minutes_before'] = Variable<int>(reminderMinutesBefore);
    map['use_alarm'] = Variable<bool>(useAlarm);
    map['created_by'] = Variable<String>(createdBy);
    map['last_synced_at'] = Variable<DateTime>(lastSyncedAt);
    map['is_dirty'] = Variable<bool>(isDirty);
    map['sync_status'] = Variable<String>(syncStatus);
    return map;
  }

  LocalRoutinesCompanion toCompanion(bool nullToAbsent) {
    return LocalRoutinesCompanion(
      id: Value(id),
      groupId: Value(groupId),
      patientId: Value(patientId),
      title: Value(title),
      goal: goal == null && nullToAbsent ? const Value.absent() : Value(goal),
      category: Value(category),
      stepsJson: Value(stepsJson),
      frequencyJson: Value(frequencyJson),
      isActive: Value(isActive),
      createdAt: Value(createdAt),
      startDate: Value(startDate),
      timeZone: Value(timeZone),
      occurrencesGeneratedUntil:
          occurrencesGeneratedUntil == null && nullToAbsent
              ? const Value.absent()
              : Value(occurrencesGeneratedUntil),
      endDate: endDate == null && nullToAbsent
          ? const Value.absent()
          : Value(endDate),
      participantsJson: Value(participantsJson),
      positiveReinforcement: positiveReinforcement == null && nullToAbsent
          ? const Value.absent()
          : Value(positiveReinforcement),
      reminderMinutesBefore: Value(reminderMinutesBefore),
      useAlarm: Value(useAlarm),
      createdBy: Value(createdBy),
      lastSyncedAt: Value(lastSyncedAt),
      isDirty: Value(isDirty),
      syncStatus: Value(syncStatus),
    );
  }

  factory LocalRoutineData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalRoutineData(
      id: serializer.fromJson<String>(json['id']),
      groupId: serializer.fromJson<String>(json['groupId']),
      patientId: serializer.fromJson<String>(json['patientId']),
      title: serializer.fromJson<String>(json['title']),
      goal: serializer.fromJson<String?>(json['goal']),
      category: serializer.fromJson<String>(json['category']),
      stepsJson: serializer.fromJson<String>(json['stepsJson']),
      frequencyJson: serializer.fromJson<String>(json['frequencyJson']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      timeZone: serializer.fromJson<String>(json['timeZone']),
      occurrencesGeneratedUntil:
          serializer.fromJson<DateTime?>(json['occurrencesGeneratedUntil']),
      endDate: serializer.fromJson<DateTime?>(json['endDate']),
      participantsJson: serializer.fromJson<String>(json['participantsJson']),
      positiveReinforcement:
          serializer.fromJson<String?>(json['positiveReinforcement']),
      reminderMinutesBefore:
          serializer.fromJson<int>(json['reminderMinutesBefore']),
      useAlarm: serializer.fromJson<bool>(json['useAlarm']),
      createdBy: serializer.fromJson<String>(json['createdBy']),
      lastSyncedAt: serializer.fromJson<DateTime>(json['lastSyncedAt']),
      isDirty: serializer.fromJson<bool>(json['isDirty']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'groupId': serializer.toJson<String>(groupId),
      'patientId': serializer.toJson<String>(patientId),
      'title': serializer.toJson<String>(title),
      'goal': serializer.toJson<String?>(goal),
      'category': serializer.toJson<String>(category),
      'stepsJson': serializer.toJson<String>(stepsJson),
      'frequencyJson': serializer.toJson<String>(frequencyJson),
      'isActive': serializer.toJson<bool>(isActive),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'startDate': serializer.toJson<DateTime>(startDate),
      'timeZone': serializer.toJson<String>(timeZone),
      'occurrencesGeneratedUntil':
          serializer.toJson<DateTime?>(occurrencesGeneratedUntil),
      'endDate': serializer.toJson<DateTime?>(endDate),
      'participantsJson': serializer.toJson<String>(participantsJson),
      'positiveReinforcement':
          serializer.toJson<String?>(positiveReinforcement),
      'reminderMinutesBefore': serializer.toJson<int>(reminderMinutesBefore),
      'useAlarm': serializer.toJson<bool>(useAlarm),
      'createdBy': serializer.toJson<String>(createdBy),
      'lastSyncedAt': serializer.toJson<DateTime>(lastSyncedAt),
      'isDirty': serializer.toJson<bool>(isDirty),
      'syncStatus': serializer.toJson<String>(syncStatus),
    };
  }

  LocalRoutineData copyWith(
          {String? id,
          String? groupId,
          String? patientId,
          String? title,
          Value<String?> goal = const Value.absent(),
          String? category,
          String? stepsJson,
          String? frequencyJson,
          bool? isActive,
          DateTime? createdAt,
          DateTime? startDate,
          String? timeZone,
          Value<DateTime?> occurrencesGeneratedUntil = const Value.absent(),
          Value<DateTime?> endDate = const Value.absent(),
          String? participantsJson,
          Value<String?> positiveReinforcement = const Value.absent(),
          int? reminderMinutesBefore,
          bool? useAlarm,
          String? createdBy,
          DateTime? lastSyncedAt,
          bool? isDirty,
          String? syncStatus}) =>
      LocalRoutineData(
        id: id ?? this.id,
        groupId: groupId ?? this.groupId,
        patientId: patientId ?? this.patientId,
        title: title ?? this.title,
        goal: goal.present ? goal.value : this.goal,
        category: category ?? this.category,
        stepsJson: stepsJson ?? this.stepsJson,
        frequencyJson: frequencyJson ?? this.frequencyJson,
        isActive: isActive ?? this.isActive,
        createdAt: createdAt ?? this.createdAt,
        startDate: startDate ?? this.startDate,
        timeZone: timeZone ?? this.timeZone,
        occurrencesGeneratedUntil: occurrencesGeneratedUntil.present
            ? occurrencesGeneratedUntil.value
            : this.occurrencesGeneratedUntil,
        endDate: endDate.present ? endDate.value : this.endDate,
        participantsJson: participantsJson ?? this.participantsJson,
        positiveReinforcement: positiveReinforcement.present
            ? positiveReinforcement.value
            : this.positiveReinforcement,
        reminderMinutesBefore:
            reminderMinutesBefore ?? this.reminderMinutesBefore,
        useAlarm: useAlarm ?? this.useAlarm,
        createdBy: createdBy ?? this.createdBy,
        lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
        isDirty: isDirty ?? this.isDirty,
        syncStatus: syncStatus ?? this.syncStatus,
      );
  LocalRoutineData copyWithCompanion(LocalRoutinesCompanion data) {
    return LocalRoutineData(
      id: data.id.present ? data.id.value : this.id,
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      patientId: data.patientId.present ? data.patientId.value : this.patientId,
      title: data.title.present ? data.title.value : this.title,
      goal: data.goal.present ? data.goal.value : this.goal,
      category: data.category.present ? data.category.value : this.category,
      stepsJson: data.stepsJson.present ? data.stepsJson.value : this.stepsJson,
      frequencyJson: data.frequencyJson.present
          ? data.frequencyJson.value
          : this.frequencyJson,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      timeZone: data.timeZone.present ? data.timeZone.value : this.timeZone,
      occurrencesGeneratedUntil: data.occurrencesGeneratedUntil.present
          ? data.occurrencesGeneratedUntil.value
          : this.occurrencesGeneratedUntil,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      participantsJson: data.participantsJson.present
          ? data.participantsJson.value
          : this.participantsJson,
      positiveReinforcement: data.positiveReinforcement.present
          ? data.positiveReinforcement.value
          : this.positiveReinforcement,
      reminderMinutesBefore: data.reminderMinutesBefore.present
          ? data.reminderMinutesBefore.value
          : this.reminderMinutesBefore,
      useAlarm: data.useAlarm.present ? data.useAlarm.value : this.useAlarm,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
      isDirty: data.isDirty.present ? data.isDirty.value : this.isDirty,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalRoutineData(')
          ..write('id: $id, ')
          ..write('groupId: $groupId, ')
          ..write('patientId: $patientId, ')
          ..write('title: $title, ')
          ..write('goal: $goal, ')
          ..write('category: $category, ')
          ..write('stepsJson: $stepsJson, ')
          ..write('frequencyJson: $frequencyJson, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('startDate: $startDate, ')
          ..write('timeZone: $timeZone, ')
          ..write('occurrencesGeneratedUntil: $occurrencesGeneratedUntil, ')
          ..write('endDate: $endDate, ')
          ..write('participantsJson: $participantsJson, ')
          ..write('positiveReinforcement: $positiveReinforcement, ')
          ..write('reminderMinutesBefore: $reminderMinutesBefore, ')
          ..write('useAlarm: $useAlarm, ')
          ..write('createdBy: $createdBy, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('isDirty: $isDirty, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
        id,
        groupId,
        patientId,
        title,
        goal,
        category,
        stepsJson,
        frequencyJson,
        isActive,
        createdAt,
        startDate,
        timeZone,
        occurrencesGeneratedUntil,
        endDate,
        participantsJson,
        positiveReinforcement,
        reminderMinutesBefore,
        useAlarm,
        createdBy,
        lastSyncedAt,
        isDirty,
        syncStatus
      ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalRoutineData &&
          other.id == this.id &&
          other.groupId == this.groupId &&
          other.patientId == this.patientId &&
          other.title == this.title &&
          other.goal == this.goal &&
          other.category == this.category &&
          other.stepsJson == this.stepsJson &&
          other.frequencyJson == this.frequencyJson &&
          other.isActive == this.isActive &&
          other.createdAt == this.createdAt &&
          other.startDate == this.startDate &&
          other.timeZone == this.timeZone &&
          other.occurrencesGeneratedUntil == this.occurrencesGeneratedUntil &&
          other.endDate == this.endDate &&
          other.participantsJson == this.participantsJson &&
          other.positiveReinforcement == this.positiveReinforcement &&
          other.reminderMinutesBefore == this.reminderMinutesBefore &&
          other.useAlarm == this.useAlarm &&
          other.createdBy == this.createdBy &&
          other.lastSyncedAt == this.lastSyncedAt &&
          other.isDirty == this.isDirty &&
          other.syncStatus == this.syncStatus);
}

class LocalRoutinesCompanion extends UpdateCompanion<LocalRoutineData> {
  final Value<String> id;
  final Value<String> groupId;
  final Value<String> patientId;
  final Value<String> title;
  final Value<String?> goal;
  final Value<String> category;
  final Value<String> stepsJson;
  final Value<String> frequencyJson;
  final Value<bool> isActive;
  final Value<DateTime> createdAt;
  final Value<DateTime> startDate;
  final Value<String> timeZone;
  final Value<DateTime?> occurrencesGeneratedUntil;
  final Value<DateTime?> endDate;
  final Value<String> participantsJson;
  final Value<String?> positiveReinforcement;
  final Value<int> reminderMinutesBefore;
  final Value<bool> useAlarm;
  final Value<String> createdBy;
  final Value<DateTime> lastSyncedAt;
  final Value<bool> isDirty;
  final Value<String> syncStatus;
  final Value<int> rowid;
  const LocalRoutinesCompanion({
    this.id = const Value.absent(),
    this.groupId = const Value.absent(),
    this.patientId = const Value.absent(),
    this.title = const Value.absent(),
    this.goal = const Value.absent(),
    this.category = const Value.absent(),
    this.stepsJson = const Value.absent(),
    this.frequencyJson = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.startDate = const Value.absent(),
    this.timeZone = const Value.absent(),
    this.occurrencesGeneratedUntil = const Value.absent(),
    this.endDate = const Value.absent(),
    this.participantsJson = const Value.absent(),
    this.positiveReinforcement = const Value.absent(),
    this.reminderMinutesBefore = const Value.absent(),
    this.useAlarm = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.isDirty = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalRoutinesCompanion.insert({
    required String id,
    required String groupId,
    required String patientId,
    required String title,
    this.goal = const Value.absent(),
    this.category = const Value.absent(),
    this.stepsJson = const Value.absent(),
    required String frequencyJson,
    this.isActive = const Value.absent(),
    required DateTime createdAt,
    required DateTime startDate,
    required String timeZone,
    this.occurrencesGeneratedUntil = const Value.absent(),
    this.endDate = const Value.absent(),
    this.participantsJson = const Value.absent(),
    this.positiveReinforcement = const Value.absent(),
    this.reminderMinutesBefore = const Value.absent(),
    this.useAlarm = const Value.absent(),
    required String createdBy,
    required DateTime lastSyncedAt,
    this.isDirty = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        groupId = Value(groupId),
        patientId = Value(patientId),
        title = Value(title),
        frequencyJson = Value(frequencyJson),
        createdAt = Value(createdAt),
        startDate = Value(startDate),
        timeZone = Value(timeZone),
        createdBy = Value(createdBy),
        lastSyncedAt = Value(lastSyncedAt);
  static Insertable<LocalRoutineData> custom({
    Expression<String>? id,
    Expression<String>? groupId,
    Expression<String>? patientId,
    Expression<String>? title,
    Expression<String>? goal,
    Expression<String>? category,
    Expression<String>? stepsJson,
    Expression<String>? frequencyJson,
    Expression<bool>? isActive,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? startDate,
    Expression<String>? timeZone,
    Expression<DateTime>? occurrencesGeneratedUntil,
    Expression<DateTime>? endDate,
    Expression<String>? participantsJson,
    Expression<String>? positiveReinforcement,
    Expression<int>? reminderMinutesBefore,
    Expression<bool>? useAlarm,
    Expression<String>? createdBy,
    Expression<DateTime>? lastSyncedAt,
    Expression<bool>? isDirty,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (groupId != null) 'group_id': groupId,
      if (patientId != null) 'patient_id': patientId,
      if (title != null) 'title': title,
      if (goal != null) 'goal': goal,
      if (category != null) 'category': category,
      if (stepsJson != null) 'steps_json': stepsJson,
      if (frequencyJson != null) 'frequency_json': frequencyJson,
      if (isActive != null) 'is_active': isActive,
      if (createdAt != null) 'created_at': createdAt,
      if (startDate != null) 'start_date': startDate,
      if (timeZone != null) 'time_zone': timeZone,
      if (occurrencesGeneratedUntil != null)
        'occurrences_generated_until': occurrencesGeneratedUntil,
      if (endDate != null) 'end_date': endDate,
      if (participantsJson != null) 'participants_json': participantsJson,
      if (positiveReinforcement != null)
        'positive_reinforcement': positiveReinforcement,
      if (reminderMinutesBefore != null)
        'reminder_minutes_before': reminderMinutesBefore,
      if (useAlarm != null) 'use_alarm': useAlarm,
      if (createdBy != null) 'created_by': createdBy,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (isDirty != null) 'is_dirty': isDirty,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalRoutinesCompanion copyWith(
      {Value<String>? id,
      Value<String>? groupId,
      Value<String>? patientId,
      Value<String>? title,
      Value<String?>? goal,
      Value<String>? category,
      Value<String>? stepsJson,
      Value<String>? frequencyJson,
      Value<bool>? isActive,
      Value<DateTime>? createdAt,
      Value<DateTime>? startDate,
      Value<String>? timeZone,
      Value<DateTime?>? occurrencesGeneratedUntil,
      Value<DateTime?>? endDate,
      Value<String>? participantsJson,
      Value<String?>? positiveReinforcement,
      Value<int>? reminderMinutesBefore,
      Value<bool>? useAlarm,
      Value<String>? createdBy,
      Value<DateTime>? lastSyncedAt,
      Value<bool>? isDirty,
      Value<String>? syncStatus,
      Value<int>? rowid}) {
    return LocalRoutinesCompanion(
      id: id ?? this.id,
      groupId: groupId ?? this.groupId,
      patientId: patientId ?? this.patientId,
      title: title ?? this.title,
      goal: goal ?? this.goal,
      category: category ?? this.category,
      stepsJson: stepsJson ?? this.stepsJson,
      frequencyJson: frequencyJson ?? this.frequencyJson,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      startDate: startDate ?? this.startDate,
      timeZone: timeZone ?? this.timeZone,
      occurrencesGeneratedUntil:
          occurrencesGeneratedUntil ?? this.occurrencesGeneratedUntil,
      endDate: endDate ?? this.endDate,
      participantsJson: participantsJson ?? this.participantsJson,
      positiveReinforcement:
          positiveReinforcement ?? this.positiveReinforcement,
      reminderMinutesBefore:
          reminderMinutesBefore ?? this.reminderMinutesBefore,
      useAlarm: useAlarm ?? this.useAlarm,
      createdBy: createdBy ?? this.createdBy,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      isDirty: isDirty ?? this.isDirty,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (groupId.present) {
      map['group_id'] = Variable<String>(groupId.value);
    }
    if (patientId.present) {
      map['patient_id'] = Variable<String>(patientId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (goal.present) {
      map['goal'] = Variable<String>(goal.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (stepsJson.present) {
      map['steps_json'] = Variable<String>(stepsJson.value);
    }
    if (frequencyJson.present) {
      map['frequency_json'] = Variable<String>(frequencyJson.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (timeZone.present) {
      map['time_zone'] = Variable<String>(timeZone.value);
    }
    if (occurrencesGeneratedUntil.present) {
      map['occurrences_generated_until'] =
          Variable<DateTime>(occurrencesGeneratedUntil.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (participantsJson.present) {
      map['participants_json'] = Variable<String>(participantsJson.value);
    }
    if (positiveReinforcement.present) {
      map['positive_reinforcement'] =
          Variable<String>(positiveReinforcement.value);
    }
    if (reminderMinutesBefore.present) {
      map['reminder_minutes_before'] =
          Variable<int>(reminderMinutesBefore.value);
    }
    if (useAlarm.present) {
      map['use_alarm'] = Variable<bool>(useAlarm.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt.value);
    }
    if (isDirty.present) {
      map['is_dirty'] = Variable<bool>(isDirty.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalRoutinesCompanion(')
          ..write('id: $id, ')
          ..write('groupId: $groupId, ')
          ..write('patientId: $patientId, ')
          ..write('title: $title, ')
          ..write('goal: $goal, ')
          ..write('category: $category, ')
          ..write('stepsJson: $stepsJson, ')
          ..write('frequencyJson: $frequencyJson, ')
          ..write('isActive: $isActive, ')
          ..write('createdAt: $createdAt, ')
          ..write('startDate: $startDate, ')
          ..write('timeZone: $timeZone, ')
          ..write('occurrencesGeneratedUntil: $occurrencesGeneratedUntil, ')
          ..write('endDate: $endDate, ')
          ..write('participantsJson: $participantsJson, ')
          ..write('positiveReinforcement: $positiveReinforcement, ')
          ..write('reminderMinutesBefore: $reminderMinutesBefore, ')
          ..write('useAlarm: $useAlarm, ')
          ..write('createdBy: $createdBy, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('isDirty: $isDirty, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalRoutineOccurrencesTable extends LocalRoutineOccurrences
    with TableInfo<$LocalRoutineOccurrencesTable, LocalRoutineOccurrenceData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalRoutineOccurrencesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _routineIdMeta =
      const VerificationMeta('routineId');
  @override
  late final GeneratedColumn<String> routineId = GeneratedColumn<String>(
      'routine_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _groupIdMeta =
      const VerificationMeta('groupId');
  @override
  late final GeneratedColumn<String> groupId = GeneratedColumn<String>(
      'group_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _patientIdMeta =
      const VerificationMeta('patientId');
  @override
  late final GeneratedColumn<String> patientId = GeneratedColumn<String>(
      'patient_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _routineTitleMeta =
      const VerificationMeta('routineTitle');
  @override
  late final GeneratedColumn<String> routineTitle = GeneratedColumn<String>(
      'routine_title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _routineCategoryMeta =
      const VerificationMeta('routineCategory');
  @override
  late final GeneratedColumn<String> routineCategory = GeneratedColumn<String>(
      'routine_category', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _scheduledTimeMeta =
      const VerificationMeta('scheduledTime');
  @override
  late final GeneratedColumn<DateTime> scheduledTime =
      GeneratedColumn<DateTime>('scheduled_time', aliasedName, false,
          type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('scheduled'));
  static const VerificationMeta _goalMeta = const VerificationMeta('goal');
  @override
  late final GeneratedColumn<String> goal = GeneratedColumn<String>(
      'goal', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _participantsJsonMeta =
      const VerificationMeta('participantsJson');
  @override
  late final GeneratedColumn<String> participantsJson = GeneratedColumn<String>(
      'participants_json', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('[]'));
  static const VerificationMeta _positiveReinforcementMeta =
      const VerificationMeta('positiveReinforcement');
  @override
  late final GeneratedColumn<String> positiveReinforcement =
      GeneratedColumn<String>('positive_reinforcement', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _confirmationsJsonMeta =
      const VerificationMeta('confirmationsJson');
  @override
  late final GeneratedColumn<String> confirmationsJson =
      GeneratedColumn<String>('confirmations_json', aliasedName, false,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultValue: const Constant('[]'));
  static const VerificationMeta _cancellationJsonMeta =
      const VerificationMeta('cancellationJson');
  @override
  late final GeneratedColumn<String> cancellationJson = GeneratedColumn<String>(
      'cancellation_json', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _rescheduleJsonMeta =
      const VerificationMeta('rescheduleJson');
  @override
  late final GeneratedColumn<String> rescheduleJson = GeneratedColumn<String>(
      'reschedule_json', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _confirmedAtMeta =
      const VerificationMeta('confirmedAt');
  @override
  late final GeneratedColumn<DateTime> confirmedAt = GeneratedColumn<DateTime>(
      'confirmed_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _completedAtMeta =
      const VerificationMeta('completedAt');
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
      'completed_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _lastSyncedAtMeta =
      const VerificationMeta('lastSyncedAt');
  @override
  late final GeneratedColumn<DateTime> lastSyncedAt = GeneratedColumn<DateTime>(
      'last_synced_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _isDirtyMeta =
      const VerificationMeta('isDirty');
  @override
  late final GeneratedColumn<bool> isDirty = GeneratedColumn<bool>(
      'is_dirty', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_dirty" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _syncStatusMeta =
      const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
      'sync_status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('synced'));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        routineId,
        groupId,
        patientId,
        routineTitle,
        routineCategory,
        scheduledTime,
        status,
        goal,
        participantsJson,
        positiveReinforcement,
        confirmationsJson,
        cancellationJson,
        rescheduleJson,
        confirmedAt,
        completedAt,
        lastSyncedAt,
        isDirty,
        syncStatus
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_routine_occurrences';
  @override
  VerificationContext validateIntegrity(
      Insertable<LocalRoutineOccurrenceData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('routine_id')) {
      context.handle(_routineIdMeta,
          routineId.isAcceptableOrUnknown(data['routine_id']!, _routineIdMeta));
    } else if (isInserting) {
      context.missing(_routineIdMeta);
    }
    if (data.containsKey('group_id')) {
      context.handle(_groupIdMeta,
          groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta));
    } else if (isInserting) {
      context.missing(_groupIdMeta);
    }
    if (data.containsKey('patient_id')) {
      context.handle(_patientIdMeta,
          patientId.isAcceptableOrUnknown(data['patient_id']!, _patientIdMeta));
    } else if (isInserting) {
      context.missing(_patientIdMeta);
    }
    if (data.containsKey('routine_title')) {
      context.handle(
          _routineTitleMeta,
          routineTitle.isAcceptableOrUnknown(
              data['routine_title']!, _routineTitleMeta));
    } else if (isInserting) {
      context.missing(_routineTitleMeta);
    }
    if (data.containsKey('routine_category')) {
      context.handle(
          _routineCategoryMeta,
          routineCategory.isAcceptableOrUnknown(
              data['routine_category']!, _routineCategoryMeta));
    } else if (isInserting) {
      context.missing(_routineCategoryMeta);
    }
    if (data.containsKey('scheduled_time')) {
      context.handle(
          _scheduledTimeMeta,
          scheduledTime.isAcceptableOrUnknown(
              data['scheduled_time']!, _scheduledTimeMeta));
    } else if (isInserting) {
      context.missing(_scheduledTimeMeta);
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('goal')) {
      context.handle(
          _goalMeta, goal.isAcceptableOrUnknown(data['goal']!, _goalMeta));
    }
    if (data.containsKey('participants_json')) {
      context.handle(
          _participantsJsonMeta,
          participantsJson.isAcceptableOrUnknown(
              data['participants_json']!, _participantsJsonMeta));
    }
    if (data.containsKey('positive_reinforcement')) {
      context.handle(
          _positiveReinforcementMeta,
          positiveReinforcement.isAcceptableOrUnknown(
              data['positive_reinforcement']!, _positiveReinforcementMeta));
    }
    if (data.containsKey('confirmations_json')) {
      context.handle(
          _confirmationsJsonMeta,
          confirmationsJson.isAcceptableOrUnknown(
              data['confirmations_json']!, _confirmationsJsonMeta));
    }
    if (data.containsKey('cancellation_json')) {
      context.handle(
          _cancellationJsonMeta,
          cancellationJson.isAcceptableOrUnknown(
              data['cancellation_json']!, _cancellationJsonMeta));
    }
    if (data.containsKey('reschedule_json')) {
      context.handle(
          _rescheduleJsonMeta,
          rescheduleJson.isAcceptableOrUnknown(
              data['reschedule_json']!, _rescheduleJsonMeta));
    }
    if (data.containsKey('confirmed_at')) {
      context.handle(
          _confirmedAtMeta,
          confirmedAt.isAcceptableOrUnknown(
              data['confirmed_at']!, _confirmedAtMeta));
    }
    if (data.containsKey('completed_at')) {
      context.handle(
          _completedAtMeta,
          completedAt.isAcceptableOrUnknown(
              data['completed_at']!, _completedAtMeta));
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
          _lastSyncedAtMeta,
          lastSyncedAt.isAcceptableOrUnknown(
              data['last_synced_at']!, _lastSyncedAtMeta));
    } else if (isInserting) {
      context.missing(_lastSyncedAtMeta);
    }
    if (data.containsKey('is_dirty')) {
      context.handle(_isDirtyMeta,
          isDirty.isAcceptableOrUnknown(data['is_dirty']!, _isDirtyMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(
          _syncStatusMeta,
          syncStatus.isAcceptableOrUnknown(
              data['sync_status']!, _syncStatusMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalRoutineOccurrenceData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalRoutineOccurrenceData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      routineId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}routine_id'])!,
      groupId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}group_id'])!,
      patientId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}patient_id'])!,
      routineTitle: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}routine_title'])!,
      routineCategory: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}routine_category'])!,
      scheduledTime: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}scheduled_time'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      goal: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}goal']),
      participantsJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}participants_json'])!,
      positiveReinforcement: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}positive_reinforcement']),
      confirmationsJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}confirmations_json'])!,
      cancellationJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}cancellation_json']),
      rescheduleJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}reschedule_json']),
      confirmedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}confirmed_at']),
      completedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}completed_at']),
      lastSyncedAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_synced_at'])!,
      isDirty: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_dirty'])!,
      syncStatus: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
    );
  }

  @override
  $LocalRoutineOccurrencesTable createAlias(String alias) {
    return $LocalRoutineOccurrencesTable(attachedDatabase, alias);
  }
}

class LocalRoutineOccurrenceData extends DataClass
    implements Insertable<LocalRoutineOccurrenceData> {
  final String id;
  final String routineId;
  final String groupId;
  final String patientId;
  final String routineTitle;
  final String routineCategory;
  final DateTime scheduledTime;
  final String status;
  final String? goal;
  final String participantsJson;
  final String? positiveReinforcement;
  final String confirmationsJson;
  final String? cancellationJson;
  final String? rescheduleJson;
  final DateTime? confirmedAt;
  final DateTime? completedAt;
  final DateTime lastSyncedAt;
  final bool isDirty;
  final String syncStatus;
  const LocalRoutineOccurrenceData(
      {required this.id,
      required this.routineId,
      required this.groupId,
      required this.patientId,
      required this.routineTitle,
      required this.routineCategory,
      required this.scheduledTime,
      required this.status,
      this.goal,
      required this.participantsJson,
      this.positiveReinforcement,
      required this.confirmationsJson,
      this.cancellationJson,
      this.rescheduleJson,
      this.confirmedAt,
      this.completedAt,
      required this.lastSyncedAt,
      required this.isDirty,
      required this.syncStatus});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['routine_id'] = Variable<String>(routineId);
    map['group_id'] = Variable<String>(groupId);
    map['patient_id'] = Variable<String>(patientId);
    map['routine_title'] = Variable<String>(routineTitle);
    map['routine_category'] = Variable<String>(routineCategory);
    map['scheduled_time'] = Variable<DateTime>(scheduledTime);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || goal != null) {
      map['goal'] = Variable<String>(goal);
    }
    map['participants_json'] = Variable<String>(participantsJson);
    if (!nullToAbsent || positiveReinforcement != null) {
      map['positive_reinforcement'] = Variable<String>(positiveReinforcement);
    }
    map['confirmations_json'] = Variable<String>(confirmationsJson);
    if (!nullToAbsent || cancellationJson != null) {
      map['cancellation_json'] = Variable<String>(cancellationJson);
    }
    if (!nullToAbsent || rescheduleJson != null) {
      map['reschedule_json'] = Variable<String>(rescheduleJson);
    }
    if (!nullToAbsent || confirmedAt != null) {
      map['confirmed_at'] = Variable<DateTime>(confirmedAt);
    }
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    map['last_synced_at'] = Variable<DateTime>(lastSyncedAt);
    map['is_dirty'] = Variable<bool>(isDirty);
    map['sync_status'] = Variable<String>(syncStatus);
    return map;
  }

  LocalRoutineOccurrencesCompanion toCompanion(bool nullToAbsent) {
    return LocalRoutineOccurrencesCompanion(
      id: Value(id),
      routineId: Value(routineId),
      groupId: Value(groupId),
      patientId: Value(patientId),
      routineTitle: Value(routineTitle),
      routineCategory: Value(routineCategory),
      scheduledTime: Value(scheduledTime),
      status: Value(status),
      goal: goal == null && nullToAbsent ? const Value.absent() : Value(goal),
      participantsJson: Value(participantsJson),
      positiveReinforcement: positiveReinforcement == null && nullToAbsent
          ? const Value.absent()
          : Value(positiveReinforcement),
      confirmationsJson: Value(confirmationsJson),
      cancellationJson: cancellationJson == null && nullToAbsent
          ? const Value.absent()
          : Value(cancellationJson),
      rescheduleJson: rescheduleJson == null && nullToAbsent
          ? const Value.absent()
          : Value(rescheduleJson),
      confirmedAt: confirmedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(confirmedAt),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      lastSyncedAt: Value(lastSyncedAt),
      isDirty: Value(isDirty),
      syncStatus: Value(syncStatus),
    );
  }

  factory LocalRoutineOccurrenceData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalRoutineOccurrenceData(
      id: serializer.fromJson<String>(json['id']),
      routineId: serializer.fromJson<String>(json['routineId']),
      groupId: serializer.fromJson<String>(json['groupId']),
      patientId: serializer.fromJson<String>(json['patientId']),
      routineTitle: serializer.fromJson<String>(json['routineTitle']),
      routineCategory: serializer.fromJson<String>(json['routineCategory']),
      scheduledTime: serializer.fromJson<DateTime>(json['scheduledTime']),
      status: serializer.fromJson<String>(json['status']),
      goal: serializer.fromJson<String?>(json['goal']),
      participantsJson: serializer.fromJson<String>(json['participantsJson']),
      positiveReinforcement:
          serializer.fromJson<String?>(json['positiveReinforcement']),
      confirmationsJson: serializer.fromJson<String>(json['confirmationsJson']),
      cancellationJson: serializer.fromJson<String?>(json['cancellationJson']),
      rescheduleJson: serializer.fromJson<String?>(json['rescheduleJson']),
      confirmedAt: serializer.fromJson<DateTime?>(json['confirmedAt']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
      lastSyncedAt: serializer.fromJson<DateTime>(json['lastSyncedAt']),
      isDirty: serializer.fromJson<bool>(json['isDirty']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'routineId': serializer.toJson<String>(routineId),
      'groupId': serializer.toJson<String>(groupId),
      'patientId': serializer.toJson<String>(patientId),
      'routineTitle': serializer.toJson<String>(routineTitle),
      'routineCategory': serializer.toJson<String>(routineCategory),
      'scheduledTime': serializer.toJson<DateTime>(scheduledTime),
      'status': serializer.toJson<String>(status),
      'goal': serializer.toJson<String?>(goal),
      'participantsJson': serializer.toJson<String>(participantsJson),
      'positiveReinforcement':
          serializer.toJson<String?>(positiveReinforcement),
      'confirmationsJson': serializer.toJson<String>(confirmationsJson),
      'cancellationJson': serializer.toJson<String?>(cancellationJson),
      'rescheduleJson': serializer.toJson<String?>(rescheduleJson),
      'confirmedAt': serializer.toJson<DateTime?>(confirmedAt),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
      'lastSyncedAt': serializer.toJson<DateTime>(lastSyncedAt),
      'isDirty': serializer.toJson<bool>(isDirty),
      'syncStatus': serializer.toJson<String>(syncStatus),
    };
  }

  LocalRoutineOccurrenceData copyWith(
          {String? id,
          String? routineId,
          String? groupId,
          String? patientId,
          String? routineTitle,
          String? routineCategory,
          DateTime? scheduledTime,
          String? status,
          Value<String?> goal = const Value.absent(),
          String? participantsJson,
          Value<String?> positiveReinforcement = const Value.absent(),
          String? confirmationsJson,
          Value<String?> cancellationJson = const Value.absent(),
          Value<String?> rescheduleJson = const Value.absent(),
          Value<DateTime?> confirmedAt = const Value.absent(),
          Value<DateTime?> completedAt = const Value.absent(),
          DateTime? lastSyncedAt,
          bool? isDirty,
          String? syncStatus}) =>
      LocalRoutineOccurrenceData(
        id: id ?? this.id,
        routineId: routineId ?? this.routineId,
        groupId: groupId ?? this.groupId,
        patientId: patientId ?? this.patientId,
        routineTitle: routineTitle ?? this.routineTitle,
        routineCategory: routineCategory ?? this.routineCategory,
        scheduledTime: scheduledTime ?? this.scheduledTime,
        status: status ?? this.status,
        goal: goal.present ? goal.value : this.goal,
        participantsJson: participantsJson ?? this.participantsJson,
        positiveReinforcement: positiveReinforcement.present
            ? positiveReinforcement.value
            : this.positiveReinforcement,
        confirmationsJson: confirmationsJson ?? this.confirmationsJson,
        cancellationJson: cancellationJson.present
            ? cancellationJson.value
            : this.cancellationJson,
        rescheduleJson:
            rescheduleJson.present ? rescheduleJson.value : this.rescheduleJson,
        confirmedAt: confirmedAt.present ? confirmedAt.value : this.confirmedAt,
        completedAt: completedAt.present ? completedAt.value : this.completedAt,
        lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
        isDirty: isDirty ?? this.isDirty,
        syncStatus: syncStatus ?? this.syncStatus,
      );
  LocalRoutineOccurrenceData copyWithCompanion(
      LocalRoutineOccurrencesCompanion data) {
    return LocalRoutineOccurrenceData(
      id: data.id.present ? data.id.value : this.id,
      routineId: data.routineId.present ? data.routineId.value : this.routineId,
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      patientId: data.patientId.present ? data.patientId.value : this.patientId,
      routineTitle: data.routineTitle.present
          ? data.routineTitle.value
          : this.routineTitle,
      routineCategory: data.routineCategory.present
          ? data.routineCategory.value
          : this.routineCategory,
      scheduledTime: data.scheduledTime.present
          ? data.scheduledTime.value
          : this.scheduledTime,
      status: data.status.present ? data.status.value : this.status,
      goal: data.goal.present ? data.goal.value : this.goal,
      participantsJson: data.participantsJson.present
          ? data.participantsJson.value
          : this.participantsJson,
      positiveReinforcement: data.positiveReinforcement.present
          ? data.positiveReinforcement.value
          : this.positiveReinforcement,
      confirmationsJson: data.confirmationsJson.present
          ? data.confirmationsJson.value
          : this.confirmationsJson,
      cancellationJson: data.cancellationJson.present
          ? data.cancellationJson.value
          : this.cancellationJson,
      rescheduleJson: data.rescheduleJson.present
          ? data.rescheduleJson.value
          : this.rescheduleJson,
      confirmedAt:
          data.confirmedAt.present ? data.confirmedAt.value : this.confirmedAt,
      completedAt:
          data.completedAt.present ? data.completedAt.value : this.completedAt,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
      isDirty: data.isDirty.present ? data.isDirty.value : this.isDirty,
      syncStatus:
          data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalRoutineOccurrenceData(')
          ..write('id: $id, ')
          ..write('routineId: $routineId, ')
          ..write('groupId: $groupId, ')
          ..write('patientId: $patientId, ')
          ..write('routineTitle: $routineTitle, ')
          ..write('routineCategory: $routineCategory, ')
          ..write('scheduledTime: $scheduledTime, ')
          ..write('status: $status, ')
          ..write('goal: $goal, ')
          ..write('participantsJson: $participantsJson, ')
          ..write('positiveReinforcement: $positiveReinforcement, ')
          ..write('confirmationsJson: $confirmationsJson, ')
          ..write('cancellationJson: $cancellationJson, ')
          ..write('rescheduleJson: $rescheduleJson, ')
          ..write('confirmedAt: $confirmedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('isDirty: $isDirty, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      routineId,
      groupId,
      patientId,
      routineTitle,
      routineCategory,
      scheduledTime,
      status,
      goal,
      participantsJson,
      positiveReinforcement,
      confirmationsJson,
      cancellationJson,
      rescheduleJson,
      confirmedAt,
      completedAt,
      lastSyncedAt,
      isDirty,
      syncStatus);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalRoutineOccurrenceData &&
          other.id == this.id &&
          other.routineId == this.routineId &&
          other.groupId == this.groupId &&
          other.patientId == this.patientId &&
          other.routineTitle == this.routineTitle &&
          other.routineCategory == this.routineCategory &&
          other.scheduledTime == this.scheduledTime &&
          other.status == this.status &&
          other.goal == this.goal &&
          other.participantsJson == this.participantsJson &&
          other.positiveReinforcement == this.positiveReinforcement &&
          other.confirmationsJson == this.confirmationsJson &&
          other.cancellationJson == this.cancellationJson &&
          other.rescheduleJson == this.rescheduleJson &&
          other.confirmedAt == this.confirmedAt &&
          other.completedAt == this.completedAt &&
          other.lastSyncedAt == this.lastSyncedAt &&
          other.isDirty == this.isDirty &&
          other.syncStatus == this.syncStatus);
}

class LocalRoutineOccurrencesCompanion
    extends UpdateCompanion<LocalRoutineOccurrenceData> {
  final Value<String> id;
  final Value<String> routineId;
  final Value<String> groupId;
  final Value<String> patientId;
  final Value<String> routineTitle;
  final Value<String> routineCategory;
  final Value<DateTime> scheduledTime;
  final Value<String> status;
  final Value<String?> goal;
  final Value<String> participantsJson;
  final Value<String?> positiveReinforcement;
  final Value<String> confirmationsJson;
  final Value<String?> cancellationJson;
  final Value<String?> rescheduleJson;
  final Value<DateTime?> confirmedAt;
  final Value<DateTime?> completedAt;
  final Value<DateTime> lastSyncedAt;
  final Value<bool> isDirty;
  final Value<String> syncStatus;
  final Value<int> rowid;
  const LocalRoutineOccurrencesCompanion({
    this.id = const Value.absent(),
    this.routineId = const Value.absent(),
    this.groupId = const Value.absent(),
    this.patientId = const Value.absent(),
    this.routineTitle = const Value.absent(),
    this.routineCategory = const Value.absent(),
    this.scheduledTime = const Value.absent(),
    this.status = const Value.absent(),
    this.goal = const Value.absent(),
    this.participantsJson = const Value.absent(),
    this.positiveReinforcement = const Value.absent(),
    this.confirmationsJson = const Value.absent(),
    this.cancellationJson = const Value.absent(),
    this.rescheduleJson = const Value.absent(),
    this.confirmedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.isDirty = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalRoutineOccurrencesCompanion.insert({
    required String id,
    required String routineId,
    required String groupId,
    required String patientId,
    required String routineTitle,
    required String routineCategory,
    required DateTime scheduledTime,
    this.status = const Value.absent(),
    this.goal = const Value.absent(),
    this.participantsJson = const Value.absent(),
    this.positiveReinforcement = const Value.absent(),
    this.confirmationsJson = const Value.absent(),
    this.cancellationJson = const Value.absent(),
    this.rescheduleJson = const Value.absent(),
    this.confirmedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    required DateTime lastSyncedAt,
    this.isDirty = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        routineId = Value(routineId),
        groupId = Value(groupId),
        patientId = Value(patientId),
        routineTitle = Value(routineTitle),
        routineCategory = Value(routineCategory),
        scheduledTime = Value(scheduledTime),
        lastSyncedAt = Value(lastSyncedAt);
  static Insertable<LocalRoutineOccurrenceData> custom({
    Expression<String>? id,
    Expression<String>? routineId,
    Expression<String>? groupId,
    Expression<String>? patientId,
    Expression<String>? routineTitle,
    Expression<String>? routineCategory,
    Expression<DateTime>? scheduledTime,
    Expression<String>? status,
    Expression<String>? goal,
    Expression<String>? participantsJson,
    Expression<String>? positiveReinforcement,
    Expression<String>? confirmationsJson,
    Expression<String>? cancellationJson,
    Expression<String>? rescheduleJson,
    Expression<DateTime>? confirmedAt,
    Expression<DateTime>? completedAt,
    Expression<DateTime>? lastSyncedAt,
    Expression<bool>? isDirty,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (routineId != null) 'routine_id': routineId,
      if (groupId != null) 'group_id': groupId,
      if (patientId != null) 'patient_id': patientId,
      if (routineTitle != null) 'routine_title': routineTitle,
      if (routineCategory != null) 'routine_category': routineCategory,
      if (scheduledTime != null) 'scheduled_time': scheduledTime,
      if (status != null) 'status': status,
      if (goal != null) 'goal': goal,
      if (participantsJson != null) 'participants_json': participantsJson,
      if (positiveReinforcement != null)
        'positive_reinforcement': positiveReinforcement,
      if (confirmationsJson != null) 'confirmations_json': confirmationsJson,
      if (cancellationJson != null) 'cancellation_json': cancellationJson,
      if (rescheduleJson != null) 'reschedule_json': rescheduleJson,
      if (confirmedAt != null) 'confirmed_at': confirmedAt,
      if (completedAt != null) 'completed_at': completedAt,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (isDirty != null) 'is_dirty': isDirty,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalRoutineOccurrencesCompanion copyWith(
      {Value<String>? id,
      Value<String>? routineId,
      Value<String>? groupId,
      Value<String>? patientId,
      Value<String>? routineTitle,
      Value<String>? routineCategory,
      Value<DateTime>? scheduledTime,
      Value<String>? status,
      Value<String?>? goal,
      Value<String>? participantsJson,
      Value<String?>? positiveReinforcement,
      Value<String>? confirmationsJson,
      Value<String?>? cancellationJson,
      Value<String?>? rescheduleJson,
      Value<DateTime?>? confirmedAt,
      Value<DateTime?>? completedAt,
      Value<DateTime>? lastSyncedAt,
      Value<bool>? isDirty,
      Value<String>? syncStatus,
      Value<int>? rowid}) {
    return LocalRoutineOccurrencesCompanion(
      id: id ?? this.id,
      routineId: routineId ?? this.routineId,
      groupId: groupId ?? this.groupId,
      patientId: patientId ?? this.patientId,
      routineTitle: routineTitle ?? this.routineTitle,
      routineCategory: routineCategory ?? this.routineCategory,
      scheduledTime: scheduledTime ?? this.scheduledTime,
      status: status ?? this.status,
      goal: goal ?? this.goal,
      participantsJson: participantsJson ?? this.participantsJson,
      positiveReinforcement:
          positiveReinforcement ?? this.positiveReinforcement,
      confirmationsJson: confirmationsJson ?? this.confirmationsJson,
      cancellationJson: cancellationJson ?? this.cancellationJson,
      rescheduleJson: rescheduleJson ?? this.rescheduleJson,
      confirmedAt: confirmedAt ?? this.confirmedAt,
      completedAt: completedAt ?? this.completedAt,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      isDirty: isDirty ?? this.isDirty,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (routineId.present) {
      map['routine_id'] = Variable<String>(routineId.value);
    }
    if (groupId.present) {
      map['group_id'] = Variable<String>(groupId.value);
    }
    if (patientId.present) {
      map['patient_id'] = Variable<String>(patientId.value);
    }
    if (routineTitle.present) {
      map['routine_title'] = Variable<String>(routineTitle.value);
    }
    if (routineCategory.present) {
      map['routine_category'] = Variable<String>(routineCategory.value);
    }
    if (scheduledTime.present) {
      map['scheduled_time'] = Variable<DateTime>(scheduledTime.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (goal.present) {
      map['goal'] = Variable<String>(goal.value);
    }
    if (participantsJson.present) {
      map['participants_json'] = Variable<String>(participantsJson.value);
    }
    if (positiveReinforcement.present) {
      map['positive_reinforcement'] =
          Variable<String>(positiveReinforcement.value);
    }
    if (confirmationsJson.present) {
      map['confirmations_json'] = Variable<String>(confirmationsJson.value);
    }
    if (cancellationJson.present) {
      map['cancellation_json'] = Variable<String>(cancellationJson.value);
    }
    if (rescheduleJson.present) {
      map['reschedule_json'] = Variable<String>(rescheduleJson.value);
    }
    if (confirmedAt.present) {
      map['confirmed_at'] = Variable<DateTime>(confirmedAt.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt.value);
    }
    if (isDirty.present) {
      map['is_dirty'] = Variable<bool>(isDirty.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalRoutineOccurrencesCompanion(')
          ..write('id: $id, ')
          ..write('routineId: $routineId, ')
          ..write('groupId: $groupId, ')
          ..write('patientId: $patientId, ')
          ..write('routineTitle: $routineTitle, ')
          ..write('routineCategory: $routineCategory, ')
          ..write('scheduledTime: $scheduledTime, ')
          ..write('status: $status, ')
          ..write('goal: $goal, ')
          ..write('participantsJson: $participantsJson, ')
          ..write('positiveReinforcement: $positiveReinforcement, ')
          ..write('confirmationsJson: $confirmationsJson, ')
          ..write('cancellationJson: $cancellationJson, ')
          ..write('rescheduleJson: $rescheduleJson, ')
          ..write('confirmedAt: $confirmedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('isDirty: $isDirty, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$CalendarDatabase extends GeneratedDatabase {
  _$CalendarDatabase(QueryExecutor e) : super(e);
  $CalendarDatabaseManager get managers => $CalendarDatabaseManager(this);
  late final $LocalMedicationsTable localMedications =
      $LocalMedicationsTable(this);
  late final $LocalMedicationOccurrencesTable localMedicationOccurrences =
      $LocalMedicationOccurrencesTable(this);
  late final $LocalEventsTable localEvents = $LocalEventsTable(this);
  late final $LocalEventOccurrencesTable localEventOccurrences =
      $LocalEventOccurrencesTable(this);
  late final $LocalRoutinesTable localRoutines = $LocalRoutinesTable(this);
  late final $LocalRoutineOccurrencesTable localRoutineOccurrences =
      $LocalRoutineOccurrencesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        localMedications,
        localMedicationOccurrences,
        localEvents,
        localEventOccurrences,
        localRoutines,
        localRoutineOccurrences
      ];
}

typedef $$LocalMedicationsTableCreateCompanionBuilder
    = LocalMedicationsCompanion Function({
  required String id,
  required String name,
  required String type,
  required String groupId,
  required String frequencyJson,
  Value<bool> isActive,
  required DateTime createdAt,
  required DateTime startDate,
  required String timeZone,
  Value<DateTime?> occurrencesGeneratedUntil,
  Value<DateTime?> endDate,
  Value<int> reminderMinutesBefore,
  Value<bool> useAlarm,
  Value<String> foodTiming,
  Value<String?> foodTimingNotes,
  required DateTime lastSyncedAt,
  Value<bool> isDirty,
  Value<String> syncStatus,
  Value<int> rowid,
});
typedef $$LocalMedicationsTableUpdateCompanionBuilder
    = LocalMedicationsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> type,
  Value<String> groupId,
  Value<String> frequencyJson,
  Value<bool> isActive,
  Value<DateTime> createdAt,
  Value<DateTime> startDate,
  Value<String> timeZone,
  Value<DateTime?> occurrencesGeneratedUntil,
  Value<DateTime?> endDate,
  Value<int> reminderMinutesBefore,
  Value<bool> useAlarm,
  Value<String> foodTiming,
  Value<String?> foodTimingNotes,
  Value<DateTime> lastSyncedAt,
  Value<bool> isDirty,
  Value<String> syncStatus,
  Value<int> rowid,
});

class $$LocalMedicationsTableFilterComposer
    extends Composer<_$CalendarDatabase, $LocalMedicationsTable> {
  $$LocalMedicationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get groupId => $composableBuilder(
      column: $table.groupId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get frequencyJson => $composableBuilder(
      column: $table.frequencyJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get startDate => $composableBuilder(
      column: $table.startDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get timeZone => $composableBuilder(
      column: $table.timeZone, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get occurrencesGeneratedUntil => $composableBuilder(
      column: $table.occurrencesGeneratedUntil,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get endDate => $composableBuilder(
      column: $table.endDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get reminderMinutesBefore => $composableBuilder(
      column: $table.reminderMinutesBefore,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get useAlarm => $composableBuilder(
      column: $table.useAlarm, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get foodTiming => $composableBuilder(
      column: $table.foodTiming, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get foodTimingNotes => $composableBuilder(
      column: $table.foodTimingNotes,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isDirty => $composableBuilder(
      column: $table.isDirty, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));
}

class $$LocalMedicationsTableOrderingComposer
    extends Composer<_$CalendarDatabase, $LocalMedicationsTable> {
  $$LocalMedicationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get groupId => $composableBuilder(
      column: $table.groupId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get frequencyJson => $composableBuilder(
      column: $table.frequencyJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
      column: $table.startDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get timeZone => $composableBuilder(
      column: $table.timeZone, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get occurrencesGeneratedUntil => $composableBuilder(
      column: $table.occurrencesGeneratedUntil,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
      column: $table.endDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get reminderMinutesBefore => $composableBuilder(
      column: $table.reminderMinutesBefore,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get useAlarm => $composableBuilder(
      column: $table.useAlarm, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get foodTiming => $composableBuilder(
      column: $table.foodTiming, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get foodTimingNotes => $composableBuilder(
      column: $table.foodTimingNotes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isDirty => $composableBuilder(
      column: $table.isDirty, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));
}

class $$LocalMedicationsTableAnnotationComposer
    extends Composer<_$CalendarDatabase, $LocalMedicationsTable> {
  $$LocalMedicationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get groupId =>
      $composableBuilder(column: $table.groupId, builder: (column) => column);

  GeneratedColumn<String> get frequencyJson => $composableBuilder(
      column: $table.frequencyJson, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<String> get timeZone =>
      $composableBuilder(column: $table.timeZone, builder: (column) => column);

  GeneratedColumn<DateTime> get occurrencesGeneratedUntil => $composableBuilder(
      column: $table.occurrencesGeneratedUntil, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<int> get reminderMinutesBefore => $composableBuilder(
      column: $table.reminderMinutesBefore, builder: (column) => column);

  GeneratedColumn<bool> get useAlarm =>
      $composableBuilder(column: $table.useAlarm, builder: (column) => column);

  GeneratedColumn<String> get foodTiming => $composableBuilder(
      column: $table.foodTiming, builder: (column) => column);

  GeneratedColumn<String> get foodTimingNotes => $composableBuilder(
      column: $table.foodTimingNotes, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDirty =>
      $composableBuilder(column: $table.isDirty, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);
}

class $$LocalMedicationsTableTableManager extends RootTableManager<
    _$CalendarDatabase,
    $LocalMedicationsTable,
    LocalMedicationData,
    $$LocalMedicationsTableFilterComposer,
    $$LocalMedicationsTableOrderingComposer,
    $$LocalMedicationsTableAnnotationComposer,
    $$LocalMedicationsTableCreateCompanionBuilder,
    $$LocalMedicationsTableUpdateCompanionBuilder,
    (
      LocalMedicationData,
      BaseReferences<_$CalendarDatabase, $LocalMedicationsTable,
          LocalMedicationData>
    ),
    LocalMedicationData,
    PrefetchHooks Function()> {
  $$LocalMedicationsTableTableManager(
      _$CalendarDatabase db, $LocalMedicationsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalMedicationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalMedicationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalMedicationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<String> groupId = const Value.absent(),
            Value<String> frequencyJson = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> startDate = const Value.absent(),
            Value<String> timeZone = const Value.absent(),
            Value<DateTime?> occurrencesGeneratedUntil = const Value.absent(),
            Value<DateTime?> endDate = const Value.absent(),
            Value<int> reminderMinutesBefore = const Value.absent(),
            Value<bool> useAlarm = const Value.absent(),
            Value<String> foodTiming = const Value.absent(),
            Value<String?> foodTimingNotes = const Value.absent(),
            Value<DateTime> lastSyncedAt = const Value.absent(),
            Value<bool> isDirty = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalMedicationsCompanion(
            id: id,
            name: name,
            type: type,
            groupId: groupId,
            frequencyJson: frequencyJson,
            isActive: isActive,
            createdAt: createdAt,
            startDate: startDate,
            timeZone: timeZone,
            occurrencesGeneratedUntil: occurrencesGeneratedUntil,
            endDate: endDate,
            reminderMinutesBefore: reminderMinutesBefore,
            useAlarm: useAlarm,
            foodTiming: foodTiming,
            foodTimingNotes: foodTimingNotes,
            lastSyncedAt: lastSyncedAt,
            isDirty: isDirty,
            syncStatus: syncStatus,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            required String type,
            required String groupId,
            required String frequencyJson,
            Value<bool> isActive = const Value.absent(),
            required DateTime createdAt,
            required DateTime startDate,
            required String timeZone,
            Value<DateTime?> occurrencesGeneratedUntil = const Value.absent(),
            Value<DateTime?> endDate = const Value.absent(),
            Value<int> reminderMinutesBefore = const Value.absent(),
            Value<bool> useAlarm = const Value.absent(),
            Value<String> foodTiming = const Value.absent(),
            Value<String?> foodTimingNotes = const Value.absent(),
            required DateTime lastSyncedAt,
            Value<bool> isDirty = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalMedicationsCompanion.insert(
            id: id,
            name: name,
            type: type,
            groupId: groupId,
            frequencyJson: frequencyJson,
            isActive: isActive,
            createdAt: createdAt,
            startDate: startDate,
            timeZone: timeZone,
            occurrencesGeneratedUntil: occurrencesGeneratedUntil,
            endDate: endDate,
            reminderMinutesBefore: reminderMinutesBefore,
            useAlarm: useAlarm,
            foodTiming: foodTiming,
            foodTimingNotes: foodTimingNotes,
            lastSyncedAt: lastSyncedAt,
            isDirty: isDirty,
            syncStatus: syncStatus,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LocalMedicationsTableProcessedTableManager = ProcessedTableManager<
    _$CalendarDatabase,
    $LocalMedicationsTable,
    LocalMedicationData,
    $$LocalMedicationsTableFilterComposer,
    $$LocalMedicationsTableOrderingComposer,
    $$LocalMedicationsTableAnnotationComposer,
    $$LocalMedicationsTableCreateCompanionBuilder,
    $$LocalMedicationsTableUpdateCompanionBuilder,
    (
      LocalMedicationData,
      BaseReferences<_$CalendarDatabase, $LocalMedicationsTable,
          LocalMedicationData>
    ),
    LocalMedicationData,
    PrefetchHooks Function()>;
typedef $$LocalMedicationOccurrencesTableCreateCompanionBuilder
    = LocalMedicationOccurrencesCompanion Function({
  required String id,
  required String medicationId,
  required String groupId,
  required String medicationName,
  required String medicationType,
  required DateTime scheduledTime,
  required double quantity,
  Value<String> status,
  Value<String> foodTiming,
  Value<String?> foodTimingNotes,
  Value<String> confirmationsJson,
  Value<String?> cancellationJson,
  Value<String?> rescheduleJson,
  Value<DateTime?> confirmedAt,
  Value<DateTime?> takenAt,
  required DateTime lastSyncedAt,
  Value<bool> isDirty,
  Value<String> syncStatus,
  Value<int> rowid,
});
typedef $$LocalMedicationOccurrencesTableUpdateCompanionBuilder
    = LocalMedicationOccurrencesCompanion Function({
  Value<String> id,
  Value<String> medicationId,
  Value<String> groupId,
  Value<String> medicationName,
  Value<String> medicationType,
  Value<DateTime> scheduledTime,
  Value<double> quantity,
  Value<String> status,
  Value<String> foodTiming,
  Value<String?> foodTimingNotes,
  Value<String> confirmationsJson,
  Value<String?> cancellationJson,
  Value<String?> rescheduleJson,
  Value<DateTime?> confirmedAt,
  Value<DateTime?> takenAt,
  Value<DateTime> lastSyncedAt,
  Value<bool> isDirty,
  Value<String> syncStatus,
  Value<int> rowid,
});

class $$LocalMedicationOccurrencesTableFilterComposer
    extends Composer<_$CalendarDatabase, $LocalMedicationOccurrencesTable> {
  $$LocalMedicationOccurrencesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get medicationId => $composableBuilder(
      column: $table.medicationId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get groupId => $composableBuilder(
      column: $table.groupId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get medicationName => $composableBuilder(
      column: $table.medicationName,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get medicationType => $composableBuilder(
      column: $table.medicationType,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get scheduledTime => $composableBuilder(
      column: $table.scheduledTime, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get quantity => $composableBuilder(
      column: $table.quantity, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get foodTiming => $composableBuilder(
      column: $table.foodTiming, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get foodTimingNotes => $composableBuilder(
      column: $table.foodTimingNotes,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get confirmationsJson => $composableBuilder(
      column: $table.confirmationsJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cancellationJson => $composableBuilder(
      column: $table.cancellationJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get rescheduleJson => $composableBuilder(
      column: $table.rescheduleJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get confirmedAt => $composableBuilder(
      column: $table.confirmedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get takenAt => $composableBuilder(
      column: $table.takenAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isDirty => $composableBuilder(
      column: $table.isDirty, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));
}

class $$LocalMedicationOccurrencesTableOrderingComposer
    extends Composer<_$CalendarDatabase, $LocalMedicationOccurrencesTable> {
  $$LocalMedicationOccurrencesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get medicationId => $composableBuilder(
      column: $table.medicationId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get groupId => $composableBuilder(
      column: $table.groupId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get medicationName => $composableBuilder(
      column: $table.medicationName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get medicationType => $composableBuilder(
      column: $table.medicationType,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get scheduledTime => $composableBuilder(
      column: $table.scheduledTime,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get quantity => $composableBuilder(
      column: $table.quantity, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get foodTiming => $composableBuilder(
      column: $table.foodTiming, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get foodTimingNotes => $composableBuilder(
      column: $table.foodTimingNotes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get confirmationsJson => $composableBuilder(
      column: $table.confirmationsJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cancellationJson => $composableBuilder(
      column: $table.cancellationJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get rescheduleJson => $composableBuilder(
      column: $table.rescheduleJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get confirmedAt => $composableBuilder(
      column: $table.confirmedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get takenAt => $composableBuilder(
      column: $table.takenAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isDirty => $composableBuilder(
      column: $table.isDirty, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));
}

class $$LocalMedicationOccurrencesTableAnnotationComposer
    extends Composer<_$CalendarDatabase, $LocalMedicationOccurrencesTable> {
  $$LocalMedicationOccurrencesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get medicationId => $composableBuilder(
      column: $table.medicationId, builder: (column) => column);

  GeneratedColumn<String> get groupId =>
      $composableBuilder(column: $table.groupId, builder: (column) => column);

  GeneratedColumn<String> get medicationName => $composableBuilder(
      column: $table.medicationName, builder: (column) => column);

  GeneratedColumn<String> get medicationType => $composableBuilder(
      column: $table.medicationType, builder: (column) => column);

  GeneratedColumn<DateTime> get scheduledTime => $composableBuilder(
      column: $table.scheduledTime, builder: (column) => column);

  GeneratedColumn<double> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get foodTiming => $composableBuilder(
      column: $table.foodTiming, builder: (column) => column);

  GeneratedColumn<String> get foodTimingNotes => $composableBuilder(
      column: $table.foodTimingNotes, builder: (column) => column);

  GeneratedColumn<String> get confirmationsJson => $composableBuilder(
      column: $table.confirmationsJson, builder: (column) => column);

  GeneratedColumn<String> get cancellationJson => $composableBuilder(
      column: $table.cancellationJson, builder: (column) => column);

  GeneratedColumn<String> get rescheduleJson => $composableBuilder(
      column: $table.rescheduleJson, builder: (column) => column);

  GeneratedColumn<DateTime> get confirmedAt => $composableBuilder(
      column: $table.confirmedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get takenAt =>
      $composableBuilder(column: $table.takenAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDirty =>
      $composableBuilder(column: $table.isDirty, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);
}

class $$LocalMedicationOccurrencesTableTableManager extends RootTableManager<
    _$CalendarDatabase,
    $LocalMedicationOccurrencesTable,
    LocalMedicationOccurrenceData,
    $$LocalMedicationOccurrencesTableFilterComposer,
    $$LocalMedicationOccurrencesTableOrderingComposer,
    $$LocalMedicationOccurrencesTableAnnotationComposer,
    $$LocalMedicationOccurrencesTableCreateCompanionBuilder,
    $$LocalMedicationOccurrencesTableUpdateCompanionBuilder,
    (
      LocalMedicationOccurrenceData,
      BaseReferences<_$CalendarDatabase, $LocalMedicationOccurrencesTable,
          LocalMedicationOccurrenceData>
    ),
    LocalMedicationOccurrenceData,
    PrefetchHooks Function()> {
  $$LocalMedicationOccurrencesTableTableManager(
      _$CalendarDatabase db, $LocalMedicationOccurrencesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalMedicationOccurrencesTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalMedicationOccurrencesTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalMedicationOccurrencesTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> medicationId = const Value.absent(),
            Value<String> groupId = const Value.absent(),
            Value<String> medicationName = const Value.absent(),
            Value<String> medicationType = const Value.absent(),
            Value<DateTime> scheduledTime = const Value.absent(),
            Value<double> quantity = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String> foodTiming = const Value.absent(),
            Value<String?> foodTimingNotes = const Value.absent(),
            Value<String> confirmationsJson = const Value.absent(),
            Value<String?> cancellationJson = const Value.absent(),
            Value<String?> rescheduleJson = const Value.absent(),
            Value<DateTime?> confirmedAt = const Value.absent(),
            Value<DateTime?> takenAt = const Value.absent(),
            Value<DateTime> lastSyncedAt = const Value.absent(),
            Value<bool> isDirty = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalMedicationOccurrencesCompanion(
            id: id,
            medicationId: medicationId,
            groupId: groupId,
            medicationName: medicationName,
            medicationType: medicationType,
            scheduledTime: scheduledTime,
            quantity: quantity,
            status: status,
            foodTiming: foodTiming,
            foodTimingNotes: foodTimingNotes,
            confirmationsJson: confirmationsJson,
            cancellationJson: cancellationJson,
            rescheduleJson: rescheduleJson,
            confirmedAt: confirmedAt,
            takenAt: takenAt,
            lastSyncedAt: lastSyncedAt,
            isDirty: isDirty,
            syncStatus: syncStatus,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String medicationId,
            required String groupId,
            required String medicationName,
            required String medicationType,
            required DateTime scheduledTime,
            required double quantity,
            Value<String> status = const Value.absent(),
            Value<String> foodTiming = const Value.absent(),
            Value<String?> foodTimingNotes = const Value.absent(),
            Value<String> confirmationsJson = const Value.absent(),
            Value<String?> cancellationJson = const Value.absent(),
            Value<String?> rescheduleJson = const Value.absent(),
            Value<DateTime?> confirmedAt = const Value.absent(),
            Value<DateTime?> takenAt = const Value.absent(),
            required DateTime lastSyncedAt,
            Value<bool> isDirty = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalMedicationOccurrencesCompanion.insert(
            id: id,
            medicationId: medicationId,
            groupId: groupId,
            medicationName: medicationName,
            medicationType: medicationType,
            scheduledTime: scheduledTime,
            quantity: quantity,
            status: status,
            foodTiming: foodTiming,
            foodTimingNotes: foodTimingNotes,
            confirmationsJson: confirmationsJson,
            cancellationJson: cancellationJson,
            rescheduleJson: rescheduleJson,
            confirmedAt: confirmedAt,
            takenAt: takenAt,
            lastSyncedAt: lastSyncedAt,
            isDirty: isDirty,
            syncStatus: syncStatus,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LocalMedicationOccurrencesTableProcessedTableManager
    = ProcessedTableManager<
        _$CalendarDatabase,
        $LocalMedicationOccurrencesTable,
        LocalMedicationOccurrenceData,
        $$LocalMedicationOccurrencesTableFilterComposer,
        $$LocalMedicationOccurrencesTableOrderingComposer,
        $$LocalMedicationOccurrencesTableAnnotationComposer,
        $$LocalMedicationOccurrencesTableCreateCompanionBuilder,
        $$LocalMedicationOccurrencesTableUpdateCompanionBuilder,
        (
          LocalMedicationOccurrenceData,
          BaseReferences<_$CalendarDatabase, $LocalMedicationOccurrencesTable,
              LocalMedicationOccurrenceData>
        ),
        LocalMedicationOccurrenceData,
        PrefetchHooks Function()>;
typedef $$LocalEventsTableCreateCompanionBuilder = LocalEventsCompanion
    Function({
  required String id,
  required String title,
  required String category,
  required String groupId,
  required String frequencyJson,
  Value<bool> isActive,
  required DateTime createdAt,
  required String timeZone,
  Value<DateTime?> occurrencesGeneratedUntil,
  Value<String?> description,
  Value<String?> location,
  Value<String> participantsJson,
  Value<int> reminderMinutesBefore,
  Value<bool> useAlarm,
  required String createdBy,
  required DateTime lastSyncedAt,
  Value<bool> isDirty,
  Value<String> syncStatus,
  Value<int> rowid,
});
typedef $$LocalEventsTableUpdateCompanionBuilder = LocalEventsCompanion
    Function({
  Value<String> id,
  Value<String> title,
  Value<String> category,
  Value<String> groupId,
  Value<String> frequencyJson,
  Value<bool> isActive,
  Value<DateTime> createdAt,
  Value<String> timeZone,
  Value<DateTime?> occurrencesGeneratedUntil,
  Value<String?> description,
  Value<String?> location,
  Value<String> participantsJson,
  Value<int> reminderMinutesBefore,
  Value<bool> useAlarm,
  Value<String> createdBy,
  Value<DateTime> lastSyncedAt,
  Value<bool> isDirty,
  Value<String> syncStatus,
  Value<int> rowid,
});

class $$LocalEventsTableFilterComposer
    extends Composer<_$CalendarDatabase, $LocalEventsTable> {
  $$LocalEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get groupId => $composableBuilder(
      column: $table.groupId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get frequencyJson => $composableBuilder(
      column: $table.frequencyJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get timeZone => $composableBuilder(
      column: $table.timeZone, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get occurrencesGeneratedUntil => $composableBuilder(
      column: $table.occurrencesGeneratedUntil,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get location => $composableBuilder(
      column: $table.location, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get participantsJson => $composableBuilder(
      column: $table.participantsJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get reminderMinutesBefore => $composableBuilder(
      column: $table.reminderMinutesBefore,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get useAlarm => $composableBuilder(
      column: $table.useAlarm, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdBy => $composableBuilder(
      column: $table.createdBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isDirty => $composableBuilder(
      column: $table.isDirty, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));
}

class $$LocalEventsTableOrderingComposer
    extends Composer<_$CalendarDatabase, $LocalEventsTable> {
  $$LocalEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get groupId => $composableBuilder(
      column: $table.groupId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get frequencyJson => $composableBuilder(
      column: $table.frequencyJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get timeZone => $composableBuilder(
      column: $table.timeZone, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get occurrencesGeneratedUntil => $composableBuilder(
      column: $table.occurrencesGeneratedUntil,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get location => $composableBuilder(
      column: $table.location, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get participantsJson => $composableBuilder(
      column: $table.participantsJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get reminderMinutesBefore => $composableBuilder(
      column: $table.reminderMinutesBefore,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get useAlarm => $composableBuilder(
      column: $table.useAlarm, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdBy => $composableBuilder(
      column: $table.createdBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isDirty => $composableBuilder(
      column: $table.isDirty, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));
}

class $$LocalEventsTableAnnotationComposer
    extends Composer<_$CalendarDatabase, $LocalEventsTable> {
  $$LocalEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get groupId =>
      $composableBuilder(column: $table.groupId, builder: (column) => column);

  GeneratedColumn<String> get frequencyJson => $composableBuilder(
      column: $table.frequencyJson, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get timeZone =>
      $composableBuilder(column: $table.timeZone, builder: (column) => column);

  GeneratedColumn<DateTime> get occurrencesGeneratedUntil => $composableBuilder(
      column: $table.occurrencesGeneratedUntil, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<String> get location =>
      $composableBuilder(column: $table.location, builder: (column) => column);

  GeneratedColumn<String> get participantsJson => $composableBuilder(
      column: $table.participantsJson, builder: (column) => column);

  GeneratedColumn<int> get reminderMinutesBefore => $composableBuilder(
      column: $table.reminderMinutesBefore, builder: (column) => column);

  GeneratedColumn<bool> get useAlarm =>
      $composableBuilder(column: $table.useAlarm, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDirty =>
      $composableBuilder(column: $table.isDirty, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);
}

class $$LocalEventsTableTableManager extends RootTableManager<
    _$CalendarDatabase,
    $LocalEventsTable,
    LocalEventData,
    $$LocalEventsTableFilterComposer,
    $$LocalEventsTableOrderingComposer,
    $$LocalEventsTableAnnotationComposer,
    $$LocalEventsTableCreateCompanionBuilder,
    $$LocalEventsTableUpdateCompanionBuilder,
    (
      LocalEventData,
      BaseReferences<_$CalendarDatabase, $LocalEventsTable, LocalEventData>
    ),
    LocalEventData,
    PrefetchHooks Function()> {
  $$LocalEventsTableTableManager(_$CalendarDatabase db, $LocalEventsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<String> groupId = const Value.absent(),
            Value<String> frequencyJson = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<String> timeZone = const Value.absent(),
            Value<DateTime?> occurrencesGeneratedUntil = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<String?> location = const Value.absent(),
            Value<String> participantsJson = const Value.absent(),
            Value<int> reminderMinutesBefore = const Value.absent(),
            Value<bool> useAlarm = const Value.absent(),
            Value<String> createdBy = const Value.absent(),
            Value<DateTime> lastSyncedAt = const Value.absent(),
            Value<bool> isDirty = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalEventsCompanion(
            id: id,
            title: title,
            category: category,
            groupId: groupId,
            frequencyJson: frequencyJson,
            isActive: isActive,
            createdAt: createdAt,
            timeZone: timeZone,
            occurrencesGeneratedUntil: occurrencesGeneratedUntil,
            description: description,
            location: location,
            participantsJson: participantsJson,
            reminderMinutesBefore: reminderMinutesBefore,
            useAlarm: useAlarm,
            createdBy: createdBy,
            lastSyncedAt: lastSyncedAt,
            isDirty: isDirty,
            syncStatus: syncStatus,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String title,
            required String category,
            required String groupId,
            required String frequencyJson,
            Value<bool> isActive = const Value.absent(),
            required DateTime createdAt,
            required String timeZone,
            Value<DateTime?> occurrencesGeneratedUntil = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<String?> location = const Value.absent(),
            Value<String> participantsJson = const Value.absent(),
            Value<int> reminderMinutesBefore = const Value.absent(),
            Value<bool> useAlarm = const Value.absent(),
            required String createdBy,
            required DateTime lastSyncedAt,
            Value<bool> isDirty = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalEventsCompanion.insert(
            id: id,
            title: title,
            category: category,
            groupId: groupId,
            frequencyJson: frequencyJson,
            isActive: isActive,
            createdAt: createdAt,
            timeZone: timeZone,
            occurrencesGeneratedUntil: occurrencesGeneratedUntil,
            description: description,
            location: location,
            participantsJson: participantsJson,
            reminderMinutesBefore: reminderMinutesBefore,
            useAlarm: useAlarm,
            createdBy: createdBy,
            lastSyncedAt: lastSyncedAt,
            isDirty: isDirty,
            syncStatus: syncStatus,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LocalEventsTableProcessedTableManager = ProcessedTableManager<
    _$CalendarDatabase,
    $LocalEventsTable,
    LocalEventData,
    $$LocalEventsTableFilterComposer,
    $$LocalEventsTableOrderingComposer,
    $$LocalEventsTableAnnotationComposer,
    $$LocalEventsTableCreateCompanionBuilder,
    $$LocalEventsTableUpdateCompanionBuilder,
    (
      LocalEventData,
      BaseReferences<_$CalendarDatabase, $LocalEventsTable, LocalEventData>
    ),
    LocalEventData,
    PrefetchHooks Function()>;
typedef $$LocalEventOccurrencesTableCreateCompanionBuilder
    = LocalEventOccurrencesCompanion Function({
  required String id,
  required String eventId,
  required String groupId,
  required String eventTitle,
  required String eventCategory,
  required DateTime scheduledTime,
  Value<bool> isAllDay,
  Value<String> status,
  Value<String?> description,
  Value<String?> location,
  Value<String> participantsJson,
  Value<String> confirmationsJson,
  Value<String?> cancellationJson,
  Value<String?> rescheduleJson,
  Value<DateTime?> confirmedAt,
  Value<DateTime?> completedAt,
  required DateTime lastSyncedAt,
  Value<bool> isDirty,
  Value<String> syncStatus,
  Value<int> rowid,
});
typedef $$LocalEventOccurrencesTableUpdateCompanionBuilder
    = LocalEventOccurrencesCompanion Function({
  Value<String> id,
  Value<String> eventId,
  Value<String> groupId,
  Value<String> eventTitle,
  Value<String> eventCategory,
  Value<DateTime> scheduledTime,
  Value<bool> isAllDay,
  Value<String> status,
  Value<String?> description,
  Value<String?> location,
  Value<String> participantsJson,
  Value<String> confirmationsJson,
  Value<String?> cancellationJson,
  Value<String?> rescheduleJson,
  Value<DateTime?> confirmedAt,
  Value<DateTime?> completedAt,
  Value<DateTime> lastSyncedAt,
  Value<bool> isDirty,
  Value<String> syncStatus,
  Value<int> rowid,
});

class $$LocalEventOccurrencesTableFilterComposer
    extends Composer<_$CalendarDatabase, $LocalEventOccurrencesTable> {
  $$LocalEventOccurrencesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get eventId => $composableBuilder(
      column: $table.eventId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get groupId => $composableBuilder(
      column: $table.groupId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get eventTitle => $composableBuilder(
      column: $table.eventTitle, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get eventCategory => $composableBuilder(
      column: $table.eventCategory, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get scheduledTime => $composableBuilder(
      column: $table.scheduledTime, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isAllDay => $composableBuilder(
      column: $table.isAllDay, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get location => $composableBuilder(
      column: $table.location, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get participantsJson => $composableBuilder(
      column: $table.participantsJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get confirmationsJson => $composableBuilder(
      column: $table.confirmationsJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cancellationJson => $composableBuilder(
      column: $table.cancellationJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get rescheduleJson => $composableBuilder(
      column: $table.rescheduleJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get confirmedAt => $composableBuilder(
      column: $table.confirmedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
      column: $table.completedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isDirty => $composableBuilder(
      column: $table.isDirty, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));
}

class $$LocalEventOccurrencesTableOrderingComposer
    extends Composer<_$CalendarDatabase, $LocalEventOccurrencesTable> {
  $$LocalEventOccurrencesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get eventId => $composableBuilder(
      column: $table.eventId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get groupId => $composableBuilder(
      column: $table.groupId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get eventTitle => $composableBuilder(
      column: $table.eventTitle, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get eventCategory => $composableBuilder(
      column: $table.eventCategory,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get scheduledTime => $composableBuilder(
      column: $table.scheduledTime,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isAllDay => $composableBuilder(
      column: $table.isAllDay, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get location => $composableBuilder(
      column: $table.location, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get participantsJson => $composableBuilder(
      column: $table.participantsJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get confirmationsJson => $composableBuilder(
      column: $table.confirmationsJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cancellationJson => $composableBuilder(
      column: $table.cancellationJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get rescheduleJson => $composableBuilder(
      column: $table.rescheduleJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get confirmedAt => $composableBuilder(
      column: $table.confirmedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
      column: $table.completedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isDirty => $composableBuilder(
      column: $table.isDirty, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));
}

class $$LocalEventOccurrencesTableAnnotationComposer
    extends Composer<_$CalendarDatabase, $LocalEventOccurrencesTable> {
  $$LocalEventOccurrencesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get eventId =>
      $composableBuilder(column: $table.eventId, builder: (column) => column);

  GeneratedColumn<String> get groupId =>
      $composableBuilder(column: $table.groupId, builder: (column) => column);

  GeneratedColumn<String> get eventTitle => $composableBuilder(
      column: $table.eventTitle, builder: (column) => column);

  GeneratedColumn<String> get eventCategory => $composableBuilder(
      column: $table.eventCategory, builder: (column) => column);

  GeneratedColumn<DateTime> get scheduledTime => $composableBuilder(
      column: $table.scheduledTime, builder: (column) => column);

  GeneratedColumn<bool> get isAllDay =>
      $composableBuilder(column: $table.isAllDay, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<String> get location =>
      $composableBuilder(column: $table.location, builder: (column) => column);

  GeneratedColumn<String> get participantsJson => $composableBuilder(
      column: $table.participantsJson, builder: (column) => column);

  GeneratedColumn<String> get confirmationsJson => $composableBuilder(
      column: $table.confirmationsJson, builder: (column) => column);

  GeneratedColumn<String> get cancellationJson => $composableBuilder(
      column: $table.cancellationJson, builder: (column) => column);

  GeneratedColumn<String> get rescheduleJson => $composableBuilder(
      column: $table.rescheduleJson, builder: (column) => column);

  GeneratedColumn<DateTime> get confirmedAt => $composableBuilder(
      column: $table.confirmedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
      column: $table.completedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDirty =>
      $composableBuilder(column: $table.isDirty, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);
}

class $$LocalEventOccurrencesTableTableManager extends RootTableManager<
    _$CalendarDatabase,
    $LocalEventOccurrencesTable,
    LocalEventOccurrenceData,
    $$LocalEventOccurrencesTableFilterComposer,
    $$LocalEventOccurrencesTableOrderingComposer,
    $$LocalEventOccurrencesTableAnnotationComposer,
    $$LocalEventOccurrencesTableCreateCompanionBuilder,
    $$LocalEventOccurrencesTableUpdateCompanionBuilder,
    (
      LocalEventOccurrenceData,
      BaseReferences<_$CalendarDatabase, $LocalEventOccurrencesTable,
          LocalEventOccurrenceData>
    ),
    LocalEventOccurrenceData,
    PrefetchHooks Function()> {
  $$LocalEventOccurrencesTableTableManager(
      _$CalendarDatabase db, $LocalEventOccurrencesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalEventOccurrencesTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalEventOccurrencesTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalEventOccurrencesTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> eventId = const Value.absent(),
            Value<String> groupId = const Value.absent(),
            Value<String> eventTitle = const Value.absent(),
            Value<String> eventCategory = const Value.absent(),
            Value<DateTime> scheduledTime = const Value.absent(),
            Value<bool> isAllDay = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<String?> location = const Value.absent(),
            Value<String> participantsJson = const Value.absent(),
            Value<String> confirmationsJson = const Value.absent(),
            Value<String?> cancellationJson = const Value.absent(),
            Value<String?> rescheduleJson = const Value.absent(),
            Value<DateTime?> confirmedAt = const Value.absent(),
            Value<DateTime?> completedAt = const Value.absent(),
            Value<DateTime> lastSyncedAt = const Value.absent(),
            Value<bool> isDirty = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalEventOccurrencesCompanion(
            id: id,
            eventId: eventId,
            groupId: groupId,
            eventTitle: eventTitle,
            eventCategory: eventCategory,
            scheduledTime: scheduledTime,
            isAllDay: isAllDay,
            status: status,
            description: description,
            location: location,
            participantsJson: participantsJson,
            confirmationsJson: confirmationsJson,
            cancellationJson: cancellationJson,
            rescheduleJson: rescheduleJson,
            confirmedAt: confirmedAt,
            completedAt: completedAt,
            lastSyncedAt: lastSyncedAt,
            isDirty: isDirty,
            syncStatus: syncStatus,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String eventId,
            required String groupId,
            required String eventTitle,
            required String eventCategory,
            required DateTime scheduledTime,
            Value<bool> isAllDay = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<String?> location = const Value.absent(),
            Value<String> participantsJson = const Value.absent(),
            Value<String> confirmationsJson = const Value.absent(),
            Value<String?> cancellationJson = const Value.absent(),
            Value<String?> rescheduleJson = const Value.absent(),
            Value<DateTime?> confirmedAt = const Value.absent(),
            Value<DateTime?> completedAt = const Value.absent(),
            required DateTime lastSyncedAt,
            Value<bool> isDirty = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalEventOccurrencesCompanion.insert(
            id: id,
            eventId: eventId,
            groupId: groupId,
            eventTitle: eventTitle,
            eventCategory: eventCategory,
            scheduledTime: scheduledTime,
            isAllDay: isAllDay,
            status: status,
            description: description,
            location: location,
            participantsJson: participantsJson,
            confirmationsJson: confirmationsJson,
            cancellationJson: cancellationJson,
            rescheduleJson: rescheduleJson,
            confirmedAt: confirmedAt,
            completedAt: completedAt,
            lastSyncedAt: lastSyncedAt,
            isDirty: isDirty,
            syncStatus: syncStatus,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LocalEventOccurrencesTableProcessedTableManager
    = ProcessedTableManager<
        _$CalendarDatabase,
        $LocalEventOccurrencesTable,
        LocalEventOccurrenceData,
        $$LocalEventOccurrencesTableFilterComposer,
        $$LocalEventOccurrencesTableOrderingComposer,
        $$LocalEventOccurrencesTableAnnotationComposer,
        $$LocalEventOccurrencesTableCreateCompanionBuilder,
        $$LocalEventOccurrencesTableUpdateCompanionBuilder,
        (
          LocalEventOccurrenceData,
          BaseReferences<_$CalendarDatabase, $LocalEventOccurrencesTable,
              LocalEventOccurrenceData>
        ),
        LocalEventOccurrenceData,
        PrefetchHooks Function()>;
typedef $$LocalRoutinesTableCreateCompanionBuilder = LocalRoutinesCompanion
    Function({
  required String id,
  required String groupId,
  required String patientId,
  required String title,
  Value<String?> goal,
  Value<String> category,
  Value<String> stepsJson,
  required String frequencyJson,
  Value<bool> isActive,
  required DateTime createdAt,
  required DateTime startDate,
  required String timeZone,
  Value<DateTime?> occurrencesGeneratedUntil,
  Value<DateTime?> endDate,
  Value<String> participantsJson,
  Value<String?> positiveReinforcement,
  Value<int> reminderMinutesBefore,
  Value<bool> useAlarm,
  required String createdBy,
  required DateTime lastSyncedAt,
  Value<bool> isDirty,
  Value<String> syncStatus,
  Value<int> rowid,
});
typedef $$LocalRoutinesTableUpdateCompanionBuilder = LocalRoutinesCompanion
    Function({
  Value<String> id,
  Value<String> groupId,
  Value<String> patientId,
  Value<String> title,
  Value<String?> goal,
  Value<String> category,
  Value<String> stepsJson,
  Value<String> frequencyJson,
  Value<bool> isActive,
  Value<DateTime> createdAt,
  Value<DateTime> startDate,
  Value<String> timeZone,
  Value<DateTime?> occurrencesGeneratedUntil,
  Value<DateTime?> endDate,
  Value<String> participantsJson,
  Value<String?> positiveReinforcement,
  Value<int> reminderMinutesBefore,
  Value<bool> useAlarm,
  Value<String> createdBy,
  Value<DateTime> lastSyncedAt,
  Value<bool> isDirty,
  Value<String> syncStatus,
  Value<int> rowid,
});

class $$LocalRoutinesTableFilterComposer
    extends Composer<_$CalendarDatabase, $LocalRoutinesTable> {
  $$LocalRoutinesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get groupId => $composableBuilder(
      column: $table.groupId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get patientId => $composableBuilder(
      column: $table.patientId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get goal => $composableBuilder(
      column: $table.goal, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get stepsJson => $composableBuilder(
      column: $table.stepsJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get frequencyJson => $composableBuilder(
      column: $table.frequencyJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get startDate => $composableBuilder(
      column: $table.startDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get timeZone => $composableBuilder(
      column: $table.timeZone, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get occurrencesGeneratedUntil => $composableBuilder(
      column: $table.occurrencesGeneratedUntil,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get endDate => $composableBuilder(
      column: $table.endDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get participantsJson => $composableBuilder(
      column: $table.participantsJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get positiveReinforcement => $composableBuilder(
      column: $table.positiveReinforcement,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get reminderMinutesBefore => $composableBuilder(
      column: $table.reminderMinutesBefore,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get useAlarm => $composableBuilder(
      column: $table.useAlarm, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get createdBy => $composableBuilder(
      column: $table.createdBy, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isDirty => $composableBuilder(
      column: $table.isDirty, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));
}

class $$LocalRoutinesTableOrderingComposer
    extends Composer<_$CalendarDatabase, $LocalRoutinesTable> {
  $$LocalRoutinesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get groupId => $composableBuilder(
      column: $table.groupId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get patientId => $composableBuilder(
      column: $table.patientId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get goal => $composableBuilder(
      column: $table.goal, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get stepsJson => $composableBuilder(
      column: $table.stepsJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get frequencyJson => $composableBuilder(
      column: $table.frequencyJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isActive => $composableBuilder(
      column: $table.isActive, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
      column: $table.startDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get timeZone => $composableBuilder(
      column: $table.timeZone, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get occurrencesGeneratedUntil => $composableBuilder(
      column: $table.occurrencesGeneratedUntil,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
      column: $table.endDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get participantsJson => $composableBuilder(
      column: $table.participantsJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get positiveReinforcement => $composableBuilder(
      column: $table.positiveReinforcement,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get reminderMinutesBefore => $composableBuilder(
      column: $table.reminderMinutesBefore,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get useAlarm => $composableBuilder(
      column: $table.useAlarm, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get createdBy => $composableBuilder(
      column: $table.createdBy, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isDirty => $composableBuilder(
      column: $table.isDirty, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));
}

class $$LocalRoutinesTableAnnotationComposer
    extends Composer<_$CalendarDatabase, $LocalRoutinesTable> {
  $$LocalRoutinesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get groupId =>
      $composableBuilder(column: $table.groupId, builder: (column) => column);

  GeneratedColumn<String> get patientId =>
      $composableBuilder(column: $table.patientId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get goal =>
      $composableBuilder(column: $table.goal, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get stepsJson =>
      $composableBuilder(column: $table.stepsJson, builder: (column) => column);

  GeneratedColumn<String> get frequencyJson => $composableBuilder(
      column: $table.frequencyJson, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<String> get timeZone =>
      $composableBuilder(column: $table.timeZone, builder: (column) => column);

  GeneratedColumn<DateTime> get occurrencesGeneratedUntil => $composableBuilder(
      column: $table.occurrencesGeneratedUntil, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<String> get participantsJson => $composableBuilder(
      column: $table.participantsJson, builder: (column) => column);

  GeneratedColumn<String> get positiveReinforcement => $composableBuilder(
      column: $table.positiveReinforcement, builder: (column) => column);

  GeneratedColumn<int> get reminderMinutesBefore => $composableBuilder(
      column: $table.reminderMinutesBefore, builder: (column) => column);

  GeneratedColumn<bool> get useAlarm =>
      $composableBuilder(column: $table.useAlarm, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDirty =>
      $composableBuilder(column: $table.isDirty, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);
}

class $$LocalRoutinesTableTableManager extends RootTableManager<
    _$CalendarDatabase,
    $LocalRoutinesTable,
    LocalRoutineData,
    $$LocalRoutinesTableFilterComposer,
    $$LocalRoutinesTableOrderingComposer,
    $$LocalRoutinesTableAnnotationComposer,
    $$LocalRoutinesTableCreateCompanionBuilder,
    $$LocalRoutinesTableUpdateCompanionBuilder,
    (
      LocalRoutineData,
      BaseReferences<_$CalendarDatabase, $LocalRoutinesTable, LocalRoutineData>
    ),
    LocalRoutineData,
    PrefetchHooks Function()> {
  $$LocalRoutinesTableTableManager(
      _$CalendarDatabase db, $LocalRoutinesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalRoutinesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalRoutinesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalRoutinesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> groupId = const Value.absent(),
            Value<String> patientId = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String?> goal = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<String> stepsJson = const Value.absent(),
            Value<String> frequencyJson = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> startDate = const Value.absent(),
            Value<String> timeZone = const Value.absent(),
            Value<DateTime?> occurrencesGeneratedUntil = const Value.absent(),
            Value<DateTime?> endDate = const Value.absent(),
            Value<String> participantsJson = const Value.absent(),
            Value<String?> positiveReinforcement = const Value.absent(),
            Value<int> reminderMinutesBefore = const Value.absent(),
            Value<bool> useAlarm = const Value.absent(),
            Value<String> createdBy = const Value.absent(),
            Value<DateTime> lastSyncedAt = const Value.absent(),
            Value<bool> isDirty = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalRoutinesCompanion(
            id: id,
            groupId: groupId,
            patientId: patientId,
            title: title,
            goal: goal,
            category: category,
            stepsJson: stepsJson,
            frequencyJson: frequencyJson,
            isActive: isActive,
            createdAt: createdAt,
            startDate: startDate,
            timeZone: timeZone,
            occurrencesGeneratedUntil: occurrencesGeneratedUntil,
            endDate: endDate,
            participantsJson: participantsJson,
            positiveReinforcement: positiveReinforcement,
            reminderMinutesBefore: reminderMinutesBefore,
            useAlarm: useAlarm,
            createdBy: createdBy,
            lastSyncedAt: lastSyncedAt,
            isDirty: isDirty,
            syncStatus: syncStatus,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String groupId,
            required String patientId,
            required String title,
            Value<String?> goal = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<String> stepsJson = const Value.absent(),
            required String frequencyJson,
            Value<bool> isActive = const Value.absent(),
            required DateTime createdAt,
            required DateTime startDate,
            required String timeZone,
            Value<DateTime?> occurrencesGeneratedUntil = const Value.absent(),
            Value<DateTime?> endDate = const Value.absent(),
            Value<String> participantsJson = const Value.absent(),
            Value<String?> positiveReinforcement = const Value.absent(),
            Value<int> reminderMinutesBefore = const Value.absent(),
            Value<bool> useAlarm = const Value.absent(),
            required String createdBy,
            required DateTime lastSyncedAt,
            Value<bool> isDirty = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalRoutinesCompanion.insert(
            id: id,
            groupId: groupId,
            patientId: patientId,
            title: title,
            goal: goal,
            category: category,
            stepsJson: stepsJson,
            frequencyJson: frequencyJson,
            isActive: isActive,
            createdAt: createdAt,
            startDate: startDate,
            timeZone: timeZone,
            occurrencesGeneratedUntil: occurrencesGeneratedUntil,
            endDate: endDate,
            participantsJson: participantsJson,
            positiveReinforcement: positiveReinforcement,
            reminderMinutesBefore: reminderMinutesBefore,
            useAlarm: useAlarm,
            createdBy: createdBy,
            lastSyncedAt: lastSyncedAt,
            isDirty: isDirty,
            syncStatus: syncStatus,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LocalRoutinesTableProcessedTableManager = ProcessedTableManager<
    _$CalendarDatabase,
    $LocalRoutinesTable,
    LocalRoutineData,
    $$LocalRoutinesTableFilterComposer,
    $$LocalRoutinesTableOrderingComposer,
    $$LocalRoutinesTableAnnotationComposer,
    $$LocalRoutinesTableCreateCompanionBuilder,
    $$LocalRoutinesTableUpdateCompanionBuilder,
    (
      LocalRoutineData,
      BaseReferences<_$CalendarDatabase, $LocalRoutinesTable, LocalRoutineData>
    ),
    LocalRoutineData,
    PrefetchHooks Function()>;
typedef $$LocalRoutineOccurrencesTableCreateCompanionBuilder
    = LocalRoutineOccurrencesCompanion Function({
  required String id,
  required String routineId,
  required String groupId,
  required String patientId,
  required String routineTitle,
  required String routineCategory,
  required DateTime scheduledTime,
  Value<String> status,
  Value<String?> goal,
  Value<String> participantsJson,
  Value<String?> positiveReinforcement,
  Value<String> confirmationsJson,
  Value<String?> cancellationJson,
  Value<String?> rescheduleJson,
  Value<DateTime?> confirmedAt,
  Value<DateTime?> completedAt,
  required DateTime lastSyncedAt,
  Value<bool> isDirty,
  Value<String> syncStatus,
  Value<int> rowid,
});
typedef $$LocalRoutineOccurrencesTableUpdateCompanionBuilder
    = LocalRoutineOccurrencesCompanion Function({
  Value<String> id,
  Value<String> routineId,
  Value<String> groupId,
  Value<String> patientId,
  Value<String> routineTitle,
  Value<String> routineCategory,
  Value<DateTime> scheduledTime,
  Value<String> status,
  Value<String?> goal,
  Value<String> participantsJson,
  Value<String?> positiveReinforcement,
  Value<String> confirmationsJson,
  Value<String?> cancellationJson,
  Value<String?> rescheduleJson,
  Value<DateTime?> confirmedAt,
  Value<DateTime?> completedAt,
  Value<DateTime> lastSyncedAt,
  Value<bool> isDirty,
  Value<String> syncStatus,
  Value<int> rowid,
});

class $$LocalRoutineOccurrencesTableFilterComposer
    extends Composer<_$CalendarDatabase, $LocalRoutineOccurrencesTable> {
  $$LocalRoutineOccurrencesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get routineId => $composableBuilder(
      column: $table.routineId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get groupId => $composableBuilder(
      column: $table.groupId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get patientId => $composableBuilder(
      column: $table.patientId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get routineTitle => $composableBuilder(
      column: $table.routineTitle, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get routineCategory => $composableBuilder(
      column: $table.routineCategory,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get scheduledTime => $composableBuilder(
      column: $table.scheduledTime, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get goal => $composableBuilder(
      column: $table.goal, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get participantsJson => $composableBuilder(
      column: $table.participantsJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get positiveReinforcement => $composableBuilder(
      column: $table.positiveReinforcement,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get confirmationsJson => $composableBuilder(
      column: $table.confirmationsJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cancellationJson => $composableBuilder(
      column: $table.cancellationJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get rescheduleJson => $composableBuilder(
      column: $table.rescheduleJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get confirmedAt => $composableBuilder(
      column: $table.confirmedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
      column: $table.completedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isDirty => $composableBuilder(
      column: $table.isDirty, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnFilters(column));
}

class $$LocalRoutineOccurrencesTableOrderingComposer
    extends Composer<_$CalendarDatabase, $LocalRoutineOccurrencesTable> {
  $$LocalRoutineOccurrencesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get routineId => $composableBuilder(
      column: $table.routineId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get groupId => $composableBuilder(
      column: $table.groupId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get patientId => $composableBuilder(
      column: $table.patientId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get routineTitle => $composableBuilder(
      column: $table.routineTitle,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get routineCategory => $composableBuilder(
      column: $table.routineCategory,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get scheduledTime => $composableBuilder(
      column: $table.scheduledTime,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get goal => $composableBuilder(
      column: $table.goal, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get participantsJson => $composableBuilder(
      column: $table.participantsJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get positiveReinforcement => $composableBuilder(
      column: $table.positiveReinforcement,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get confirmationsJson => $composableBuilder(
      column: $table.confirmationsJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cancellationJson => $composableBuilder(
      column: $table.cancellationJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get rescheduleJson => $composableBuilder(
      column: $table.rescheduleJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get confirmedAt => $composableBuilder(
      column: $table.confirmedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
      column: $table.completedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isDirty => $composableBuilder(
      column: $table.isDirty, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => ColumnOrderings(column));
}

class $$LocalRoutineOccurrencesTableAnnotationComposer
    extends Composer<_$CalendarDatabase, $LocalRoutineOccurrencesTable> {
  $$LocalRoutineOccurrencesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get routineId =>
      $composableBuilder(column: $table.routineId, builder: (column) => column);

  GeneratedColumn<String> get groupId =>
      $composableBuilder(column: $table.groupId, builder: (column) => column);

  GeneratedColumn<String> get patientId =>
      $composableBuilder(column: $table.patientId, builder: (column) => column);

  GeneratedColumn<String> get routineTitle => $composableBuilder(
      column: $table.routineTitle, builder: (column) => column);

  GeneratedColumn<String> get routineCategory => $composableBuilder(
      column: $table.routineCategory, builder: (column) => column);

  GeneratedColumn<DateTime> get scheduledTime => $composableBuilder(
      column: $table.scheduledTime, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get goal =>
      $composableBuilder(column: $table.goal, builder: (column) => column);

  GeneratedColumn<String> get participantsJson => $composableBuilder(
      column: $table.participantsJson, builder: (column) => column);

  GeneratedColumn<String> get positiveReinforcement => $composableBuilder(
      column: $table.positiveReinforcement, builder: (column) => column);

  GeneratedColumn<String> get confirmationsJson => $composableBuilder(
      column: $table.confirmationsJson, builder: (column) => column);

  GeneratedColumn<String> get cancellationJson => $composableBuilder(
      column: $table.cancellationJson, builder: (column) => column);

  GeneratedColumn<String> get rescheduleJson => $composableBuilder(
      column: $table.rescheduleJson, builder: (column) => column);

  GeneratedColumn<DateTime> get confirmedAt => $composableBuilder(
      column: $table.confirmedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
      column: $table.completedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSyncedAt => $composableBuilder(
      column: $table.lastSyncedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDirty =>
      $composableBuilder(column: $table.isDirty, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
      column: $table.syncStatus, builder: (column) => column);
}

class $$LocalRoutineOccurrencesTableTableManager extends RootTableManager<
    _$CalendarDatabase,
    $LocalRoutineOccurrencesTable,
    LocalRoutineOccurrenceData,
    $$LocalRoutineOccurrencesTableFilterComposer,
    $$LocalRoutineOccurrencesTableOrderingComposer,
    $$LocalRoutineOccurrencesTableAnnotationComposer,
    $$LocalRoutineOccurrencesTableCreateCompanionBuilder,
    $$LocalRoutineOccurrencesTableUpdateCompanionBuilder,
    (
      LocalRoutineOccurrenceData,
      BaseReferences<_$CalendarDatabase, $LocalRoutineOccurrencesTable,
          LocalRoutineOccurrenceData>
    ),
    LocalRoutineOccurrenceData,
    PrefetchHooks Function()> {
  $$LocalRoutineOccurrencesTableTableManager(
      _$CalendarDatabase db, $LocalRoutineOccurrencesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalRoutineOccurrencesTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalRoutineOccurrencesTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalRoutineOccurrencesTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> routineId = const Value.absent(),
            Value<String> groupId = const Value.absent(),
            Value<String> patientId = const Value.absent(),
            Value<String> routineTitle = const Value.absent(),
            Value<String> routineCategory = const Value.absent(),
            Value<DateTime> scheduledTime = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String?> goal = const Value.absent(),
            Value<String> participantsJson = const Value.absent(),
            Value<String?> positiveReinforcement = const Value.absent(),
            Value<String> confirmationsJson = const Value.absent(),
            Value<String?> cancellationJson = const Value.absent(),
            Value<String?> rescheduleJson = const Value.absent(),
            Value<DateTime?> confirmedAt = const Value.absent(),
            Value<DateTime?> completedAt = const Value.absent(),
            Value<DateTime> lastSyncedAt = const Value.absent(),
            Value<bool> isDirty = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalRoutineOccurrencesCompanion(
            id: id,
            routineId: routineId,
            groupId: groupId,
            patientId: patientId,
            routineTitle: routineTitle,
            routineCategory: routineCategory,
            scheduledTime: scheduledTime,
            status: status,
            goal: goal,
            participantsJson: participantsJson,
            positiveReinforcement: positiveReinforcement,
            confirmationsJson: confirmationsJson,
            cancellationJson: cancellationJson,
            rescheduleJson: rescheduleJson,
            confirmedAt: confirmedAt,
            completedAt: completedAt,
            lastSyncedAt: lastSyncedAt,
            isDirty: isDirty,
            syncStatus: syncStatus,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String routineId,
            required String groupId,
            required String patientId,
            required String routineTitle,
            required String routineCategory,
            required DateTime scheduledTime,
            Value<String> status = const Value.absent(),
            Value<String?> goal = const Value.absent(),
            Value<String> participantsJson = const Value.absent(),
            Value<String?> positiveReinforcement = const Value.absent(),
            Value<String> confirmationsJson = const Value.absent(),
            Value<String?> cancellationJson = const Value.absent(),
            Value<String?> rescheduleJson = const Value.absent(),
            Value<DateTime?> confirmedAt = const Value.absent(),
            Value<DateTime?> completedAt = const Value.absent(),
            required DateTime lastSyncedAt,
            Value<bool> isDirty = const Value.absent(),
            Value<String> syncStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LocalRoutineOccurrencesCompanion.insert(
            id: id,
            routineId: routineId,
            groupId: groupId,
            patientId: patientId,
            routineTitle: routineTitle,
            routineCategory: routineCategory,
            scheduledTime: scheduledTime,
            status: status,
            goal: goal,
            participantsJson: participantsJson,
            positiveReinforcement: positiveReinforcement,
            confirmationsJson: confirmationsJson,
            cancellationJson: cancellationJson,
            rescheduleJson: rescheduleJson,
            confirmedAt: confirmedAt,
            completedAt: completedAt,
            lastSyncedAt: lastSyncedAt,
            isDirty: isDirty,
            syncStatus: syncStatus,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$LocalRoutineOccurrencesTableProcessedTableManager
    = ProcessedTableManager<
        _$CalendarDatabase,
        $LocalRoutineOccurrencesTable,
        LocalRoutineOccurrenceData,
        $$LocalRoutineOccurrencesTableFilterComposer,
        $$LocalRoutineOccurrencesTableOrderingComposer,
        $$LocalRoutineOccurrencesTableAnnotationComposer,
        $$LocalRoutineOccurrencesTableCreateCompanionBuilder,
        $$LocalRoutineOccurrencesTableUpdateCompanionBuilder,
        (
          LocalRoutineOccurrenceData,
          BaseReferences<_$CalendarDatabase, $LocalRoutineOccurrencesTable,
              LocalRoutineOccurrenceData>
        ),
        LocalRoutineOccurrenceData,
        PrefetchHooks Function()>;

class $CalendarDatabaseManager {
  final _$CalendarDatabase _db;
  $CalendarDatabaseManager(this._db);
  $$LocalMedicationsTableTableManager get localMedications =>
      $$LocalMedicationsTableTableManager(_db, _db.localMedications);
  $$LocalMedicationOccurrencesTableTableManager
      get localMedicationOccurrences =>
          $$LocalMedicationOccurrencesTableTableManager(
              _db, _db.localMedicationOccurrences);
  $$LocalEventsTableTableManager get localEvents =>
      $$LocalEventsTableTableManager(_db, _db.localEvents);
  $$LocalEventOccurrencesTableTableManager get localEventOccurrences =>
      $$LocalEventOccurrencesTableTableManager(_db, _db.localEventOccurrences);
  $$LocalRoutinesTableTableManager get localRoutines =>
      $$LocalRoutinesTableTableManager(_db, _db.localRoutines);
  $$LocalRoutineOccurrencesTableTableManager get localRoutineOccurrences =>
      $$LocalRoutineOccurrencesTableTableManager(
          _db, _db.localRoutineOccurrences);
}
