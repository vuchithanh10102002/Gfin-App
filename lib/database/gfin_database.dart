import 'package:flutter/material.dart';
import 'package:gfin/database/table/token_table.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class GfinDatabase {
  static const dbName = 'gfin.db';
  static const dbVersion = 1;
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }
    _database = await init();

    debugPrint('Database path: ${await getDatabasesPath()}');
    return _database!;
  }

  GfinDatabase._internal();
  static final GfinDatabase instance = GfinDatabase._internal();

  static const initScripts = [
    TokensTable.createTableQuery,
  ];
  static const migrationScripts = [
    TokensTable.dropTableQuery,
  ];

  Future<Database> init() async {
    final path = join(
      await getDatabasesPath(),
      dbName,
    );

    Database database = await openDatabase(
      path,
      onCreate: (db, version) {
        initScripts.forEach((scrip) async => await db.execute(scrip));
      },
      onUpgrade: (db, oldVersion, newVersion) {
        migrationScripts.forEach((scrip) async => await db.execute(scrip));
      },
      version: dbVersion,
      singleInstance: true,
    );

    return database;
  }
}
