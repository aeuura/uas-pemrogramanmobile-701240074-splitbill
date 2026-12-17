import 'dart:convert';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/bill.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._();
  DatabaseService._();

  Database? _db;

  Future<Database> get _database async => _db ??= await _open();

  Future<Database> _open() async {
    final path = join(await getDatabasesPath(), 'splitbill.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) => db.execute('''
        CREATE TABLE bills (
          id TEXT PRIMARY KEY,
          title TEXT NOT NULL,
          date TEXT NOT NULL,
          paid INTEGER NOT NULL,
          detail TEXT NOT NULL
        )
      '''),
    );
  }

  // Anggota, pesanan, pajak, dan charge disimpan sebagai JSON di kolom detail
  Future<List<Bill>> getBills() async {
    final db = await _database;
    final rows = await db.query('bills', orderBy: 'date DESC');
    return rows.map((row) {
      final bill = Bill.fromMap(jsonDecode(row['detail'] as String));
      bill.paid = row['paid'] == 1;
      return bill;
    }).toList();
  }

  Future<void> save(Bill bill) async {
    final db = await _database;
    await db.insert(
      'bills',
      {
        'id': bill.id,
        'title': bill.title,
        'date': bill.date.toIso8601String(),
        'paid': bill.paid ? 1 : 0,
        'detail': jsonEncode(bill.toMap()),
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> setPaid(String id, bool paid) async {
    final db = await _database;
    await db.update('bills', {'paid': paid ? 1 : 0}, where: 'id = ?', whereArgs: [id]);
  }

  Future<void> delete(String id) async {
    final db = await _database;
    await db.delete('bills', where: 'id = ?', whereArgs: [id]);
  }
}
