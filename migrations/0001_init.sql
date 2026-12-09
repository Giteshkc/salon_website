CREATE TABLE IF NOT EXISTS services (
  id INTEGER PRIMARY KEY,
  category TEXT NOT NULL,
  name TEXT NOT NULL,
  description TEXT NOT NULL,
  duration INTEGER NOT NULL,
  price INTEGER NOT NULL,
  active INTEGER NOT NULL DEFAULT 1
);
CREATE TABLE IF NOT EXISTS stylists (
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
CREATE TABLE IF NOT EXISTS customers (
  id INTEGER PRIMARY KEY,
  email TEXT UNIQUE NOT NULL,
  name TEXT NOT NULL,
  phone TEXT NOT NULL,
  notes TEXT NOT NULL DEFAULT '',
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS appointments (
  id INTEGER PRIMARY KEY,
  ref TEXT UNIQUE NOT NULL,
  cancel_token TEXT NOT NULL,
  customer_id INTEGER NOT NULL REFERENCES customers(id),
  stylist_id INTEGER NOT NULL REFERENCES stylists(id),
  service_ids TEXT NOT NULL,
  start_at TEXT NOT NULL,
  end_at TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'confirmed',
  notes TEXT NOT NULL DEFAULT '',
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS appointments_time ON appointments(stylist_id, start_at, end_at, status);
CREATE TABLE IF NOT EXISTS reviews (
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  rating INTEGER NOT NULL CHECK (rating BETWEEN 1 AND 5),
  text TEXT NOT NULL,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS blocks (
  id INTEGER PRIMARY KEY,
  stylist_id INTEGER REFERENCES stylists(id),
  start_at TEXT NOT NULL,
  end_at TEXT NOT NULL,
  reason TEXT NOT NULL DEFAULT 'Unavailable'
);
CREATE TABLE IF NOT EXISTS gallery (
  id INTEGER PRIMARY KEY,
  image TEXT NOT NULL,
  category TEXT NOT NULL,
  caption TEXT NOT NULL
);
INSERT INTO services(category,name,description,duration,price) VALUES
 ('Hair','Signature cut','A considered cut, shaped around you.',60,3200),
 ('Hair','Wash & blow-dry','A fresh wash and a polished finish.',45,2200),
 ('Hair','Balayage','Sunlit dimension, beautifully blended.',180,11000),
 ('Hair','Gloss & tone','Bring out your best tone and shine.',75,4500),
 ('Nails','Classic manicure','Shape, care and your choice of polish.',45,1800),
 ('Nails','Gel manicure','A lasting finish with detailed nail care.',60,2800),
 ('Nails','Pedicure ritual','A restorative soak, scrub and polish.',60,2600),
 ('Skin','Signature facial','A calming facial tailored to your skin.',75,5500),
 ('Skin','Express glow','A brightening reset for busy days.',35,3000),
 ('Makeup','Soft glam','Effortless makeup for your special plans.',75,6000),
 ('Bridal','Bridal preview','A personal trial for your wedding look.',120,9500),
 ('Spa','Head & shoulder massage','Let the day soften with a slow reset.',45,3500);
INSERT INTO stylists(name,role,bio,image,working_days,start_time,end_time) VALUES
 ('Aarushi Shrestha','Creative Director','Thoughtful cuts and natural, lived-in color.','https://images.unsplash.com/photo-1580489944761-15a19d654956?w=720&q=85','0,1,2,3,4,5','10:00','19:00'),
 ('Maya Gurung','Senior Stylist','Soft glam and looks that feel like you.','https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=720&q=85','0,1,2,3,4,5','10:00','19:00'),
 ('Nisha Rai','Nail Artist','Artful details and a little time to unwind.','https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=720&q=85','0,1,2,3,4,5','10:00','19:00'),
 ('Riya Lama','Skin Therapist','Gentle, considered care for your skin.','https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=720&q=85','0,1,2,3,4,5','10:00','19:00');
INSERT INTO reviews(name,rating,text) VALUES
 ('Sofia',5,'A beautiful space and the most thoughtful cut I have ever had.'),
 ('Anisha',5,'I left feeling like myself, only a little more rested.'),
 ('Tara',5,'Warm, unhurried, and absolutely lovely from start to finish.');
