import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  static final AppDatabase instance = AppDatabase._init();
  static Database? _database;

  AppDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('cart_app.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 2,
      onCreate: _createDB,
      onUpgrade: (db, oldVersion, newVersion) async {
        await db.execute('DROP TABLE IF EXISTS cart');
        await _createDB(db, newVersion);
      },
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE cart(
        id INTEGER PRIMARY KEY,
        name TEXT NOT NULL,
        image TEXT NOT NULL,
        originalPrice REAL NOT NULL,
        salePrice REAL NOT NULL,
        quantity INTEGER NOT NULL
      )
    ''');

    await db.insert('cart', {
      'id': 1,
      'name': 'iPhone 15',
      'image': 'https://fdn2.gsmarena.com/vv/pics/apple/apple-iphone-15-1.jpg',
      'originalPrice': 1199,
      'salePrice': 999,
      'quantity': 1,
    });

    await db.insert('cart', {
      'id': 2,
      'name': 'Samsung S24',
      'image': 'https://fdn2.gsmarena.com/vv/pics/samsung/samsung-galaxy-s24-sm-s921-0.jpg',
      'originalPrice': 1099,
      'salePrice': 899,
      'quantity': 2,
    });
  }
}