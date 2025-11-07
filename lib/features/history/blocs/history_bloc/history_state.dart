part of 'history_bloc.dart';

@freezed
class HistoryState with _$HistoryState {
  static const int _MAX_CANDLES_PER_PAGE = 30;

  const factory HistoryState({
    required ForexRate forexRate,
    @Default(TimeFrame.oneMinute) TimeFrame timeFrame,
    @Default(<ForexData>[]) List<ForexData> forexData,
    @Default(<Candle>[]) List<Candle> candles,
    @Default(0) int currentPage,
    @Default('') String errorMessage,
  }) = _HistoryState;

  const HistoryState._();

  int get totalPages => (candles.length / _MAX_CANDLES_PER_PAGE).ceil();

  int get startIndex => (candles.length - (_MAX_CANDLES_PER_PAGE * (currentPage + 1))).clamp(0, candles.length);

  int get endIndex => (candles.length - (_MAX_CANDLES_PER_PAGE * currentPage)).clamp(0, candles.length);

  List<Candle> get currentCandles => candles.sublist(startIndex, endIndex);

  double get highestHigh => currentCandles.map((Candle c) => c.high).reduce((double a, double b) => a > b ? a : b);

  double get lowestLow => currentCandles.map((Candle c) => c.low).reduce((double a, double b) => a < b ? a : b);
}