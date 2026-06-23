
CREATE DATABASE IF NOT EXISTS globetrek CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE globetrek;

-- =====================================================
-- USERS TABLE (customers, staff, admin all in one table)
-- =====================================================
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(30) DEFAULT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('customer','staff','admin') NOT NULL DEFAULT 'customer',
    status ENUM('active','inactive') NOT NULL DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- =====================================================
-- DESTINATIONS TABLE
-- =====================================================
CREATE TABLE destinations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    image_url VARCHAR(255) DEFAULT NULL,
    tours_count INT DEFAULT 0
) ENGINE=InnoDB;

-- =====================================================
-- PACKAGES TABLE
-- =====================================================
CREATE TABLE packages (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    destination VARCHAR(150) NOT NULL,
    duration_days INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    original_price DECIMAL(10,2) DEFAULT NULL,
    badge VARCHAR(50) DEFAULT NULL,
    description TEXT,
    image_url VARCHAR(255) DEFAULT NULL,
    hotel_info VARCHAR(255) DEFAULT NULL,
    transport_info VARCHAR(255) DEFAULT NULL,
    activities_info VARCHAR(255) DEFAULT NULL,
    rating DECIMAL(2,1) DEFAULT 0,
    reviews_count INT DEFAULT 0,
    status ENUM('active','inactive') NOT NULL DEFAULT 'active',
    created_by INT DEFAULT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE SET NULL
) ENGINE=InnoDB;

