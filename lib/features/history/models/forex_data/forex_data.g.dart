// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forex_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ForexDataImpl _$$ForexDataImplFromJson(Map<String, dynamic> json) =>
    _$ForexDataImpl(
      price: (json['p'] as num).toDouble(),
      symbol: json['s'] as String,
      timestamp: (json['t'] as num).toInt(),
      volume: (json['v'] as num).toDouble(),
    );

Map<String, dynamic> _$$ForexDataImplToJson(_$ForexDataImpl instance) =>
    <String, dynamic>{
      'p': instance.price,
      's': instance.symbol,
      't': instance.timestamp,
      'v': instance.volume,
    };
