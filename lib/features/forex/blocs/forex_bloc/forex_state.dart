part of 'forex_bloc.dart';

@freezed
class ForexState with _$ForexState {
  static const int _FOREX_RATES_LIMIT_PER_PAGE = 50;

  const factory ForexState({
    @Default(1) int currentPage,
    @Default(<ForexRate>[]) List<ForexRate> forexRates,
    @Default('') String errorMessage,
  }) = _ForexState;

  const ForexState._();

  factory ForexState.fromJson(Map<String, dynamic> json) => _$ForexStateFromJson(json);

  List<ForexRate> get currentForexRate {
    final int start = (currentPage - 1) * _FOREX_RATES_LIMIT_PER_PAGE;
    final int end = start + _FOREX_RATES_LIMIT_PER_PAGE;
    return forexRates.sublist(start, end.clamp(0, forexRates.length));
  }

  int get totalPages => (forexRates.length / _FOREX_RATES_LIMIT_PER_PAGE).ceil();
}