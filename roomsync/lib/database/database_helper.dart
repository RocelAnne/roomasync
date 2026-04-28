import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }

  //////////////////////////////////////////////////
  // INITIALIZE DATABASE
  //////////////////////////////////////////////////

  Future<Database> initDB() async {
    String path = join(await getDatabasesPath(), 'scheduler.db');

    return await openDatabase(
      path,
      version: 1,

      onCreate: (db, version) async {
        ////////////////////////////////////////////////
        // ROOMS TABLE
        ////////////////////////////////////////////////
        await db.execute('''
          CREATE TABLE rooms(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            equipment TEXT
          )
        ''');

        ////////////////////////////////////////////////
        // TEACHERS TABLE
        ////////////////////////////////////////////////
        await db.execute('''
          CREATE TABLE teachers(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            expertise TEXT
          )
        ''');

        ////////////////////////////////////////////////
        // SUBJECTS TABLE
        ////////////////////////////////////////////////
        await db.execute('''
          CREATE TABLE subjects(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            type TEXT
          )
        ''');

        ////////////////////////////////////////////////
        // SCHEDULE TABLE
        ////////////////////////////////////////////////
        await db.execute('''
          CREATE TABLE schedule(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            teacher TEXT,
            room TEXT,
            subject TEXT,
            time TEXT
          )
        ''');
      },
    );
  }

  //////////////////////////////////////////////////
  // SAMPLE DATA
  //////////////////////////////////////////////////

  Future<void> insertSampleData() async {
    final dbClient = await db;

    await dbClient.insert('teachers', {
      'name': 'Mr. Smith',
      'expertise': 'Math',
    });

    await dbClient.insert('teachers', {
      'name': 'Prof Santos',
      'expertise': 'Lab',
    });

    await dbClient.insert('rooms', {'name': 'Lab 1', 'equipment': 'lab'});

    await dbClient.insert('rooms', {
      'name': 'Room 101',
      'equipment': 'projector',
    });

    await dbClient.insert('subjects', {'name': 'Math', 'type': 'lecture'});

    await dbClient.insert('subjects', {'name': 'Database', 'type': 'lab'});
  }

  //////////////////////////////////////////////////
  // GET ALL ROOMS
  //////////////////////////////////////////////////

  Future<List<Map<String, dynamic>>> getRooms() async {
    final dbClient = await db;

    return await dbClient.query('rooms');
  }

  //////////////////////////////////////////////////
  // GET ALL TEACHERS
  //////////////////////////////////////////////////

  Future<List<Map<String, dynamic>>> getTeachers() async {
    final dbClient = await db;

    return await dbClient.query('teachers');
  }

  //////////////////////////////////////////////////
  // GET ALL SUBJECTS
  //////////////////////////////////////////////////

  Future<List<Map<String, dynamic>>> getSubjects() async {
    final dbClient = await db;

    return await dbClient.query('subjects');
  }

  //////////////////////////////////////////////////
  // GET ALL SCHEDULES
  //////////////////////////////////////////////////

  Future<List<Map<String, dynamic>>> getSchedules() async {
    final dbClient = await db;

    return await dbClient.query('schedule');
  }

  //////////////////////////////////////////////////
  // INSERT ROOM
  //////////////////////////////////////////////////

  Future addRoom(String name, String equipment) async {
    final dbClient = await db;

    await dbClient.insert('rooms', {'name': name, 'equipment': equipment});
  }

  //////////////////////////////////////////////////
  // INSERT TEACHER
  //////////////////////////////////////////////////

  Future addTeacher(String name, String expertise) async {
    final dbClient = await db;

    await dbClient.insert('teachers', {'name': name, 'expertise': expertise});
  }

  //////////////////////////////////////////////////
  // INSERT SUBJECT
  //////////////////////////////////////////////////

  Future addSubject(String name, String type) async {
    final dbClient = await db;

    await dbClient.insert('subjects', {'name': name, 'type': type});
  }

  //////////////////////////////////////////////////
  // ROOM AVAILABILITY CHECK
  //////////////////////////////////////////////////

  Future<bool> isRoomAvailable(String room, String time) async {
    final dbClient = await db;

    var result = await dbClient.query(
      'schedule',
      where: 'room=? AND time=?',
      whereArgs: [room, time],
    );

    return result.isEmpty;
  }

  //////////////////////////////////////////////////
  // TEACHER AVAILABILITY CHECK
  //////////////////////////////////////////////////

  Future<bool> isTeacherAvailable(String teacher, String time) async {
    final dbClient = await db;

    var result = await dbClient.query(
      'schedule',
      where: 'teacher=? AND time=?',
      whereArgs: [teacher, time],
    );

    return result.isEmpty;
  }

  //////////////////////////////////////////////////
  // ADD GENERATED SCHEDULE
  //////////////////////////////////////////////////

  Future addSchedule(
    String teacher,
    String room,
    String subject,
    String time,
  ) async {
    final dbClient = await db;

    await dbClient.insert('schedule', {
      'teacher': teacher,
      'room': room,
      'subject': subject,
      'time': time,
    });
  }

  //////////////////////////////////////////////////
  // AUTO MATCH SCHEDULER
  //////////////////////////////////////////////////

  Future autoGenerateSchedule() async {
    bool roomFree = await isRoomAvailable('Lab 1', '8:00-10:00');

    bool teacherFree = await isTeacherAvailable('Mr. Smith', '8:00-10:00');

    if (roomFree && teacherFree) {
      await addSchedule('Mr. Smith', 'Lab 1', 'Math', '8:00-10:00');
    }
  }

  //////////////////////////////////////////////////
  // CONFLICT DETECTION
  //////////////////////////////////////////////////

  Future<List<Map<String, dynamic>>> detectConflicts() async {
    final dbClient = await db;

    return await dbClient.rawQuery('''
SELECT *
FROM schedule
GROUP BY room,time
HAVING COUNT(*) > 1
''');
  }

  //////////////////////////////////////////////////
  // TEACHER LOAD REPORT
  //////////////////////////////////////////////////

  Future<List<Map<String, dynamic>>> getTeacherLoadReport() async {
    final dbClient = await db;

    return await dbClient.rawQuery('''
SELECT
teacher,
COUNT(subject) as total_subjects
FROM schedule
GROUP BY teacher
''');
  }

  //////////////////////////////////////////////////
  // ROOM UTILIZATION REPORT
  //////////////////////////////////////////////////

  Future<List<Map<String, dynamic>>> getRoomUtilization() async {
    final dbClient = await db;

    return await dbClient.rawQuery('''
SELECT
room,
COUNT(*) as usage_count
FROM schedule
GROUP BY room
''');
  }

  //////////////////////////////////////////////////
  // UPDATE ROOM
  //////////////////////////////////////////////////

  Future updateRoom(int id, String name, String equipment) async {
    final dbClient = await db;

    await dbClient.update(
      'rooms',
      {'name': name, 'equipment': equipment},
      where: 'id=?',
      whereArgs: [id],
    );
  }

  //////////////////////////////////////////////////
  // DELETE ROOM
  //////////////////////////////////////////////////

  Future deleteRoom(int id) async {
    final dbClient = await db;

    await dbClient.delete('rooms', where: 'id=?', whereArgs: [id]);
  }

  //////////////////////////////////////////////////
  // DELETE SCHEDULE
  //////////////////////////////////////////////////

  Future deleteSchedule(int id) async {
    final dbClient = await db;

    await dbClient.delete('schedule', where: 'id=?', whereArgs: [id]);
  }

  //////////////////////////////////////////////////
  // CLEAR ALL GENERATED SCHEDULES
  //////////////////////////////////////////////////

  Future clearSchedules() async {
    final dbClient = await db;

    await dbClient.delete('schedule');
  }

  //////////////////////////////////////////////////
  // RESET DATABASE
  //////////////////////////////////////////////////

  Future clearAllData() async {
    final dbClient = await db;

    await dbClient.delete('rooms');
    await dbClient.delete('teachers');
    await dbClient.delete('subjects');
    await dbClient.delete('schedule');
  }
}
