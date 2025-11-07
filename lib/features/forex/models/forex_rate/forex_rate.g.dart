// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forex_rate.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ForexRateImpl _$$ForexRateImplFromJson(Map<String, dynamic> json) =>
    _$ForexRateImpl(
      symbol: json['displaySymbol'] as String,
      currentPrice: (json['price'] as num?)?.toDouble() ?? 0,
      change: (json['change'] as num?)?.toDouble() ?? 0,
      percentChange: (json['percent_change'] as num?)?.toDouble() ?? 0,
    );

Map<String, dynamic> _$$ForexRateImplToJson(_$ForexRateImpl instance) =>
    <String, dynamic>{
      'displaySymbol': instance.symbol,
      'price': instance.currentPrice,
      'change': instance.change,
      'percent_change': instance.percentChange,
    };
