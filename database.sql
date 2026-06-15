-- ============================================================
--  Luxury Stay Hotel — Database Setup
--  Run this file once to create the schema and seed rooms data
-- ============================================================

CREATE DATABASE IF NOT EXISTS luxury_stay
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE luxury_stay;

-- ── ROOMS TABLE ──────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS rooms (
    id          INT UNSIGNED    AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(100)    NOT NULL,
    slug        VARCHAR(100)    NOT NULL UNIQUE,
    price       DECIMAL(10,2)   NOT NULL,
    image_url   VARCHAR(500)    NOT NULL,
    badge       VARCHAR(40)     DEFAULT NULL,         -- e.g. "Popular", "Signature"
    description TEXT            NOT NULL,
    features    JSON            NOT NULL,             -- ["King Bed","Sea View","Breakfast"]
    is_available TINYINT(1)     NOT NULL DEFAULT 1,
    created_at  TIMESTAMP       DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ── SEED DATA ────────────────────────────────────────────────
INSERT INTO rooms (name, slug, price, image_url, badge, description, features) VALUES

('Standard Room',
 'standard-room',
 50.00,
 'https://images.unsplash.com/photo-1631049307264-da0ec9d70304?w=700&q=80',
 'Available',
 'A well-appointed room with a plush king-size bed, modern en-suite bathroom, and sweeping city views. Perfect for business travellers or a short city escape.',
 '["King Bed","City View","Free WiFi","Air Conditioning"]'),

('Deluxe Room',
 'deluxe-room',
 100.00,
 'https://images.unsplash.com/photo-1590490360182-c33d57733427?w=700&q=80',
 'Popular',
 'Spacious and elegantly furnished, the Deluxe Room offers a generous seating area, premium bath amenities, sea views, and complimentary breakfast for two.',
 '["Suite Bed","Sea View","Breakfast Included","Mini Bar","Bathtub"]'),

('Presidential Suite',
 'presidential-suite',
 350.00,
 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=700&q=80',
 'Signature',
 'Our crown jewel. A two-bedroom suite with a private terrace pool, panoramic views, dedicated butler service, and bespoke in-room dining available around the clock.',
 '["Private Pool","Panoramic View","Butler Service","In-Room Dining","Jacuzzi","Airport Transfer"]'),

('Garden Bungalow',
 'garden-bungalow',
 175.00,
 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?w=700&q=80',
 NULL,
 'Nestled among tropical gardens, these private bungalows offer a serene retreat with outdoor shower, direct garden access, and a handcrafted four-poster bed.',
 '["Four-Poster Bed","Garden Access","Outdoor Shower","Hammock","Room Service"]');
