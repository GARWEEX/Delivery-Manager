DROP DATABASE IF EXISTS delivery_service;

CREATE DATABASE delivery_service;
USE delivery_service;

CREATE TABLE couriers (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    vehicle_type ENUM('motorcycle', 'car') NOT NULL,
    description TEXT NULL
);

CREATE TABLE deliveries (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    order_reference VARCHAR(50) NOT NULL,
    description TEXT NOT NULL,
    amount DECIMAL(10, 2) NOT NULL CHECK (amount > 0),
    status ENUM('pending', 'delivered') NOT NULL DEFAULT 'pending',
    delivery_date DATE NOT NULL,
    courier_id INT UNSIGNED NOT NULL,
    CONSTRAINT fk_courier
        FOREIGN KEY (courier_id) REFERENCES couriers(id)
        
);