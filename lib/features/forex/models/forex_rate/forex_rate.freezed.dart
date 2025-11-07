// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'forex_rate.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ForexRate _$ForexRateFromJson(Map<String, dynamic> json) {
  return _ForexRate.fromJson(json);
}

/// @nodoc
mixin _$ForexRate {
  @JsonKey(name: 'displaySymbol')
  String get symbol => throw _privateConstructorUsedError;
  @JsonKey(name: 'price')
  double get currentPrice => throw _privateConstructorUsedError;
  @JsonKey(name: 'change')
  double get change => throw _privateConstructorUsedError;
  @JsonKey(name: 'percent_change')
  double get percentChange => throw _privateConstructorUsedError;

  /// Serializes this ForexRate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ForexRate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ForexRateCopyWith<ForexRate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ForexRateCopyWith<$Res> {
  factory $ForexRateCopyWith(ForexRate value, $Res Function(ForexRate) then) =
      _$ForexRateCopyWithImpl<$Res, ForexRate>;
  @useResult
  $Res call(
      {@JsonKey(name: 'displaySymbol') String symbol,
      @JsonKey(name: 'price') double currentPrice,
      @JsonKey(name: 'change') double change,
      @JsonKey(name: 'percent_change') double percentChange});
}

/// @nodoc
class _$ForexRateCopyWithImpl<$Res, $Val extends ForexRate>
    implements $ForexRateCopyWith<$Res> {
  _$ForexRateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ForexRate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? symbol = null,
    Object? currentPrice = null,
    Object? change = null,
    Object? percentChange = null,
  }) {
    return _then(_value.copyWith(
      symbol: null == symbol
          ? _value.symbol
          : symbol // ignore: cast_nullable_to_non_nullable
              as String,
      currentPrice: null == currentPrice
          ? _value.currentPrice
          : currentPrice // ignore: cast_nullable_to_non_nullable
              as double,
      change: null == change
          ? _value.change
          : change // ignore: cast_nullable_to_non_nullable
              as double,
      percentChange: null == percentChange
          ? _value.percentChange
          : percentChange // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ForexRateImplCopyWith<$Res>
    implements $ForexRateCopyWith<$Res> {
  factory _$$ForexRateImplCopyWith(
          _$ForexRateImpl value, $Res Function(_$ForexRateImpl) then) =
      __$$ForexRateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'displaySymbol') String symbol,
      @JsonKey(name: 'price') double currentPrice,
      @JsonKey(name: 'change') double change,
      @JsonKey(name: 'percent_change') double percentChange});
}

/// @nodoc
class __$$ForexRateImplCopyWithImpl<$Res>
    extends _$ForexRateCopyWithImpl<$Res, _$ForexRateImpl>
    implements _$$ForexRateImplCopyWith<$Res> {
  __$$ForexRateImplCopyWithImpl(
      _$ForexRateImpl _value, $Res Function(_$ForexRateImpl) _then)
      : super(_value, _then);

  /// Create a copy of ForexRate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? symbol = null,
    Object? currentPrice = null,
    Object? change = null,
    Object? percentChange = null,
  }) {
    return _then(_$ForexRateImpl(
      symbol: null == symbol
          ? _value.symbol
          : symbol // ignore: cast_nullable_to_non_nullable
              as String,
      currentPrice: null == currentPrice
          ? _value.currentPrice
          : currentPrice // ignore: cast_nullable_to_non_nullable
              as double,
      change: null == change
          ? _value.change
          : change // ignore: cast_nullable_to_non_nullable
              as double,
      percentChange: null == percentChange
          ? _value.percentChange
          : percentChange // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ForexRateImpl extends _ForexRate {
  const _$ForexRateImpl(
      {@JsonKey(name: 'displaySymbol') required this.symbol,
      @JsonKey(name: 'price') this.currentPrice = 0,
      @JsonKey(name: 'change') this.change = 0,
      @JsonKey(name: 'percent_change') this.percentChange = 0})
      : super._();

  factory _$ForexRateImpl.fromJson(Map<String, dynamic> json) =>
      _$$ForexRateImplFromJson(json);

  @override
  @JsonKey(name: 'displaySymbol')
  final String symbol;
  @override
  @JsonKey(name: 'price')
  final double currentPrice;
  @override
  @JsonKey(name: 'change')
  final double change;
  @override
  @JsonKey(name: 'percent_change')
  final double percentChange;

  @override
  String toString() {
    return 'ForexRate(symbol: $symbol, currentPrice: $currentPrice, change: $change, percentChange: $percentChange)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ForexRateImpl &&
            (identical(other.symbol, symbol) || other.symbol == symbol) &&
            (identical(other.currentPrice, currentPrice) ||
                other.currentPrice == currentPrice) &&
            (identical(other.change, change) || other.change == change) &&
            (identical(other.percentChange, percentChange) ||
                other.percentChange == percentChange));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, symbol, currentPrice, change, percentChange);

  /// Create a copy of ForexRate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ForexRateImplCopyWith<_$ForexRateImpl> get copyWith =>
      __$$ForexRateImplCopyWithImpl<_$ForexRateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ForexRateImplToJson(
      this,
    );
  }
}

abstract class _ForexRate extends ForexRate {
  const factory _ForexRate(
          {@JsonKey(name: 'displaySymbol') required final String symbol,
          @JsonKey(name: 'price') final double currentPrice,
          @JsonKey(name: 'change') final double change,
          @JsonKey(name: 'percent_change') final double percentChange}) =
      _$ForexRateImpl;
  const _ForexRate._() : super._();

  factory _ForexRate.fromJson(Map<String, dynamic> json) =
      _$ForexRateImpl.fromJson;

  @override
  @JsonKey(name: 'displaySymbol')
  String get symbol;
  @override
  @JsonKey(name: 'price')
  double get currentPrice;
  @override
  @JsonKey(name: 'change')
  double get change;
  @override
  @JsonKey(name: 'percent_change')
  double get percentChange;

  /// Create a copy of ForexRate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ForexRateImplCopyWith<_$ForexRateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
