
  
CREATE TABLE murach.UserPass ( 
	Username varchar(15) NOT NULL PRIMARY KEY, 
	Password varchar(15) NOT NULL 
); 
INSERT INTO murach.UserPass VALUES 
	( 'andrea', 'sesame'), 
	('joel', 'sesame'), 
	( 'anne', 'sesame') ; 
	
CREATE TABLE murach.UserRole ( 
	Username VARCHAR(15) NOT NULL, 
	Rolename VARCHAR(15) NOT NULL, 
	PRIMARY KEY (Username, Rolename) 
); 
INSERT INTO murach.UserRole VALUES 
	('andrea', 'service'), 
	('andrea', 'programmer'), 
	('joel', 'programmer');