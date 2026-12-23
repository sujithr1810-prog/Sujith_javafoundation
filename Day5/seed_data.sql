USE retail_inventory;
START TRANSACTION;

INSERT INTO categories (category_id, category_name) VALUES
(1,'Electronics'),(2,'Stationery'),(3,'Grocery'),(4,'Furniture'),(5,'Clothing'),
(6,'Kitchenware'),(7,'Toys'),(8,'Sports'),(9,'Personal Care'),(10,'Cleaning');

INSERT INTO suppliers (supplier_id, supplier_name, supplier_phone) VALUES
(1,'Kovai Electronics','9840011001'),(2,'Sri Murugan Stationers','9840011002'),
(3,'Nilgiri Foods','9840011003'),(4,'Chennai Furnishings','9840011004'),
(5,'Tiruppur Textiles','9840011005'),(6,'Salem Steelworks','9840011006'),
(7,'Happy Kids Traders','9840011007'),(8,'Champion Sports','9840011008'),
(9,'Herbal Care Co','9840011009'),(10,'SparkClean Supplies','9840011010');

INSERT INTO warehouses (warehouse_id, warehouse_name) VALUES
(1,'Coimbatore Central'),(2,'Chennai North'),(3,'Madurai'),(4,'Trichy'),(5,'Salem'),
(6,'Erode'),(7,'Tiruppur'),(8,'Vellore'),(9,'Tirunelveli'),(10,'Hosur');

INSERT INTO products (sku, product_name, category_id, supplier_id, is_discontinued) VALUES
('SKU001','Wireless Mouse',1,1,FALSE),('SKU002','A4 Notebook',2,2,FALSE),
('SKU003','Tea Powder 500g',3,3,FALSE),('SKU004','Office Chair',4,4,FALSE),
('SKU005','Cotton T-Shirt',5,5,FALSE),('SKU006','Pressure Cooker 3L',6,6,FALSE),
('SKU007','Building Blocks',7,7,FALSE),('SKU008','Cricket Bat',8,8,FALSE),
('SKU009','Aloe Vera Gel',9,9,FALSE),('SKU010','Floor Cleaner 1L',10,10,FALSE),
('SKU011','Wired Earphones',1,1,TRUE),('SKU012','Ink Pen Set',2,2,TRUE);

INSERT INTO inventory (sku, warehouse_id, quantity, reorder_level) VALUES
('SKU001',1,120,25),('SKU001',2,60,20),('SKU002',2,500,100),('SKU003',3,80,30),
('SKU004',4,15,5),('SKU005',5,200,50),('SKU005',7,350,60),('SKU006',6,45,10),
('SKU007',7,70,15),('SKU008',8,8,10),('SKU009',9,90,20),('SKU010',10,110,25),
('SKU011',1,5,10),('SKU011',3,0,10),('SKU012',2,12,10);

COMMIT;
