import 'package:freezed_annotation/freezed_annotation.dart';

part 'candle.freezed.dart';

@freezed
class Candle with _$Candle {
  const factory Candle({
    required DateTime openTime,
    required double open,
    required double high,
    required double low,
    required double close,
    required int volume,
  }) = _Candle;

  const Candle._();

  bool get hasIncreased => close >= open;
}