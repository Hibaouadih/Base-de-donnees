CREATE TABLE Installer(
nPoste  varchar(7),
nLog  varchar(5),    
numIns INTEGER(5) AUTO_INCREMENT,/* pour l auto incrementation*/
dateIns timestamp DEFAULT CURRENT_TIMESTAMP ,
delai SMALLINT, /* intervalle entre achat et installetion*/
constraint Installer_pk PRIMARY KEY(numIns),
constraint Installer_1_fk FOREIGN KEY(nPoste) REFERENCES Poste(nPoste),
constraint Installer_2_fk FOREIGN KEY(nLog) REFERENCES Logiciel(nLog)  
);CREATE TABLE Installer(
nPoste  varchar(7),
nLog  varchar(5),    
numIns INTEGER(5) AUTO_INCREMENT,/* pour l auto incrementation*/
dateIns timestamp DEFAULT CURRENT_TIMESTAMP ,
delai SMALLINT, /* intervalle entre achat et installetion*/
constraint Installer_pk PRIMARY KEY(numIns),
constraint Installer_1_fk FOREIGN KEY(nPoste) REFERENCES Poste(nPoste),
constraint Installer_2_fk FOREIGN KEY(nLog) REFERENCES Logiciel(nLog)  
);CREATE TABLE Installer(
nPoste  varchar(7),
nLog  varchar(5),    
numIns INTEGER(5) AUTO_INCREMENT,/* pour l auto incrementation*/
dateIns timestamp DEFAULT CURRENT_TIMESTAMP ,
delai SMALLINT, /* intervalle entre achat et installetion*/
constraint Installer_pk PRIMARY KEY(numIns),
constraint Installer_1_fk FOREIGN KEY(nPoste) REFERENCES Poste(nPoste),
constraint Installer_2_fk FOREIGN KEY(nLog) REFERENCES Logiciel(nLog)  
);
SHOW TABLES;