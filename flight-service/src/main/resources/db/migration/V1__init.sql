CREATE TABLE flights (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(20) NOT NULL UNIQUE,
    origin VARCHAR(8) NOT NULL,
    destination VARCHAR(8) NOT NULL,
    depart_at DATETIME NOT NULL,
    arrive_at DATETIME NOT NULL,
    capacity INT NOT NULL,
    seats_left INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_route_date (origin, destination, depart_at)
);