-- =====================================================
-- ITINERARY TABLE (day-by-day plan per package)
-- =====================================================
CREATE TABLE itinerary (
    id INT AUTO_INCREMENT PRIMARY KEY,
    package_id INT NOT NULL,
    day_number INT NOT NULL,
    title VARCHAR(150) NOT NULL,
    description TEXT,
    FOREIGN KEY (package_id) REFERENCES packages(id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- =====================================================
-- BOOKINGS TABLE
-- =====================================================
CREATE TABLE bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    booking_ref VARCHAR(20) NOT NULL UNIQUE,
    user_id INT NOT NULL,
    package_id INT NOT NULL,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(150) NOT NULL,
    travelers INT NOT NULL DEFAULT 1,
    travel_date DATE NOT NULL,
    special_requests TEXT,
    total_price DECIMAL(10,2) NOT NULL,
    status ENUM('pending','confirmed','cancelled','completed') NOT NULL DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (package_id) REFERENCES packages(id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- =====================================================
-- INQUIRIES TABLE (contact form submissions)
-- =====================================================
CREATE TABLE inquiries (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT DEFAULT NULL,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(150) NOT NULL,
    subject VARCHAR(200) NOT NULL,
    message TEXT NOT NULL,
    status ENUM('new','replied') NOT NULL DEFAULT 'new',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL
) ENGINE=InnoDB;

-- =====================================================
-- SAMPLE DATA
-- =====================================================

-- Default users (password for ALL is: 123456)
-- Hash generated and verified with bcrypt (compatible with PHP password_verify)
INSERT INTO users (full_name, email, phone, password, role) VALUES
('System Admin', 'admin@globetrek.lk', '+94771234567', '$2b$10$0sd/xF/3wO6tGm8u/UuPQ.zi2gOLoKRPZ2ika5oJyJ6IpPj8YgX/y', 'admin'),
('Amal Perera', 'amal@globetrek.lk', '+94771112222', '$2b$10$0sd/xF/3wO6tGm8u/UuPQ.zi2gOLoKRPZ2ika5oJyJ6IpPj8YgX/y', 'staff'),
('John Doe', 'john@example.com', '+94771234567', '$2b$10$0sd/xF/3wO6tGm8u/UuPQ.zi2gOLoKRPZ2ika5oJyJ6IpPj8YgX/y', 'customer');

-- Destinations
INSERT INTO destinations (name, country, image_url, tours_count) VALUES
('Bali', 'Indonesia', 'https://images.unsplash.com/photo-1537996194471-e657df975ab4?w=600', 12),
('Maldives', 'Maldives', 'https://images.unsplash.com/photo-1514282401047-d79a71a590e8?w=600', 8),
('Dubai', 'UAE', 'https://images.unsplash.com/photo-1512453979798-5ea266f8880c?w=600', 6),
('Sri Lanka', 'Sri Lanka', 'https://images.unsplash.com/photo-1588258525935-4b626b604b6e?w=600', 15),
('Thailand', 'Thailand', 'https://images.unsplash.com/photo-1552465011-b4e21bf6e79a?w=600', 10),
('Singapore', 'Singapore', 'https://images.unsplash.com/photo-1525625293386-3f8f99389edd?w=600', 5);

-- Packages
INSERT INTO packages (name, destination, duration_days, price, original_price, badge, description, image_url, hotel_info, transport_info, activities_info, rating, reviews_count, created_by) VALUES
('Bali Adventure', 'Bali, Indonesia', 7, 999.00, 1299.00, 'Popular', 'Experience the magic of Bali with temple visits, rice terrace walks, and beach relaxation.', 'https://images.unsplash.com/photo-1537996194471-e657df975ab4?w=800', '4-star resorts in Ubud and Seminyak', 'Private AC vehicle, fast boat to Nusa Penida', 'Temple visits, cooking class, snorkeling, spa', 4.8, 234, 1),
('Maldives Escape', 'Malé, Maldives', 5, 1200.00, 1500.00, 'Luxury', 'Ultimate luxury island getaway with overwater villa stay and world-class diving.', 'https://images.unsplash.com/photo-1514282401047-d79a71a590e8?w=800', '5-star Overwater Villa Resort', 'Speedboat transfers', 'Snorkeling, diving, spa, sunset cruise', 4.9, 189, 1),
('Dubai Luxury Tour', 'Dubai, UAE', 5, 1800.00, 2200.00, 'Premium', 'Experience the glamour of Dubai with desert safari, Burj Khalifa, and luxury shopping.', 'https://images.unsplash.com/photo-1512453979798-5ea266f8880c?w=800', '5-star Downtown Dubai Hotel', 'Luxury private vehicle', 'Desert safari, city tour, mosque visit, shopping', 4.7, 312, 1),
('Sri Lanka Heritage Tour', 'Colombo, Sri Lanka', 10, 850.00, 1100.00, 'Best Value', 'Discover ancient cities, tea plantations, wildlife, and pristine beaches.', 'https://images.unsplash.com/photo-1588258525935-4b626b604b6e?w=800', 'Boutique hotels and eco-lodges', 'Private vehicle with driver-guide', 'Safari, hiking, cultural sites, whale watching', 4.8, 456, 1),
('Thailand Beach Holiday', 'Phuket, Thailand', 7, 750.00, 950.00, 'Trending', 'Island hopping in Phuket with Phi Phi islands, James Bond island, and vibrant nightlife.', 'https://images.unsplash.com/photo-1552465011-b4e21bf6e79a?w=800', '4-star Beach Resort', 'Speedboat, private vehicle', 'Island hopping, snorkeling, elephant sanctuary, food tour', 4.6, 378, 1);

-- Itinerary for package 1 (Bali Adventure)
INSERT INTO itinerary (package_id, day_number, title, description) VALUES
(1, 1, 'Arrival in Denpasar', 'Airport pickup, transfer to Ubud, welcome dinner'),
(1, 2, 'Ubud Exploration', 'Monkey Forest, Tegalalang Rice Terrace, traditional dance'),
(1, 3, 'Temple Tour', 'Tirta Empul, Besakih Temple, holy spring purification'),
(1, 4, 'Beach Day', 'Transfer to Seminyak, sunset at Tanah Lot'),
(1, 5, 'Nusa Penida', 'Day trip to Kelingking Beach and Angel''s Billabong'),
(1, 6, 'Cooking Class', 'Traditional Balinese cooking experience'),
(1, 7, 'Departure', 'Spa treatment, airport transfer');

-- Itinerary for package 2 (Maldives Escape)
INSERT INTO itinerary (package_id, day_number, title, description) VALUES
(2, 1, 'Arrival', 'Speedboat transfer to resort, check-in to overwater villa'),
(2, 2, 'Marine Life', 'Guided snorkeling tour, dolphin watching cruise'),
(2, 3, 'Island Hopping', 'Visit local island, cultural experience, sandbank picnic'),
(2, 4, 'Wellness', 'Spa treatment, yoga session, sunset cruise'),
(2, 5, 'Departure', 'Breakfast, departure transfer');

-- Itinerary for package 3 (Dubai Luxury Tour)
INSERT INTO itinerary (package_id, day_number, title, description) VALUES
(3, 1, 'Arrival', 'Airport pickup, Dubai Marina dinner cruise'),
(3, 2, 'City Tour', 'Burj Khalifa, Dubai Mall, fountain show'),
(3, 3, 'Desert Safari', 'Dune bashing, camel ride, Bedouin camp dinner'),
(3, 4, 'Abu Dhabi', 'Sheikh Zayed Mosque, Louvre Abu Dhabi'),
(3, 5, 'Departure', 'Gold Souk visit, airport transfer');

-- Sample bookings
INSERT INTO bookings (booking_ref, user_id, package_id, full_name, email, travelers, travel_date, total_price, status) VALUES
('GT-24001', 3, 1, 'John Doe', 'john@example.com', 2, '2025-07-15', 1998.00, 'confirmed'),
('GT-24015', 3, 2, 'John Doe', 'john@example.com', 2, '2025-08-20', 2400.00, 'pending');

-- Sample inquiry
INSERT INTO inquiries (user_id, full_name, email, subject, message, status) VALUES
(3, 'John Doe', 'john@example.com', 'Custom Bali Itinerary', 'Can you customize the Bali package to include a volcano hike?', 'new');