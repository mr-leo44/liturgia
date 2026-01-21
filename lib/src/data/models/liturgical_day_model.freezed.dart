// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'liturgical_day_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LiturgicalDayModel _$LiturgicalDayModelFromJson(Map<String, dynamic> json) {
  return _LiturgicalDayModel.fromJson(json);
}

/// @nodoc
mixin _$LiturgicalDayModel {
  String get date => throw _privateConstructorUsedError;
  String get season => throw _privateConstructorUsedError;
  List<CelebrationModel> get celebrations => throw _privateConstructorUsedError;

  /// Serializes this LiturgicalDayModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LiturgicalDayModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LiturgicalDayModelCopyWith<LiturgicalDayModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LiturgicalDayModelCopyWith<$Res> {
  factory $LiturgicalDayModelCopyWith(
          LiturgicalDayModel value, $Res Function(LiturgicalDayModel) then) =
      _$LiturgicalDayModelCopyWithImpl<$Res, LiturgicalDayModel>;
  @useResult
  $Res call({String date, String season, List<CelebrationModel> celebrations});
}

/// @nodoc
class _$LiturgicalDayModelCopyWithImpl<$Res, $Val extends LiturgicalDayModel>
    implements $LiturgicalDayModelCopyWith<$Res> {
  _$LiturgicalDayModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LiturgicalDayModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? season = null,
    Object? celebrations = null,
  }) {
    return _then(_value.copyWith(
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      season: null == season
          ? _value.season
          : season // ignore: cast_nullable_to_non_nullable
              as String,
      celebrations: null == celebrations
          ? _value.celebrations
          : celebrations // ignore: cast_nullable_to_non_nullable
              as List<CelebrationModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LiturgicalDayModelImplCopyWith<$Res>
    implements $LiturgicalDayModelCopyWith<$Res> {
  factory _$$LiturgicalDayModelImplCopyWith(_$LiturgicalDayModelImpl value,
          $Res Function(_$LiturgicalDayModelImpl) then) =
      __$$LiturgicalDayModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String date, String season, List<CelebrationModel> celebrations});
}

/// @nodoc
class __$$LiturgicalDayModelImplCopyWithImpl<$Res>
    extends _$LiturgicalDayModelCopyWithImpl<$Res, _$LiturgicalDayModelImpl>
    implements _$$LiturgicalDayModelImplCopyWith<$Res> {
  __$$LiturgicalDayModelImplCopyWithImpl(_$LiturgicalDayModelImpl _value,
      $Res Function(_$LiturgicalDayModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of LiturgicalDayModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? season = null,
    Object? celebrations = null,
  }) {
    return _then(_$LiturgicalDayModelImpl(
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      season: null == season
          ? _value.season
          : season // ignore: cast_nullable_to_non_nullable
              as String,
      celebrations: null == celebrations
          ? _value._celebrations
          : celebrations // ignore: cast_nullable_to_non_nullable
              as List<CelebrationModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LiturgicalDayModelImpl implements _LiturgicalDayModel {
  const _$LiturgicalDayModelImpl(
      {required this.date,
      required this.season,
      required final List<CelebrationModel> celebrations})
      : _celebrations = celebrations;

  factory _$LiturgicalDayModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$LiturgicalDayModelImplFromJson(json);

  @override
  final String date;
  @override
  final String season;
  final List<CelebrationModel> _celebrations;
  @override
  List<CelebrationModel> get celebrations {
    if (_celebrations is EqualUnmodifiableListView) return _celebrations;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_celebrations);
  }

  @override
  String toString() {
    return 'LiturgicalDayModel(date: $date, season: $season, celebrations: $celebrations)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LiturgicalDayModelImpl &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.season, season) || other.season == season) &&
            const DeepCollectionEquality()
                .equals(other._celebrations, _celebrations));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, date, season,
      const DeepCollectionEquality().hash(_celebrations));

  /// Create a copy of LiturgicalDayModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LiturgicalDayModelImplCopyWith<_$LiturgicalDayModelImpl> get copyWith =>
      __$$LiturgicalDayModelImplCopyWithImpl<_$LiturgicalDayModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LiturgicalDayModelImplToJson(
      this,
    );
  }
}

abstract class _LiturgicalDayModel implements LiturgicalDayModel {
  const factory _LiturgicalDayModel(
          {required final String date,
          required final String season,
          required final List<CelebrationModel> celebrations}) =
      _$LiturgicalDayModelImpl;

  factory _LiturgicalDayModel.fromJson(Map<String, dynamic> json) =
      _$LiturgicalDayModelImpl.fromJson;

  @override
  String get date;
  @override
  String get season;
  @override
  List<CelebrationModel> get celebrations;

  /// Create a copy of LiturgicalDayModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LiturgicalDayModelImplCopyWith<_$LiturgicalDayModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CelebrationModel _$CelebrationModelFromJson(Map<String, dynamic> json) {
  return _CelebrationModel.fromJson(json);
}

/// @nodoc
mixin _$CelebrationModel {
  String get title => throw _privateConstructorUsedError;
  String get colour => throw _privateConstructorUsedError;
  String get rank => throw _privateConstructorUsedError;

  /// Serializes this CelebrationModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CelebrationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CelebrationModelCopyWith<CelebrationModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CelebrationModelCopyWith<$Res> {
  factory $CelebrationModelCopyWith(
          CelebrationModel value, $Res Function(CelebrationModel) then) =
      _$CelebrationModelCopyWithImpl<$Res, CelebrationModel>;
  @useResult
  $Res call({String title, String colour, String rank});
}

/// @nodoc
class _$CelebrationModelCopyWithImpl<$Res, $Val extends CelebrationModel>
    implements $CelebrationModelCopyWith<$Res> {
  _$CelebrationModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CelebrationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? colour = null,
    Object? rank = null,
  }) {
    return _then(_value.copyWith(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      colour: null == colour
          ? _value.colour
          : colour // ignore: cast_nullable_to_non_nullable
              as String,
      rank: null == rank
          ? _value.rank
          : rank // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CelebrationModelImplCopyWith<$Res>
    implements $CelebrationModelCopyWith<$Res> {
  factory _$$CelebrationModelImplCopyWith(_$CelebrationModelImpl value,
          $Res Function(_$CelebrationModelImpl) then) =
      __$$CelebrationModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String title, String colour, String rank});
}

/// @nodoc
class __$$CelebrationModelImplCopyWithImpl<$Res>
    extends _$CelebrationModelCopyWithImpl<$Res, _$CelebrationModelImpl>
    implements _$$CelebrationModelImplCopyWith<$Res> {
  __$$CelebrationModelImplCopyWithImpl(_$CelebrationModelImpl _value,
      $Res Function(_$CelebrationModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of CelebrationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? colour = null,
    Object? rank = null,
  }) {
    return _then(_$CelebrationModelImpl(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      colour: null == colour
          ? _value.colour
          : colour // ignore: cast_nullable_to_non_nullable
              as String,
      rank: null == rank
          ? _value.rank
          : rank // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CelebrationModelImpl implements _CelebrationModel {
  const _$CelebrationModelImpl(
      {required this.title, required this.colour, required this.rank});

  factory _$CelebrationModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CelebrationModelImplFromJson(json);

  @override
  final String title;
  @override
  final String colour;
  @override
  final String rank;

  @override
  String toString() {
    return 'CelebrationModel(title: $title, colour: $colour, rank: $rank)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CelebrationModelImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.colour, colour) || other.colour == colour) &&
            (identical(other.rank, rank) || other.rank == rank));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, title, colour, rank);

  /// Create a copy of CelebrationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CelebrationModelImplCopyWith<_$CelebrationModelImpl> get copyWith =>
      __$$CelebrationModelImplCopyWithImpl<_$CelebrationModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CelebrationModelImplToJson(
      this,
    );
  }
}

abstract class _CelebrationModel implements CelebrationModel {
  const factory _CelebrationModel(
      {required final String title,
      required final String colour,
      required final String rank}) = _$CelebrationModelImpl;

  factory _CelebrationModel.fromJson(Map<String, dynamic> json) =
      _$CelebrationModelImpl.fromJson;

  @override
  String get title;
  @override
  String get colour;
  @override
  String get rank;

  /// Create a copy of CelebrationModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CelebrationModelImplCopyWith<_$CelebrationModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
