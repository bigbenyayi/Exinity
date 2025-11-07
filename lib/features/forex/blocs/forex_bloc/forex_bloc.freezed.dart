// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'forex_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ForexState _$ForexStateFromJson(Map<String, dynamic> json) {
  return _ForexState.fromJson(json);
}

/// @nodoc
mixin _$ForexState {
  int get currentPage => throw _privateConstructorUsedError;
  List<ForexRate> get forexRates => throw _privateConstructorUsedError;
  String get errorMessage => throw _privateConstructorUsedError;

  /// Serializes this ForexState to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ForexState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ForexStateCopyWith<ForexState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ForexStateCopyWith<$Res> {
  factory $ForexStateCopyWith(
          ForexState value, $Res Function(ForexState) then) =
      _$ForexStateCopyWithImpl<$Res, ForexState>;
  @useResult
  $Res call({int currentPage, List<ForexRate> forexRates, String errorMessage});
}

/// @nodoc
class _$ForexStateCopyWithImpl<$Res, $Val extends ForexState>
    implements $ForexStateCopyWith<$Res> {
  _$ForexStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ForexState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentPage = null,
    Object? forexRates = null,
    Object? errorMessage = null,
  }) {
    return _then(_value.copyWith(
      currentPage: null == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      forexRates: null == forexRates
          ? _value.forexRates
          : forexRates // ignore: cast_nullable_to_non_nullable
              as List<ForexRate>,
      errorMessage: null == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ForexStateImplCopyWith<$Res>
    implements $ForexStateCopyWith<$Res> {
  factory _$$ForexStateImplCopyWith(
          _$ForexStateImpl value, $Res Function(_$ForexStateImpl) then) =
      __$$ForexStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int currentPage, List<ForexRate> forexRates, String errorMessage});
}

/// @nodoc
class __$$ForexStateImplCopyWithImpl<$Res>
    extends _$ForexStateCopyWithImpl<$Res, _$ForexStateImpl>
    implements _$$ForexStateImplCopyWith<$Res> {
  __$$ForexStateImplCopyWithImpl(
      _$ForexStateImpl _value, $Res Function(_$ForexStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of ForexState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentPage = null,
    Object? forexRates = null,
    Object? errorMessage = null,
  }) {
    return _then(_$ForexStateImpl(
      currentPage: null == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      forexRates: null == forexRates
          ? _value._forexRates
          : forexRates // ignore: cast_nullable_to_non_nullable
              as List<ForexRate>,
      errorMessage: null == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ForexStateImpl extends _ForexState {
  const _$ForexStateImpl(
      {this.currentPage = 1,
      final List<ForexRate> forexRates = const <ForexRate>[],
      this.errorMessage = ''})
      : _forexRates = forexRates,
        super._();

  factory _$ForexStateImpl.fromJson(Map<String, dynamic> json) =>
      _$$ForexStateImplFromJson(json);

  @override
  @JsonKey()
  final int currentPage;
  final List<ForexRate> _forexRates;
  @override
  @JsonKey()
  List<ForexRate> get forexRates {
    if (_forexRates is EqualUnmodifiableListView) return _forexRates;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_forexRates);
  }

  @override
  @JsonKey()
  final String errorMessage;

  @override
  String toString() {
    return 'ForexState(currentPage: $currentPage, forexRates: $forexRates, errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ForexStateImpl &&
            (identical(other.currentPage, currentPage) ||
                other.currentPage == currentPage) &&
            const DeepCollectionEquality()
                .equals(other._forexRates, _forexRates) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, currentPage,
      const DeepCollectionEquality().hash(_forexRates), errorMessage);

  /// Create a copy of ForexState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ForexStateImplCopyWith<_$ForexStateImpl> get copyWith =>
      __$$ForexStateImplCopyWithImpl<_$ForexStateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ForexStateImplToJson(
      this,
    );
  }
}

abstract class _ForexState extends ForexState {
  const factory _ForexState(
      {final int currentPage,
      final List<ForexRate> forexRates,
      final String errorMessage}) = _$ForexStateImpl;
  const _ForexState._() : super._();

  factory _ForexState.fromJson(Map<String, dynamic> json) =
      _$ForexStateImpl.fromJson;

  @override
  int get currentPage;
  @override
  List<ForexRate> get forexRates;
  @override
  String get errorMessage;

  /// Create a copy of ForexState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ForexStateImplCopyWith<_$ForexStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
