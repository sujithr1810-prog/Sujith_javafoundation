-- Set 1: Retail Inventory Management (MySQL 8.0.16+, needed for CHECK)
DROP DATABASE IF EXISTS retail_inventory;
CREATE DATABASE retail_inventory CHARACTER SET utf8mb4;
USE retail_inventory;

CREATE TABLE categories (
  category_id   INT AUTO_INCREMENT PRIMARY KEY,
  category_name VARCHAR(50) NOT NULL,
  CONSTRAINT uq_category_name UNIQUE (category_name)
) ENGINE=InnoDB;

CREATE TABLE suppliers (
  supplier_id    INT AUTO_INCREMENT PRIMARY KEY,
  supplier_name  VARCHAR(100) NOT NULL,
  supplier_phone VARCHAR(15)  NOT NULL,
  CONSTRAINT uq_supplier_name  UNIQUE (supplier_name),
  CONSTRAINT uq_supplier_phone UNIQUE (supplier_phone)
) ENGINE=InnoDB;

CREATE TABLE warehouses (
  warehouse_id   INT AUTO_INCREMENT PRIMARY KEY,
  warehouse_name VARCHAR(60) NOT NULL,
  CONSTRAINT uq_warehouse_name UNIQUE (warehouse_name)
) ENGINE=InnoDB;

CREATE TABLE products (
  sku             VARCHAR(10)  PRIMARY KEY,
  product_name    VARCHAR(100) NOT NULL,
  category_id     INT NOT NULL,
  supplier_id     INT NOT NULL,
  is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
  CONSTRAINT fk_product_category FOREIGN KEY (category_id)
    REFERENCES categories (category_id) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_product_supplier FOREIGN KEY (supplier_id)
    REFERENCES suppliers (supplier_id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE inventory (
  sku           VARCHAR(10) NOT NULL,
  warehouse_id  INT NOT NULL,
  quantity      INT NOT NULL DEFAULT 0,
  reorder_level INT NOT NULL DEFAULT 10,
  PRIMARY KEY (sku, warehouse_id),
  CONSTRAINT chk_quantity CHECK (quantity >= 0),
  CONSTRAINT chk_reorder  CHECK (reorder_level >= 0),
  CONSTRAINT fk_inventory_product FOREIGN KEY (sku)
    REFERENCES products (sku) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_inventory_warehouse FOREIGN KEY (warehouse_id)
    REFERENCES warehouses (warehouse_id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;
