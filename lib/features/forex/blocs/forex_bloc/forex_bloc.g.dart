// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forex_bloc.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ForexStateImpl _$$ForexStateImplFromJson(Map<String, dynamic> json) =>
    _$ForexStateImpl(
      currentPage: (json['currentPage'] as num?)?.toInt() ?? 1,
      forexRates: (json['forexRates'] as List<dynamic>?)
              ?.map((e) => ForexRate.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ForexRate>[],
      errorMessage: json['errorMessage'] as String? ?? '',
    );

Map<String, dynamic> _$$ForexStateImplToJson(_$ForexStateImpl instance) =>
    <String, dynamic>{
      'currentPage': instance.currentPage,
      'forexRates': instance.forexRates,
      'errorMessage': instance.errorMessage,
    };
