import 'package:flutter/widgets.dart';
import 'package:fxtm/themes/models/app_theme_data/app_theme_data.dart';

class AppTheme extends InheritedWidget {
  final AppThemeData _data;

  const AppTheme({super.key, required super.child, required AppThemeData data}) : _data = data;

  @override
  bool updateShouldNotify(covariant AppTheme oldWidget) => oldWidget._data != _data;

  static AppThemeData of(BuildContext context) => context.dependOnInheritedWidgetOfExactType<AppTheme>()!._data;
}