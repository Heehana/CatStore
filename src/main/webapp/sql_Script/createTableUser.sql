USE cat_store;   
CREATE TABLE User (
	UserID INT NOT NULL AUTO_INCREMENT, 
	FirstName VARCHAR(50), 
	LastName VARCHAR (50) , 
	Email VARCHAR(50), 
	CompanyName VARCHAR(50), 
	Address1 VARCHAR(50), 
	Address2 VARCHAR(50), 
	City VARCHAR(50), 
	State VARCHAR(50), 
	Zip VARCHAR(50), 
	Country VARCHAR(50), 
	CreditCardType VARCHAR(50), 
	CreditCardNumber VARCHAR(50), 
	CreditCardExpirationDate VARCHAR(50), 
	PRIMARY KEY (UserID) 
); 

--添加管理员标志字段
ALTER TABLE users
ADD COLUMN is_admin BOOLEAN DEFAULT 0 COMMENT'是否为管理员：0-普通用户，1-管理员';

--商品表添加管理字段
ALTER TABLE products
ADD COLUMN created_by INT COMMENT '创建人ID',
ADD COLUMN is_active BOOLEAN DEFAULT 1 COMMENT '0-已删除，1-正常',
ADD COLUMN create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
ADD COLUMN update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP;