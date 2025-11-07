import 'dart:async';
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:fxtm/common/extensions/database_exception_extension.dart';
import 'package:fxtm/features/history/models/forex_data/forex_data.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';


class ForexDatabaseHelper {
  static final ForexDatabaseHelper _instance = ForexDatabaseHelper._internal();

  factory ForexDatabaseHelper() => _instance;

  static Database? _database;

  ForexDatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    if (kIsWeb) {
      databaseFactory = databaseFactoryFfiWeb;
    }
    final String path = join(await getDatabasesPath(), 'forex_data.db');
    final Database database = await databaseFactory.openDatabase(path);
    await _createTablesIfNeeded(database);
    return database;
  }

  Future<void> _createTablesIfNeeded(Database db) async {
    final List<Map<String, Object?>> tableResult = await db.rawQuery(
        "SELECT name FROM sqlite_master WHERE type='table' AND name='forex_data';"
    );
    if (tableResult.isEmpty) {
      try {
        await db.execute('''
        CREATE TABLE forex_data (
          id INTEGER PRIMARY KEY,
          s TEXT,
          t INTEGER,
          p REAL,
          v INTEGER
        )
      ''');
      } on DatabaseException catch (e) {
        log('An error occurred while creating the forex_data table: ${e.userFriendlyErrorMessage}', error: e);
      }
    }
    final List<Map<String, Object?>> indexResult = await db.rawQuery(
        "SELECT name FROM sqlite_master WHERE type='index' AND name='idx_forex_data_symbol_timestamp';"
    );
    if (indexResult.isEmpty) {
      try {
        await db.execute('''
        CREATE INDEX idx_forex_data_symbol_timestamp ON forex_data (s);
      ''');
      } on DatabaseException catch (e) {
        log('An error occurred while creating the index: ${e.userFriendlyErrorMessage}', error: e);
      }
    }
  }

  Future<void> insertMultiple(List<ForexData> forexDataList) async {
    final Database db = await database;
    final Batch batch = db.batch();
    for (final ForexData forexData in forexDataList) {
      batch.insert('forex_data', forexData.toJson());
    }
    await batch.commit(noResult: true);
  }

  Future<List<ForexData>> getForexDataBySymbol(String symbol) async {
    final Database db = await database;
    final List<Map<String, dynamic>> entries = await db.query(
      'forex_data',
      where: 's = ?',
      whereArgs: <String>[symbol],
    );
    return entries.map((Map<String, dynamic> e) => ForexData.fromJson(e)).toList();
  }
}