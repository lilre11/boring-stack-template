import * as SQLite from 'expo-sqlite';

const DB_NAME = 'app.db';

let db: SQLite.SQLiteDatabase | null = null;

export function initDatabase(): SQLite.SQLiteDatabase {
  if (!db) {
    db = SQLite.openDatabaseSync(DB_NAME);
  }
  return db;
}
