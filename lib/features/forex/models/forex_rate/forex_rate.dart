import 'package:freezed_annotation/freezed_annotation.dart';

part 'forex_rate.freezed.dart';
part 'forex_rate.g.dart';

@freezed
class ForexRate with _$ForexRate {
  const factory ForexRate({
    @JsonKey(name: 'displaySymbol') required String symbol,
    @Default(0) @JsonKey(name: 'price') double currentPrice,
    @Default(0) @JsonKey(name: 'change') double change,
    @Default(0) @JsonKey(name: 'percent_change') double percentChange,
}) = _ForexRate;

  const ForexRate._();

  String get webSocketSymbol {
    final List<String> split = symbol.split('/');
    return 'OANDA:${split.first}_${split.last}';
  }

  Map<String, String> get websocketSubscriptionPayload {
    return <String, String>{
      'type': 'subscribe',
      'symbol': webSocketSymbol,
    };
  }

  bool get hasIncreased => change >= 0;

  bool get isChangeRelevant => change < -0.00009 || change > .00009;

  factory ForexRate.fromJson(Map<String, dynamic> json) => _$ForexRateFromJson(json);
}
