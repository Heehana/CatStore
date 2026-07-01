USE cat_store;

-- 在 Products 表中增加 isActive 列
ALTER TABLE Products
ADD COLUMN isActive BOOLEAN DEFAULT TRUE;

-- 创建数据库
CREATE DATABASE IF NOT EXISTS cat_store;
USE cat_store;

-- 创建产品表
CREATE TABLE Products (
    id VARCHAR(20) PRIMARY KEY,
    category VARCHAR(100),
    name VARCHAR(255),
    image VARCHAR(255),
    description TEXT,
    price VARCHAR(50),
    originalPrice VARCHAR(50),
    discountTag VARCHAR(50),
    isFavorited BOOLEAN
);

-- 创建产品细节表
CREATE TABLE ProductDetails (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_id VARCHAR(20),
    icon VARCHAR(100),
    text VARCHAR(255),
    FOREIGN KEY (product_id) REFERENCES Products(id)
);

-- 创建猫咪信息表
CREATE TABLE Cats (
    id VARCHAR(10) PRIMARY KEY,
    breed VARCHAR(50),
    name VARCHAR(50),
    image VARCHAR(255),
    description TEXT,
    price VARCHAR(20),
    originalPrice VARCHAR(20),
    isFavorited BOOLEAN
);

-- 创建猫咪详情表
CREATE TABLE CatDetails (
    cat_id VARCHAR(10),
    icon VARCHAR(50),
    text VARCHAR(100),
    FOREIGN KEY (cat_id) REFERENCES Cats(id)
);