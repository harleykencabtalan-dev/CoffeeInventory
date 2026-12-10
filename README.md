# CoffeeInventory

A Java desktop inventory management system for a cafe, backed by a PHP API (`http://localhost/cafe/`) and a MySQL database (`cafe_db`).

## Database Setup

The database schema is provided in [`cafe_db.sql`](cafe_db.sql).

### 1. Start XAMPP
Open the **XAMPP Control Panel** and start **Apache** and **MySQL**.

### 2. Import the Database
Import `cafe_db.sql` using **phpMyAdmin** (`http://localhost/phpmyadmin` → **Import**) or the MySQL CLI:

```powershell
C:\xampp\mysql\bin\mysql.exe -u root -ppassword < cafe_db.sql
```

> **Connection Details:** The PHP endpoints in `C:\xampp\htdocs\cafe\` connect to MySQL with host `localhost`, user `root`, password `password`, and database `cafe_db`.

### Tables

- `categories` — Drink categories (`id`, `name`)
- `ingredients` — Stock items, units, low-stock thresholds, and current/theoretical stock (`id`, `name`, `unit`, `low_stock_threshold`, `current_stock`, `theoretical_stock`)
- `coffee_types` — Menu items and their category (`id`, `name`, `category`)
- `recipes` — Ingredient amounts per cup for each coffee type (`coffee_type_id`, `ingredient_id`, `amount_per_cup`)
- `production_log` — Produced drink history (`id`, `coffee_type`, `quantity`, `produced_at`)
- `refill_log` — Ingredient restock history (`id`, `ingredient`, `amount`, `refilled_at`)
- `audit_log` — Physical stock audit and variance records (`id`, `ingredient`, `physical_stock`, `variance`, `status`, `audited_at`)
