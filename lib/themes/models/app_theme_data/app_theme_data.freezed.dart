// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_theme_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$AppThemeData {
  AppThemeColorData get color => throw _privateConstructorUsedError;

  /// Create a copy of AppThemeData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AppThemeDataCopyWith<AppThemeData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AppThemeDataCopyWith<$Res> {
  factory $AppThemeDataCopyWith(
          AppThemeData value, $Res Function(AppThemeData) then) =
      _$AppThemeDataCopyWithImpl<$Res, AppThemeData>;
  @useResult
  $Res call({AppThemeColorData color});

  $AppThemeColorDataCopyWith<$Res> get color;
}

/// @nodoc
class _$AppThemeDataCopyWithImpl<$Res, $Val extends AppThemeData>
    implements $AppThemeDataCopyWith<$Res> {
  _$AppThemeDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AppThemeData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? color = null,
  }) {
    return _then(_value.copyWith(
      color: null == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as AppThemeColorData,
    ) as $Val);
  }

  /// Create a copy of AppThemeData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AppThemeColorDataCopyWith<$Res> get color {
    return $AppThemeColorDataCopyWith<$Res>(_value.color, (value) {
      return _then(_value.copyWith(color: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AppThemeDataImplCopyWith<$Res>
    implements $AppThemeDataCopyWith<$Res> {
  factory _$$AppThemeDataImplCopyWith(
          _$AppThemeDataImpl value, $Res Function(_$AppThemeDataImpl) then) =
      __$$AppThemeDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({AppThemeColorData color});

  @override
  $AppThemeColorDataCopyWith<$Res> get color;
}

/// @nodoc
class __$$AppThemeDataImplCopyWithImpl<$Res>
    extends _$AppThemeDataCopyWithImpl<$Res, _$AppThemeDataImpl>
    implements _$$AppThemeDataImplCopyWith<$Res> {
  __$$AppThemeDataImplCopyWithImpl(
      _$AppThemeDataImpl _value, $Res Function(_$AppThemeDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of AppThemeData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? color = null,
  }) {
    return _then(_$AppThemeDataImpl(
      color: null == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as AppThemeColorData,
    ));
  }
}

/// @nodoc

class _$AppThemeDataImpl implements _AppThemeData {
  const _$AppThemeDataImpl({this.color = const AppThemeColorData()});

  @override
  @JsonKey()
  final AppThemeColorData color;

  @override
  String toString() {
    return 'AppThemeData(color: $color)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AppThemeDataImpl &&
            (identical(other.color, color) || other.color == color));
  }

  @override
  int get hashCode => Object.hash(runtimeType, color);

  /// Create a copy of AppThemeData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AppThemeDataImplCopyWith<_$AppThemeDataImpl> get copyWith =>
      __$$AppThemeDataImplCopyWithImpl<_$AppThemeDataImpl>(this, _$identity);
}

abstract class _AppThemeData implements AppThemeData {
  const factory _AppThemeData({final AppThemeColorData color}) =
      _$AppThemeDataImpl;

  @override
  AppThemeColorData get color;

  /// Create a copy of AppThemeData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AppThemeDataImplCopyWith<_$AppThemeDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$AppThemeColorData {
  Color get primary => throw _privateConstructorUsedError;
  Color get background => throw _privateConstructorUsedError;
  Color get neutral => throw _privateConstructorUsedError;

  /// Create a copy of AppThemeColorData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AppThemeColorDataCopyWith<AppThemeColorData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AppThemeColorDataCopyWith<$Res> {
  factory $AppThemeColorDataCopyWith(
          AppThemeColorData value, $Res Function(AppThemeColorData) then) =
      _$AppThemeColorDataCopyWithImpl<$Res, AppThemeColorData>;
  @useResult
  $Res call({Color primary, Color background, Color neutral});
}

/// @nodoc
class _$AppThemeColorDataCopyWithImpl<$Res, $Val extends AppThemeColorData>
    implements $AppThemeColorDataCopyWith<$Res> {
  _$AppThemeColorDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AppThemeColorData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? primary = null,
    Object? background = null,
    Object? neutral = null,
  }) {
    return _then(_value.copyWith(
      primary: null == primary
          ? _value.primary
          : primary // ignore: cast_nullable_to_non_nullable
              as Color,
      background: null == background
          ? _value.background
          : background // ignore: cast_nullable_to_non_nullable
              as Color,
      neutral: null == neutral
          ? _value.neutral
          : neutral // ignore: cast_nullable_to_non_nullable
              as Color,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AppThemeColorDataImplCopyWith<$Res>
    implements $AppThemeColorDataCopyWith<$Res> {
  factory _$$AppThemeColorDataImplCopyWith(_$AppThemeColorDataImpl value,
          $Res Function(_$AppThemeColorDataImpl) then) =
      __$$AppThemeColorDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({Color primary, Color background, Color neutral});
}

/// @nodoc
class __$$AppThemeColorDataImplCopyWithImpl<$Res>
    extends _$AppThemeColorDataCopyWithImpl<$Res, _$AppThemeColorDataImpl>
    implements _$$AppThemeColorDataImplCopyWith<$Res> {
  __$$AppThemeColorDataImplCopyWithImpl(_$AppThemeColorDataImpl _value,
      $Res Function(_$AppThemeColorDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of AppThemeColorData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? primary = null,
    Object? background = null,
    Object? neutral = null,
  }) {
    return _then(_$AppThemeColorDataImpl(
      primary: null == primary
          ? _value.primary
          : primary // ignore: cast_nullable_to_non_nullable
              as Color,
      background: null == background
          ? _value.background
          : background // ignore: cast_nullable_to_non_nullable
              as Color,
      neutral: null == neutral
          ? _value.neutral
          : neutral // ignore: cast_nullable_to_non_nullable
              as Color,
    ));
  }
}

/// @nodoc

class _$AppThemeColorDataImpl implements _AppThemeColorData {
  const _$AppThemeColorDataImpl(
      {this.primary = const Color(0xffCF9FFF),
      this.background = const Color(0xff212121),
      this.neutral = const Color(0xffb4b4b4)});

  @override
  @JsonKey()
  final Color primary;
  @override
  @JsonKey()
  final Color background;
  @override
  @JsonKey()
  final Color neutral;

  @override
  String toString() {
    return 'AppThemeColorData(primary: $primary, background: $background, neutral: $neutral)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AppThemeColorDataImpl &&
            (identical(other.primary, primary) || other.primary == primary) &&
            (identical(other.background, background) ||
                other.background == background) &&
            (identical(other.neutral, neutral) || other.neutral == neutral));
  }

  @override
  int get hashCode => Object.hash(runtimeType, primary, background, neutral);

  /// Create a copy of AppThemeColorData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AppThemeColorDataImplCopyWith<_$AppThemeColorDataImpl> get copyWith =>
      __$$AppThemeColorDataImplCopyWithImpl<_$AppThemeColorDataImpl>(
          this, _$identity);
}

abstract class _AppThemeColorData implements AppThemeColorData {
  const factory _AppThemeColorData(
      {final Color primary,
      final Color background,
      final Color neutral}) = _$AppThemeColorDataImpl;

  @override
  Color get primary;
  @override
  Color get background;
  @override
  Color get neutral;

  /// Create a copy of AppThemeColorData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AppThemeColorDataImplCopyWith<_$AppThemeColorDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
