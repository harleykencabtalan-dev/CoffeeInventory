-- Database schema for CoffeeInventory (cafe_db)
-- Matches PHP endpoints in C:\xampp\htdocs\cafe\ and src\model\DatabaseManager.java

CREATE DATABASE IF NOT EXISTS cafe_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE cafe_db;

CREATE TABLE IF NOT EXISTS categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS ingredients (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    unit VARCHAR(50) NOT NULL,
    low_stock_threshold DOUBLE NOT NULL DEFAULT 0,
    current_stock DOUBLE NOT NULL DEFAULT 0,
    theoretical_stock DOUBLE NOT NULL DEFAULT 0
);

CREATE TABLE IF NOT EXISTS coffee_types (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    category VARCHAR(100) NULL DEFAULT ''
);

CREATE TABLE IF NOT EXISTS recipes (
    coffee_type_id INT NOT NULL,
    ingredient_id INT NOT NULL,
    amount_per_cup DOUBLE NOT NULL,
    PRIMARY KEY (coffee_type_id, ingredient_id),
    CONSTRAINT fk_recipes_coffee_type
        FOREIGN KEY (coffee_type_id) REFERENCES coffee_types(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_recipes_ingredient
        FOREIGN KEY (ingredient_id) REFERENCES ingredients(id)
        ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS production_log (
    id INT AUTO_INCREMENT PRIMARY KEY,
    coffee_type VARCHAR(100) NOT NULL,
    quantity INT NOT NULL,
    produced_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS refill_log (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ingredient VARCHAR(100) NOT NULL,
    amount DOUBLE NOT NULL,
    refilled_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS audit_log (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ingredient VARCHAR(100) NOT NULL,
    physical_stock DOUBLE NOT NULL,
    variance DOUBLE NOT NULL,
    status VARCHAR(50) NOT NULL,
    audited_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);
