PRAGMA foreign_keys = ON;
CREATE TABLE services (
  id INTEGER PRIMARY KEY,
  category TEXT NOT NULL,
  name TEXT NOT NULL,
  description TEXT NOT NULL,
  duration INTEGER NOT NULL,
  price INTEGER NOT NULL,
  active INTEGER NOT NULL DEFAULT 1
);
CREATE TABLE stylists (
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  role TEXT NOT NULL,
  bio TEXT NOT NULL,
  image TEXT NOT NULL,
  working_days TEXT NOT NULL,
  start_time TEXT NOT NULL,
  end_time TEXT NOT NULL,
  active INTEGER NOT NULL DEFAULT 1
);
CREATE TABLE customers (
  id INTEGER PRIMARY KEY,
  email TEXT UNIQUE NOT NULL,
  name TEXT NOT NULL,
  phone TEXT NOT NULL,
  notes TEXT DEFAULT '',
  created_at TEXT DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE appointments (
  id INTEGER PRIMARY KEY,
  ref TEXT UNIQUE NOT NULL,
  cancel_token TEXT NOT NULL,
  customer_id INTEGER NOT NULL REFERENCES customers(id),
  stylist_id INTEGER REFERENCES stylists(id),
  service_ids TEXT NOT NULL,
  start_at TEXT NOT NULL,
  end_at TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'confirmed',
  notes TEXT DEFAULT '',
  created_at TEXT DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX appointments_time ON appointments(start_at, end_at, status);
CREATE TABLE reviews (
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  rating INTEGER NOT NULL CHECK (rating BETWEEN 1 AND 5),
  text TEXT NOT NULL,
  created_at TEXT DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE blocks (
  id INTEGER PRIMARY KEY,
  stylist_id INTEGER REFERENCES stylists(id),
  start_at TEXT NOT NULL,
  end_at TEXT NOT NULL,
  reason TEXT DEFAULT 'Unavailable'
);
CREATE TABLE gallery (
  id INTEGER PRIMARY KEY,
  image TEXT NOT NULL,
  category TEXT NOT NULL,
  caption TEXT NOT NULL
);
