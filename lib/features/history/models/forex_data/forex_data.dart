import 'package:freezed_annotation/freezed_annotation.dart';

part 'forex_data.freezed.dart';
part 'forex_data.g.dart';

@freezed
class ForexData with _$ForexData {
  const factory ForexData({
    @JsonKey(name: 'p') required double price,
    @JsonKey(name: 's') required String symbol,
    @JsonKey(name: 't') required int timestamp,
    @JsonKey(name: 'v') required double volume,
  }) = _ForexData;

  factory ForexData.fromJson(Map<String, dynamic> json) => _$ForexDataFromJson(json);
}