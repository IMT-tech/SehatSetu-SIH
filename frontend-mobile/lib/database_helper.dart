import 'package:sqflite_sqlcipher/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('sehatsetu_secure.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    // SQLCipher Encryption Key
    final secureKey = "SIH2026_SEHATSETU_AES256_PASSPHRASE";

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
      // This parameter will now work perfectly
      password: secureKey,
    );
  }

  Future _createDB(Database db, int version) async {
    // Patient Profile Table
    await db.execute('''
      CREATE TABLE patients (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        age INTEGER NOT NULL,
        abha_id TEXT,
        symptoms TEXT,
        triage_status TEXT,
        sync_status TEXT DEFAULT 'PENDING'
      )
    ''');

    // Local Medicine Inventory Table
    await db.execute('''
      CREATE TABLE inventory (
        medicine_id TEXT PRIMARY KEY,
        medicine_name TEXT NOT NULL,
        stock_count INTEGER NOT NULL,
        alternative_id TEXT
      )
    ''');
  }
}