// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'health_dashboard.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ScoreSnapshot _$ScoreSnapshotFromJson(Map<String, dynamic> json) {
  return _ScoreSnapshot.fromJson(json);
}

/// @nodoc
mixin _$ScoreSnapshot {
  int get score => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime get date => throw _privateConstructorUsedError;

  /// Serializes this ScoreSnapshot to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ScoreSnapshot
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ScoreSnapshotCopyWith<ScoreSnapshot> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ScoreSnapshotCopyWith<$Res> {
  factory $ScoreSnapshotCopyWith(
          ScoreSnapshot value, $Res Function(ScoreSnapshot) then) =
      _$ScoreSnapshotCopyWithImpl<$Res, ScoreSnapshot>;
  @useResult
  $Res call({int score, @TimestampConverter() DateTime date});
}

/// @nodoc
class _$ScoreSnapshotCopyWithImpl<$Res, $Val extends ScoreSnapshot>
    implements $ScoreSnapshotCopyWith<$Res> {
  _$ScoreSnapshotCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ScoreSnapshot
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? score = null,
    Object? date = null,
  }) {
    return _then(_value.copyWith(
      score: null == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as int,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ScoreSnapshotImplCopyWith<$Res>
    implements $ScoreSnapshotCopyWith<$Res> {
  factory _$$ScoreSnapshotImplCopyWith(
          _$ScoreSnapshotImpl value, $Res Function(_$ScoreSnapshotImpl) then) =
      __$$ScoreSnapshotImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int score, @TimestampConverter() DateTime date});
}

/// @nodoc
class __$$ScoreSnapshotImplCopyWithImpl<$Res>
    extends _$ScoreSnapshotCopyWithImpl<$Res, _$ScoreSnapshotImpl>
    implements _$$ScoreSnapshotImplCopyWith<$Res> {
  __$$ScoreSnapshotImplCopyWithImpl(
      _$ScoreSnapshotImpl _value, $Res Function(_$ScoreSnapshotImpl) _then)
      : super(_value, _then);

  /// Create a copy of ScoreSnapshot
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? score = null,
    Object? date = null,
  }) {
    return _then(_$ScoreSnapshotImpl(
      score: null == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as int,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ScoreSnapshotImpl implements _ScoreSnapshot {
  const _$ScoreSnapshotImpl(
      {required this.score, @TimestampConverter() required this.date});

  factory _$ScoreSnapshotImpl.fromJson(Map<String, dynamic> json) =>
      _$$ScoreSnapshotImplFromJson(json);

  @override
  final int score;
  @override
  @TimestampConverter()
  final DateTime date;

  @override
  String toString() {
    return 'ScoreSnapshot(score: $score, date: $date)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ScoreSnapshotImpl &&
            (identical(other.score, score) || other.score == score) &&
            (identical(other.date, date) || other.date == date));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, score, date);

  /// Create a copy of ScoreSnapshot
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ScoreSnapshotImplCopyWith<_$ScoreSnapshotImpl> get copyWith =>
      __$$ScoreSnapshotImplCopyWithImpl<_$ScoreSnapshotImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ScoreSnapshotImplToJson(
      this,
    );
  }
}

abstract class _ScoreSnapshot implements ScoreSnapshot {
  const factory _ScoreSnapshot(
          {required final int score,
          @TimestampConverter() required final DateTime date}) =
      _$ScoreSnapshotImpl;

  factory _ScoreSnapshot.fromJson(Map<String, dynamic> json) =
      _$ScoreSnapshotImpl.fromJson;

  @override
  int get score;
  @override
  @TimestampConverter()
  DateTime get date;

  /// Create a copy of ScoreSnapshot
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ScoreSnapshotImplCopyWith<_$ScoreSnapshotImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AdherenceMetrics _$AdherenceMetricsFromJson(Map<String, dynamic> json) {
  return _AdherenceMetrics.fromJson(json);
}

/// @nodoc
mixin _$AdherenceMetrics {
  double get last7Days =>
      throw _privateConstructorUsedError; // Percentage 0.0-1.0
  double get last30Days => throw _privateConstructorUsedError;

  /// Serializes this AdherenceMetrics to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AdherenceMetrics
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdherenceMetricsCopyWith<AdherenceMetrics> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdherenceMetricsCopyWith<$Res> {
  factory $AdherenceMetricsCopyWith(
          AdherenceMetrics value, $Res Function(AdherenceMetrics) then) =
      _$AdherenceMetricsCopyWithImpl<$Res, AdherenceMetrics>;
  @useResult
  $Res call({double last7Days, double last30Days});
}

/// @nodoc
class _$AdherenceMetricsCopyWithImpl<$Res, $Val extends AdherenceMetrics>
    implements $AdherenceMetricsCopyWith<$Res> {
  _$AdherenceMetricsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdherenceMetrics
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? last7Days = null,
    Object? last30Days = null,
  }) {
    return _then(_value.copyWith(
      last7Days: null == last7Days
          ? _value.last7Days
          : last7Days // ignore: cast_nullable_to_non_nullable
              as double,
      last30Days: null == last30Days
          ? _value.last30Days
          : last30Days // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AdherenceMetricsImplCopyWith<$Res>
    implements $AdherenceMetricsCopyWith<$Res> {
  factory _$$AdherenceMetricsImplCopyWith(_$AdherenceMetricsImpl value,
          $Res Function(_$AdherenceMetricsImpl) then) =
      __$$AdherenceMetricsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double last7Days, double last30Days});
}

/// @nodoc
class __$$AdherenceMetricsImplCopyWithImpl<$Res>
    extends _$AdherenceMetricsCopyWithImpl<$Res, _$AdherenceMetricsImpl>
    implements _$$AdherenceMetricsImplCopyWith<$Res> {
  __$$AdherenceMetricsImplCopyWithImpl(_$AdherenceMetricsImpl _value,
      $Res Function(_$AdherenceMetricsImpl) _then)
      : super(_value, _then);

  /// Create a copy of AdherenceMetrics
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? last7Days = null,
    Object? last30Days = null,
  }) {
    return _then(_$AdherenceMetricsImpl(
      last7Days: null == last7Days
          ? _value.last7Days
          : last7Days // ignore: cast_nullable_to_non_nullable
              as double,
      last30Days: null == last30Days
          ? _value.last30Days
          : last30Days // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AdherenceMetricsImpl implements _AdherenceMetrics {
  const _$AdherenceMetricsImpl({this.last7Days = 0.0, this.last30Days = 0.0});

  factory _$AdherenceMetricsImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdherenceMetricsImplFromJson(json);

  @override
  @JsonKey()
  final double last7Days;
// Percentage 0.0-1.0
  @override
  @JsonKey()
  final double last30Days;

  @override
  String toString() {
    return 'AdherenceMetrics(last7Days: $last7Days, last30Days: $last30Days)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdherenceMetricsImpl &&
            (identical(other.last7Days, last7Days) ||
                other.last7Days == last7Days) &&
            (identical(other.last30Days, last30Days) ||
                other.last30Days == last30Days));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, last7Days, last30Days);

  /// Create a copy of AdherenceMetrics
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdherenceMetricsImplCopyWith<_$AdherenceMetricsImpl> get copyWith =>
      __$$AdherenceMetricsImplCopyWithImpl<_$AdherenceMetricsImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AdherenceMetricsImplToJson(
      this,
    );
  }
}

abstract class _AdherenceMetrics implements AdherenceMetrics {
  const factory _AdherenceMetrics(
      {final double last7Days,
      final double last30Days}) = _$AdherenceMetricsImpl;

  factory _AdherenceMetrics.fromJson(Map<String, dynamic> json) =
      _$AdherenceMetricsImpl.fromJson;

  @override
  double get last7Days; // Percentage 0.0-1.0
  @override
  double get last30Days;

  /// Create a copy of AdherenceMetrics
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdherenceMetricsImplCopyWith<_$AdherenceMetricsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

HealthDashboard _$HealthDashboardFromJson(Map<String, dynamic> json) {
  return _HealthDashboard.fromJson(json);
}

/// @nodoc
mixin _$HealthDashboard {
  @JsonKey(name: 'id')
  String? get id => throw _privateConstructorUsedError;
  String get patientId => throw _privateConstructorUsedError;
  String get groupId =>
      throw _privateConstructorUsedError; // Functional Assessment Scores
  ScoreSnapshot? get latestAdl => throw _privateConstructorUsedError;
  ScoreSnapshot? get latestIadl =>
      throw _privateConstructorUsedError; // Cognitive Assessment Scores
  ScoreSnapshot? get latestMiniCog =>
      throw _privateConstructorUsedError; // Behavioral/Emotional Scores
  ScoreSnapshot? get latestGds5 =>
      throw _privateConstructorUsedError; // Neuropsychiatric Scores
  ScoreSnapshot? get latestNpiq =>
      throw _privateConstructorUsedError; // Adherence Metrics
  AdherenceMetrics? get medicationAdherence =>
      throw _privateConstructorUsedError;
  AdherenceMetrics? get routineCompletion =>
      throw _privateConstructorUsedError; // Last updated timestamp
  @TimestampConverter()
  DateTime? get lastUpdated =>
      throw _privateConstructorUsedError; // Optional: Quick stats
  int get totalAssessments =>
      throw _privateConstructorUsedError; // Total number of assessments completed
  int get assessmentsThisMonth => throw _privateConstructorUsedError;

  /// Serializes this HealthDashboard to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HealthDashboard
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HealthDashboardCopyWith<HealthDashboard> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HealthDashboardCopyWith<$Res> {
  factory $HealthDashboardCopyWith(
          HealthDashboard value, $Res Function(HealthDashboard) then) =
      _$HealthDashboardCopyWithImpl<$Res, HealthDashboard>;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      String patientId,
      String groupId,
      ScoreSnapshot? latestAdl,
      ScoreSnapshot? latestIadl,
      ScoreSnapshot? latestMiniCog,
      ScoreSnapshot? latestGds5,
      ScoreSnapshot? latestNpiq,
      AdherenceMetrics? medicationAdherence,
      AdherenceMetrics? routineCompletion,
      @TimestampConverter() DateTime? lastUpdated,
      int totalAssessments,
      int assessmentsThisMonth});

  $ScoreSnapshotCopyWith<$Res>? get latestAdl;
  $ScoreSnapshotCopyWith<$Res>? get latestIadl;
  $ScoreSnapshotCopyWith<$Res>? get latestMiniCog;
  $ScoreSnapshotCopyWith<$Res>? get latestGds5;
  $ScoreSnapshotCopyWith<$Res>? get latestNpiq;
  $AdherenceMetricsCopyWith<$Res>? get medicationAdherence;
  $AdherenceMetricsCopyWith<$Res>? get routineCompletion;
}

/// @nodoc
class _$HealthDashboardCopyWithImpl<$Res, $Val extends HealthDashboard>
    implements $HealthDashboardCopyWith<$Res> {
  _$HealthDashboardCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HealthDashboard
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? patientId = null,
    Object? groupId = null,
    Object? latestAdl = freezed,
    Object? latestIadl = freezed,
    Object? latestMiniCog = freezed,
    Object? latestGds5 = freezed,
    Object? latestNpiq = freezed,
    Object? medicationAdherence = freezed,
    Object? routineCompletion = freezed,
    Object? lastUpdated = freezed,
    Object? totalAssessments = null,
    Object? assessmentsThisMonth = null,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      patientId: null == patientId
          ? _value.patientId
          : patientId // ignore: cast_nullable_to_non_nullable
              as String,
      groupId: null == groupId
          ? _value.groupId
          : groupId // ignore: cast_nullable_to_non_nullable
              as String,
      latestAdl: freezed == latestAdl
          ? _value.latestAdl
          : latestAdl // ignore: cast_nullable_to_non_nullable
              as ScoreSnapshot?,
      latestIadl: freezed == latestIadl
          ? _value.latestIadl
          : latestIadl // ignore: cast_nullable_to_non_nullable
              as ScoreSnapshot?,
      latestMiniCog: freezed == latestMiniCog
          ? _value.latestMiniCog
          : latestMiniCog // ignore: cast_nullable_to_non_nullable
              as ScoreSnapshot?,
      latestGds5: freezed == latestGds5
          ? _value.latestGds5
          : latestGds5 // ignore: cast_nullable_to_non_nullable
              as ScoreSnapshot?,
      latestNpiq: freezed == latestNpiq
          ? _value.latestNpiq
          : latestNpiq // ignore: cast_nullable_to_non_nullable
              as ScoreSnapshot?,
      medicationAdherence: freezed == medicationAdherence
          ? _value.medicationAdherence
          : medicationAdherence // ignore: cast_nullable_to_non_nullable
              as AdherenceMetrics?,
      routineCompletion: freezed == routineCompletion
          ? _value.routineCompletion
          : routineCompletion // ignore: cast_nullable_to_non_nullable
              as AdherenceMetrics?,
      lastUpdated: freezed == lastUpdated
          ? _value.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      totalAssessments: null == totalAssessments
          ? _value.totalAssessments
          : totalAssessments // ignore: cast_nullable_to_non_nullable
              as int,
      assessmentsThisMonth: null == assessmentsThisMonth
          ? _value.assessmentsThisMonth
          : assessmentsThisMonth // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }

  /// Create a copy of HealthDashboard
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ScoreSnapshotCopyWith<$Res>? get latestAdl {
    if (_value.latestAdl == null) {
      return null;
    }

    return $ScoreSnapshotCopyWith<$Res>(_value.latestAdl!, (value) {
      return _then(_value.copyWith(latestAdl: value) as $Val);
    });
  }

  /// Create a copy of HealthDashboard
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ScoreSnapshotCopyWith<$Res>? get latestIadl {
    if (_value.latestIadl == null) {
      return null;
    }

    return $ScoreSnapshotCopyWith<$Res>(_value.latestIadl!, (value) {
      return _then(_value.copyWith(latestIadl: value) as $Val);
    });
  }

  /// Create a copy of HealthDashboard
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ScoreSnapshotCopyWith<$Res>? get latestMiniCog {
    if (_value.latestMiniCog == null) {
      return null;
    }

    return $ScoreSnapshotCopyWith<$Res>(_value.latestMiniCog!, (value) {
      return _then(_value.copyWith(latestMiniCog: value) as $Val);
    });
  }

  /// Create a copy of HealthDashboard
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ScoreSnapshotCopyWith<$Res>? get latestGds5 {
    if (_value.latestGds5 == null) {
      return null;
    }

    return $ScoreSnapshotCopyWith<$Res>(_value.latestGds5!, (value) {
      return _then(_value.copyWith(latestGds5: value) as $Val);
    });
  }

  /// Create a copy of HealthDashboard
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ScoreSnapshotCopyWith<$Res>? get latestNpiq {
    if (_value.latestNpiq == null) {
      return null;
    }

    return $ScoreSnapshotCopyWith<$Res>(_value.latestNpiq!, (value) {
      return _then(_value.copyWith(latestNpiq: value) as $Val);
    });
  }

  /// Create a copy of HealthDashboard
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AdherenceMetricsCopyWith<$Res>? get medicationAdherence {
    if (_value.medicationAdherence == null) {
      return null;
    }

    return $AdherenceMetricsCopyWith<$Res>(_value.medicationAdherence!,
        (value) {
      return _then(_value.copyWith(medicationAdherence: value) as $Val);
    });
  }

  /// Create a copy of HealthDashboard
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AdherenceMetricsCopyWith<$Res>? get routineCompletion {
    if (_value.routineCompletion == null) {
      return null;
    }

    return $AdherenceMetricsCopyWith<$Res>(_value.routineCompletion!, (value) {
      return _then(_value.copyWith(routineCompletion: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$HealthDashboardImplCopyWith<$Res>
    implements $HealthDashboardCopyWith<$Res> {
  factory _$$HealthDashboardImplCopyWith(_$HealthDashboardImpl value,
          $Res Function(_$HealthDashboardImpl) then) =
      __$$HealthDashboardImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      String patientId,
      String groupId,
      ScoreSnapshot? latestAdl,
      ScoreSnapshot? latestIadl,
      ScoreSnapshot? latestMiniCog,
      ScoreSnapshot? latestGds5,
      ScoreSnapshot? latestNpiq,
      AdherenceMetrics? medicationAdherence,
      AdherenceMetrics? routineCompletion,
      @TimestampConverter() DateTime? lastUpdated,
      int totalAssessments,
      int assessmentsThisMonth});

  @override
  $ScoreSnapshotCopyWith<$Res>? get latestAdl;
  @override
  $ScoreSnapshotCopyWith<$Res>? get latestIadl;
  @override
  $ScoreSnapshotCopyWith<$Res>? get latestMiniCog;
  @override
  $ScoreSnapshotCopyWith<$Res>? get latestGds5;
  @override
  $ScoreSnapshotCopyWith<$Res>? get latestNpiq;
  @override
  $AdherenceMetricsCopyWith<$Res>? get medicationAdherence;
  @override
  $AdherenceMetricsCopyWith<$Res>? get routineCompletion;
}

/// @nodoc
class __$$HealthDashboardImplCopyWithImpl<$Res>
    extends _$HealthDashboardCopyWithImpl<$Res, _$HealthDashboardImpl>
    implements _$$HealthDashboardImplCopyWith<$Res> {
  __$$HealthDashboardImplCopyWithImpl(
      _$HealthDashboardImpl _value, $Res Function(_$HealthDashboardImpl) _then)
      : super(_value, _then);

  /// Create a copy of HealthDashboard
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? patientId = null,
    Object? groupId = null,
    Object? latestAdl = freezed,
    Object? latestIadl = freezed,
    Object? latestMiniCog = freezed,
    Object? latestGds5 = freezed,
    Object? latestNpiq = freezed,
    Object? medicationAdherence = freezed,
    Object? routineCompletion = freezed,
    Object? lastUpdated = freezed,
    Object? totalAssessments = null,
    Object? assessmentsThisMonth = null,
  }) {
    return _then(_$HealthDashboardImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      patientId: null == patientId
          ? _value.patientId
          : patientId // ignore: cast_nullable_to_non_nullable
              as String,
      groupId: null == groupId
          ? _value.groupId
          : groupId // ignore: cast_nullable_to_non_nullable
              as String,
      latestAdl: freezed == latestAdl
          ? _value.latestAdl
          : latestAdl // ignore: cast_nullable_to_non_nullable
              as ScoreSnapshot?,
      latestIadl: freezed == latestIadl
          ? _value.latestIadl
          : latestIadl // ignore: cast_nullable_to_non_nullable
              as ScoreSnapshot?,
      latestMiniCog: freezed == latestMiniCog
          ? _value.latestMiniCog
          : latestMiniCog // ignore: cast_nullable_to_non_nullable
              as ScoreSnapshot?,
      latestGds5: freezed == latestGds5
          ? _value.latestGds5
          : latestGds5 // ignore: cast_nullable_to_non_nullable
              as ScoreSnapshot?,
      latestNpiq: freezed == latestNpiq
          ? _value.latestNpiq
          : latestNpiq // ignore: cast_nullable_to_non_nullable
              as ScoreSnapshot?,
      medicationAdherence: freezed == medicationAdherence
          ? _value.medicationAdherence
          : medicationAdherence // ignore: cast_nullable_to_non_nullable
              as AdherenceMetrics?,
      routineCompletion: freezed == routineCompletion
          ? _value.routineCompletion
          : routineCompletion // ignore: cast_nullable_to_non_nullable
              as AdherenceMetrics?,
      lastUpdated: freezed == lastUpdated
          ? _value.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      totalAssessments: null == totalAssessments
          ? _value.totalAssessments
          : totalAssessments // ignore: cast_nullable_to_non_nullable
              as int,
      assessmentsThisMonth: null == assessmentsThisMonth
          ? _value.assessmentsThisMonth
          : assessmentsThisMonth // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HealthDashboardImpl implements _HealthDashboard {
  const _$HealthDashboardImpl(
      {@JsonKey(name: 'id') this.id,
      required this.patientId,
      required this.groupId,
      this.latestAdl,
      this.latestIadl,
      this.latestMiniCog,
      this.latestGds5,
      this.latestNpiq,
      this.medicationAdherence,
      this.routineCompletion,
      @TimestampConverter() this.lastUpdated,
      this.totalAssessments = 0,
      this.assessmentsThisMonth = 0});

  factory _$HealthDashboardImpl.fromJson(Map<String, dynamic> json) =>
      _$$HealthDashboardImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final String? id;
  @override
  final String patientId;
  @override
  final String groupId;
// Functional Assessment Scores
  @override
  final ScoreSnapshot? latestAdl;
  @override
  final ScoreSnapshot? latestIadl;
// Cognitive Assessment Scores
  @override
  final ScoreSnapshot? latestMiniCog;
// Behavioral/Emotional Scores
  @override
  final ScoreSnapshot? latestGds5;
// Neuropsychiatric Scores
  @override
  final ScoreSnapshot? latestNpiq;
// Adherence Metrics
  @override
  final AdherenceMetrics? medicationAdherence;
  @override
  final AdherenceMetrics? routineCompletion;
// Last updated timestamp
  @override
  @TimestampConverter()
  final DateTime? lastUpdated;
// Optional: Quick stats
  @override
  @JsonKey()
  final int totalAssessments;
// Total number of assessments completed
  @override
  @JsonKey()
  final int assessmentsThisMonth;

  @override
  String toString() {
    return 'HealthDashboard(id: $id, patientId: $patientId, groupId: $groupId, latestAdl: $latestAdl, latestIadl: $latestIadl, latestMiniCog: $latestMiniCog, latestGds5: $latestGds5, latestNpiq: $latestNpiq, medicationAdherence: $medicationAdherence, routineCompletion: $routineCompletion, lastUpdated: $lastUpdated, totalAssessments: $totalAssessments, assessmentsThisMonth: $assessmentsThisMonth)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HealthDashboardImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.patientId, patientId) ||
                other.patientId == patientId) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.latestAdl, latestAdl) ||
                other.latestAdl == latestAdl) &&
            (identical(other.latestIadl, latestIadl) ||
                other.latestIadl == latestIadl) &&
            (identical(other.latestMiniCog, latestMiniCog) ||
                other.latestMiniCog == latestMiniCog) &&
            (identical(other.latestGds5, latestGds5) ||
                other.latestGds5 == latestGds5) &&
            (identical(other.latestNpiq, latestNpiq) ||
                other.latestNpiq == latestNpiq) &&
            (identical(other.medicationAdherence, medicationAdherence) ||
                other.medicationAdherence == medicationAdherence) &&
            (identical(other.routineCompletion, routineCompletion) ||
                other.routineCompletion == routineCompletion) &&
            (identical(other.lastUpdated, lastUpdated) ||
                other.lastUpdated == lastUpdated) &&
            (identical(other.totalAssessments, totalAssessments) ||
                other.totalAssessments == totalAssessments) &&
            (identical(other.assessmentsThisMonth, assessmentsThisMonth) ||
                other.assessmentsThisMonth == assessmentsThisMonth));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      patientId,
      groupId,
      latestAdl,
      latestIadl,
      latestMiniCog,
      latestGds5,
      latestNpiq,
      medicationAdherence,
      routineCompletion,
      lastUpdated,
      totalAssessments,
      assessmentsThisMonth);

  /// Create a copy of HealthDashboard
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HealthDashboardImplCopyWith<_$HealthDashboardImpl> get copyWith =>
      __$$HealthDashboardImplCopyWithImpl<_$HealthDashboardImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HealthDashboardImplToJson(
      this,
    );
  }
}

abstract class _HealthDashboard implements HealthDashboard {
  const factory _HealthDashboard(
      {@JsonKey(name: 'id') final String? id,
      required final String patientId,
      required final String groupId,
      final ScoreSnapshot? latestAdl,
      final ScoreSnapshot? latestIadl,
      final ScoreSnapshot? latestMiniCog,
      final ScoreSnapshot? latestGds5,
      final ScoreSnapshot? latestNpiq,
      final AdherenceMetrics? medicationAdherence,
      final AdherenceMetrics? routineCompletion,
      @TimestampConverter() final DateTime? lastUpdated,
      final int totalAssessments,
      final int assessmentsThisMonth}) = _$HealthDashboardImpl;

  factory _HealthDashboard.fromJson(Map<String, dynamic> json) =
      _$HealthDashboardImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  String? get id;
  @override
  String get patientId;
  @override
  String get groupId; // Functional Assessment Scores
  @override
  ScoreSnapshot? get latestAdl;
  @override
  ScoreSnapshot? get latestIadl; // Cognitive Assessment Scores
  @override
  ScoreSnapshot? get latestMiniCog; // Behavioral/Emotional Scores
  @override
  ScoreSnapshot? get latestGds5; // Neuropsychiatric Scores
  @override
  ScoreSnapshot? get latestNpiq; // Adherence Metrics
  @override
  AdherenceMetrics? get medicationAdherence;
  @override
  AdherenceMetrics? get routineCompletion; // Last updated timestamp
  @override
  @TimestampConverter()
  DateTime? get lastUpdated; // Optional: Quick stats
  @override
  int get totalAssessments; // Total number of assessments completed
  @override
  int get assessmentsThisMonth;

  /// Create a copy of HealthDashboard
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HealthDashboardImplCopyWith<_$HealthDashboardImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
