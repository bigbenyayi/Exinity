// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'history_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$HistoryState {
  ForexRate get forexRate => throw _privateConstructorUsedError;
  TimeFrame get timeFrame => throw _privateConstructorUsedError;
  List<ForexData> get forexData => throw _privateConstructorUsedError;
  List<Candle> get candles => throw _privateConstructorUsedError;
  int get currentPage => throw _privateConstructorUsedError;
  String get errorMessage => throw _privateConstructorUsedError;

  /// Create a copy of HistoryState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HistoryStateCopyWith<HistoryState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HistoryStateCopyWith<$Res> {
  factory $HistoryStateCopyWith(
          HistoryState value, $Res Function(HistoryState) then) =
      _$HistoryStateCopyWithImpl<$Res, HistoryState>;
  @useResult
  $Res call(
      {ForexRate forexRate,
      TimeFrame timeFrame,
      List<ForexData> forexData,
      List<Candle> candles,
      int currentPage,
      String errorMessage});

  $ForexRateCopyWith<$Res> get forexRate;
}

/// @nodoc
class _$HistoryStateCopyWithImpl<$Res, $Val extends HistoryState>
    implements $HistoryStateCopyWith<$Res> {
  _$HistoryStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HistoryState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? forexRate = null,
    Object? timeFrame = null,
    Object? forexData = null,
    Object? candles = null,
    Object? currentPage = null,
    Object? errorMessage = null,
  }) {
    return _then(_value.copyWith(
      forexRate: null == forexRate
          ? _value.forexRate
          : forexRate // ignore: cast_nullable_to_non_nullable
              as ForexRate,
      timeFrame: null == timeFrame
          ? _value.timeFrame
          : timeFrame // ignore: cast_nullable_to_non_nullable
              as TimeFrame,
      forexData: null == forexData
          ? _value.forexData
          : forexData // ignore: cast_nullable_to_non_nullable
              as List<ForexData>,
      candles: null == candles
          ? _value.candles
          : candles // ignore: cast_nullable_to_non_nullable
              as List<Candle>,
      currentPage: null == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      errorMessage: null == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }

  /// Create a copy of HistoryState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ForexRateCopyWith<$Res> get forexRate {
    return $ForexRateCopyWith<$Res>(_value.forexRate, (value) {
      return _then(_value.copyWith(forexRate: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$HistoryStateImplCopyWith<$Res>
    implements $HistoryStateCopyWith<$Res> {
  factory _$$HistoryStateImplCopyWith(
          _$HistoryStateImpl value, $Res Function(_$HistoryStateImpl) then) =
      __$$HistoryStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {ForexRate forexRate,
      TimeFrame timeFrame,
      List<ForexData> forexData,
      List<Candle> candles,
      int currentPage,
      String errorMessage});

  @override
  $ForexRateCopyWith<$Res> get forexRate;
}

/// @nodoc
class __$$HistoryStateImplCopyWithImpl<$Res>
    extends _$HistoryStateCopyWithImpl<$Res, _$HistoryStateImpl>
    implements _$$HistoryStateImplCopyWith<$Res> {
  __$$HistoryStateImplCopyWithImpl(
      _$HistoryStateImpl _value, $Res Function(_$HistoryStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of HistoryState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? forexRate = null,
    Object? timeFrame = null,
    Object? forexData = null,
    Object? candles = null,
    Object? currentPage = null,
    Object? errorMessage = null,
  }) {
    return _then(_$HistoryStateImpl(
      forexRate: null == forexRate
          ? _value.forexRate
          : forexRate // ignore: cast_nullable_to_non_nullable
              as ForexRate,
      timeFrame: null == timeFrame
          ? _value.timeFrame
          : timeFrame // ignore: cast_nullable_to_non_nullable
              as TimeFrame,
      forexData: null == forexData
          ? _value._forexData
          : forexData // ignore: cast_nullable_to_non_nullable
              as List<ForexData>,
      candles: null == candles
          ? _value._candles
          : candles // ignore: cast_nullable_to_non_nullable
              as List<Candle>,
      currentPage: null == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      errorMessage: null == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$HistoryStateImpl extends _HistoryState {
  const _$HistoryStateImpl(
      {required this.forexRate,
      this.timeFrame = TimeFrame.oneMinute,
      final List<ForexData> forexData = const <ForexData>[],
      final List<Candle> candles = const <Candle>[],
      this.currentPage = 0,
      this.errorMessage = ''})
      : _forexData = forexData,
        _candles = candles,
        super._();

  @override
  final ForexRate forexRate;
  @override
  @JsonKey()
  final TimeFrame timeFrame;
  final List<ForexData> _forexData;
  @override
  @JsonKey()
  List<ForexData> get forexData {
    if (_forexData is EqualUnmodifiableListView) return _forexData;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_forexData);
  }

  final List<Candle> _candles;
  @override
  @JsonKey()
  List<Candle> get candles {
    if (_candles is EqualUnmodifiableListView) return _candles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_candles);
  }

  @override
  @JsonKey()
  final int currentPage;
  @override
  @JsonKey()
  final String errorMessage;

  @override
  String toString() {
    return 'HistoryState(forexRate: $forexRate, timeFrame: $timeFrame, forexData: $forexData, candles: $candles, currentPage: $currentPage, errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HistoryStateImpl &&
            (identical(other.forexRate, forexRate) ||
                other.forexRate == forexRate) &&
            (identical(other.timeFrame, timeFrame) ||
                other.timeFrame == timeFrame) &&
            const DeepCollectionEquality()
                .equals(other._forexData, _forexData) &&
            const DeepCollectionEquality().equals(other._candles, _candles) &&
            (identical(other.currentPage, currentPage) ||
                other.currentPage == currentPage) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      forexRate,
      timeFrame,
      const DeepCollectionEquality().hash(_forexData),
      const DeepCollectionEquality().hash(_candles),
      currentPage,
      errorMessage);

  /// Create a copy of HistoryState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HistoryStateImplCopyWith<_$HistoryStateImpl> get copyWith =>
      __$$HistoryStateImplCopyWithImpl<_$HistoryStateImpl>(this, _$identity);
}

abstract class _HistoryState extends HistoryState {
  const factory _HistoryState(
      {required final ForexRate forexRate,
      final TimeFrame timeFrame,
      final List<ForexData> forexData,
      final List<Candle> candles,
      final int currentPage,
      final String errorMessage}) = _$HistoryStateImpl;
  const _HistoryState._() : super._();

  @override
  ForexRate get forexRate;
  @override
  TimeFrame get timeFrame;
  @override
  List<ForexData> get forexData;
  @override
  List<Candle> get candles;
  @override
  int get currentPage;
  @override
  String get errorMessage;

  /// Create a copy of HistoryState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HistoryStateImplCopyWith<_$HistoryStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
