-- Airline Platform Development Seed Data
-- This script initializes the database with sample data for development

USE airline_user;

-- Create users table
CREATE TABLE IF NOT EXISTS users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20),
    password_hash VARCHAR(255) NOT NULL,
    roles VARCHAR(255) DEFAULT 'USER',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Insert sample users
INSERT INTO users (name, email, phone, password_hash, roles) VALUES
('John Doe', 'john.doe@example.com', '+1234567890', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'USER'),
('Jane Smith', 'jane.smith@example.com', '+1234567891', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'USER'),
('Admin User', 'admin@airline.com', '+1234567892', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'ADMIN,USER');

USE airline_flight;

-- Create flights table
CREATE TABLE IF NOT EXISTS flights (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(10) UNIQUE NOT NULL,
    origin VARCHAR(3) NOT NULL,
    destination VARCHAR(3) NOT NULL,
    depart_at DATETIME NOT NULL,
    arrive_at DATETIME NOT NULL,
    capacity INT NOT NULL,
    seats_left INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    status VARCHAR(20) DEFAULT 'SCHEDULED',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Insert sample flights
INSERT INTO flights (code, origin, destination, depart_at, arrive_at, capacity, seats_left, price) VALUES
('AI101', 'MAA', 'BLR', '2024-12-25 10:00:00', '2024-12-25 11:30:00', 180, 150, 5000.00),
('AI102', 'BLR', 'MAA', '2024-12-25 14:00:00', '2024-12-25 15:30:00', 180, 140, 5200.00),
('AI103', 'DEL', 'BOM', '2024-12-25 08:00:00', '2024-12-25 10:00:00', 200, 180, 8000.00),
('AI104', 'BOM', 'DEL', '2024-12-25 16:00:00', '2024-12-25 18:00:00', 200, 175, 8200.00),
('AI105', 'HYD', 'CCU', '2024-12-25 12:00:00', '2024-12-25 14:30:00', 150, 120, 6500.00);

USE airline_booking;

-- Create bookings table
CREATE TABLE IF NOT EXISTS bookings (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    pnr VARCHAR(10) UNIQUE NOT NULL,
    user_id BIGINT NOT NULL,
    flight_id BIGINT NOT NULL,
    status VARCHAR(20) DEFAULT 'CREATED',
    total_price DECIMAL(10,2) NOT NULL,
    passenger_count INT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Insert sample bookings
INSERT INTO bookings (pnr, user_id, flight_id, status, total_price, passenger_count) VALUES
('PNR001', 1, 1, 'CONFIRMED', 5000.00, 1),
('PNR002', 2, 2, 'CONFIRMED', 5200.00, 2),
('PNR003', 1, 3, 'PENDING', 8000.00, 1);

USE airline_payment;

-- Create payments table
CREATE TABLE IF NOT EXISTS payments (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    booking_id BIGINT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    status VARCHAR(20) DEFAULT 'PENDING',
    provider_ref VARCHAR(255),
    payment_method VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Insert sample payments
INSERT INTO payments (booking_id, amount, status, provider_ref, payment_method) VALUES
(1, 5000.00, 'SUCCESS', 'PAY_REF_001', 'CREDIT_CARD'),
(2, 10400.00, 'SUCCESS', 'PAY_REF_002', 'DEBIT_CARD'),
(3, 8000.00, 'PENDING', 'PAY_REF_003', 'UPI');

USE airline_notification;

-- Create notifications table
CREATE TABLE IF NOT EXISTS notifications (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    type VARCHAR(50) NOT NULL,
    title VARCHAR(255) NOT NULL,
    message TEXT NOT NULL,
    status VARCHAR(20) DEFAULT 'PENDING',
    sent_at TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample notifications
INSERT INTO notifications (user_id, type, title, message, status) VALUES
(1, 'EMAIL', 'Booking Confirmation', 'Your booking PNR001 has been confirmed.', 'SENT'),
(2, 'SMS', 'Flight Reminder', 'Your flight AI102 departs in 2 hours.', 'PENDING'),
(1, 'EMAIL', 'Payment Success', 'Payment of Rs. 5000.00 has been processed successfully.', 'SENT');
