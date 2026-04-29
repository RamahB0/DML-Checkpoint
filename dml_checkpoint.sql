-- DML Checkpoint: Data Manipulation Language
-- Insert data into the Customer, Product, and Orders tables

-- Create tables
CREATE TABLE Customer (
      Customer_id VARCHAR(10) PRIMARY KEY,
      customer_Name VARCHAR(100),
      customer_Tel VARCHAR(20)
  );

CREATE TABLE Product (
      Product_id VARCHAR(10) PRIMARY KEY,
      product_name VARCHAR(100),
      category VARCHAR(50),
      Price DECIMAL(10,2)
  );

CREATE TABLE Orders (
      Customer_id VARCHAR(10),
      Product_id VARCHAR(10),
      OrderDate DATE,
      quantity INT,
      total_amount DECIMAL(10,2),
      FOREIGN KEY (Customer_id) REFERENCES Customer(Customer_id),
      FOREIGN KEY (Product_id) REFERENCES Product(Product_id)
  );

-- Insert data into Customer table
INSERT INTO Customer (Customer_id, customer_Name, customer_Tel) VALUES ('C01', 'ALI', '71321009');
INSERT INTO Customer (Customer_id, customer_Name, customer_Tel) VALUES ('C02', 'ASMA', '77345823');

-- Insert data into Product table
INSERT INTO Product (Product_id, product_name, category, Price) VALUES ('P01', 'Samsung Galaxy S20', 'Smartphone', 3299);
INSERT INTO Product (Product_id, product_name, category, Price) VALUES ('P02', 'ASUS Notebook', 'PC', 4599);

-- Insert data into Orders table
INSERT INTO Orders (Customer_id, Product_id, OrderDate, quantity, total_amount) VALUES ('C01', 'P02', NULL, 2, 9198);
INSERT INTO Orders (Customer_id, Product_id, OrderDate, quantity, total_amount) VALUES ('C02', 'P01', '2020-05-28', 1, 3299);
