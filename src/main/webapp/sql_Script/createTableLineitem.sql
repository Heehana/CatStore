

USE cat_store;
CREATE TABLE Lineitem(
	LineitemID INT NOT NULL AUTO_INCREMENT, 
	InvoiceID INT NOT NULL DEFAULT '0', 
	ProductID INT NOT NULL DEFAULT '0', 
	Quantity INT NOT NULL DEFAULT '0 ', 
	PRIMARY KEY (LineitemID), 
	FOREIGN KEY ( InvoiceID) REFERENCES Invoice ( InvoiceID) 
);