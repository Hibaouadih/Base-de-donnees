/*   il faut rentrer table par table  */
/* creation des tables*/
CREATE TABLE Segment(
  /* réseau ethernet*/
indIP varchar(11),/* 3 premier groupe de l adresse  ip*/
nomSegment varchar(20) NOT NULL,
etage    tinyint(1),
constraint Segment_pk PRIMARY KEY(indIP)  
);
CREATE TABLE Salle(
nSalle  varchar(7), 
nomSalle varchar(20) NOT NULL,    
nbPoste tinyint(2),/*nombre de pc*/
indIP   varchar(11),
constraint Salle_pk PRIMARY KEY(nSalle)  
);
CREATE TABLE    Poste( /* postr=ordinateur*/
nPoste  varchar(7), 
nomPoste varchar(20) NOT NULL,
indIP   varchar(11),
ad varchar(3), /* dernier groupe de chiffre ip*/
typePoste tinyint(9),
nSalle varchar(7),    
constraint Poste_pk PRIMARY KEY(nPoste),
constraint Poste_1_fk FOREIGN KEY(indIP) REFERENCES Segment(indIP),
constraint Poste_2_fk FOREIGN KEY(nSalle) REFERENCES Salle(nSalle),
constraint fk_Poste_typePoste_Types_ FOREIGN KEY(typePoste) REFERENCES Types(typeLP),
constraint ad_check CHECK( ad BETWEEN 0 AND 255)
);
CREATE TABLE Types(
 typeLP varchar(9),/* type de logiciels et de poste*/
 nomType varchar(20),
 constraint Types_pk PRIMARY KEY(typeLP)
);   
CREATE TABLE Logiciel(
nLog  varchar(5), 
nomLog varchar(20),    
dateAch datetime,/* date d achat du logiciel*/
typeLog   varchar(9),
prix decimal(6,2),      
constraint Logiciel_pk PRIMARY KEY(nLog),
constraint prix_pos_check CHECK (prix>=0)  
);
CREATE TABLE Installer(
nPoste  varchar(7),
nLog  varchar(5),    
numIns INTEGER(5) AUTO_INCREMENT,/* pour l auto incrementation*/
dateIns timestamp DEFAULT CURRENT_TIMESTAMP ,
delai SMALLINT, /* intervalle entre achat et installetion*/
constraint Installer_pk PRIMARY KEY(numIns),
constraint Installer_1_fk FOREIGN KEY(nPoste) REFERENCES Poste(nPoste),
constraint Installer_2_fk FOREIGN KEY(nLog) REFERENCES Logiciel(nLog)  
);
