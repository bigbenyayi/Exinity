import 'dart:ui';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_theme_data.freezed.dart';

@freezed
class AppThemeData with _$AppThemeData {
  const factory AppThemeData({
    @Default(AppThemeColorData()) AppThemeColorData color,
  }) = _AppThemeData;
}

@freezed
class AppThemeColorData with _$AppThemeColorData {
  const factory AppThemeColorData({
    @Default(Color(0xffCF9FFF)) Color primary,
    @Default(Color(0xff212121)) Color background,
    @Default(Color(0xffb4b4b4)) Color neutral,
  }) = _AppThemeColorData;
}