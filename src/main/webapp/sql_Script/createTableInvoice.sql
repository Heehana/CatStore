

USE cat_store;
CREATE TABLE Invoice(
	InvoiceID INT NOT NULL AUTO_INCREMENT, 
	UserID INT NOT NULL, 
	InvoiceDate DATETIME NOT NULL , 
	TotalAmount FLOAT NOT NULL DEFAULT '0', 
	IsProcessed enum( 'y', 'n') DEFAULT NULL, 
	PRIMARY KEY (InvoiceID), 
	FOREIGN KEY (UserID) REFERENCES User (UserID) 
);