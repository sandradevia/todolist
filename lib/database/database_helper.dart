import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/task.dart';
import '../models/user.dart';

class DatabaseHelper {
  // ================= SINGLETON =================
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  // ================= GET DATABASE =================
  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await _initDB('todo.db');

    return _database!;
  }

  // ================= INIT DATABASE =================
  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();

    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  // ================= CREATE TABLE =================
  Future _createDB(Database db, int version) async {
    // ================= TABLE USERS =================
    await db.execute('''
      CREATE TABLE users(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        username TEXT,
        password TEXT
      )
    ''');

    // ================= USER DEFAULT =================
    await db.insert('users', {'username': 'user', 'password': 'user'});

    // ================= TABLE TASKS =================
    await db.execute('''
      CREATE TABLE tasks(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT,
        description TEXT,
        date TEXT,
        isImportant INTEGER,
        isDone INTEGER
      )
    ''');
  }

  // =================================================
  // LOGIN
  // =================================================
  Future<User?> login(String username, String password) async {
    final db = await instance.database;

    final result = await db.query(
      'users',

      where: 'username = ? AND password = ?',

      whereArgs: [username, password],
    );

    if (result.isNotEmpty) {
      return User.fromMap(result.first);
    }

    return null;
  }

  // =================================================
  // UPDATE PASSWORD
  // =================================================
  Future<int> updatePassword(String username, String newPassword) async {
    final db = await instance.database;

    return await db.update(
      'users',

      {'password': newPassword},

      where: 'username = ?',

      whereArgs: [username],
    );
  }

  // =================================================
  // INSERT TASK
  // =================================================
  Future<int> insertTask(Task task) async {
    final db = await instance.database;

    return await db.insert('tasks', task.toMap());
  }

  // =================================================
  // GET ALL TASKS
  // =================================================
  Future<List<Task>> getTasks() async {
    final db = await instance.database;

    final result = await db.query('tasks');

    return result.map((e) => Task.fromMap(e)).toList();
  }

  // =================================================
  // UPDATE TASK
  // =================================================
  Future<int> updateTask(Task task) async {
    final db = await instance.database;

    return await db.update(
      'tasks',

      task.toMap(),

      where: 'id = ?',

      whereArgs: [task.id],
    );
  }

  // =================================================
  // DELETE TASK
  // =================================================
  Future<int> deleteTask(int id) async {
    final db = await instance.database;

    return await db.delete('tasks', where: 'id = ?', whereArgs: [id]);
  }
}
