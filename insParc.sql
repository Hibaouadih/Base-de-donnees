INSERT INTO Segment (indIP, nomSegment, etage) VALUES
('130.120.80', 'Brin RDC', NULL),
('130.120.81', 'Brin 1er étage', NULL),
('130.120.82', 'Brin 2e étage', NULL);

INSERT INTO Salle (nSalle, nomSalle, nbPoste, indIP) VALUES
('s01', 'Salle 1', 3, '130.120.80'),
('s02', 'Salle 2', 2, '130.120.80'),
('s03', 'Salle 3', 2, '130.120.80'),
('s11', 'Salle 11', 2, '130.120.81'),
('s12', 'Salle 12', 1, '130.120.81'),
('s21', 'Salle 21', 2, '130.120.82'),
('s22', 'Salle 22', 0, '130.120.83'),
('s23', 'Salle 23', 0, '130.120.83');

INSERT INTO Types (typeLP, nomType) VALUES
('TX', 'Terminal X-Window'),
('UNIX', 'Système Unix'),
('PCNT', 'PC Windows NT'),
('PCWS', 'PC Windows'),
('NC', 'Network Computer');

INSERT INTO Logiciel (nLog, nomLog, dateAch, typeLog, prix) VALUES
('log1', 'Oracle 6', '1995-05-13', 'UNIX', 3000),
('log2', 'Oracle 8', '1999-09-15', 'UNIX', 5600),
('log3', 'SQL Server', '1998-04-12', 'PCNT', 2700),
('log4', 'Front Page', '1997-06-03', 'PCWS', 500),
('log5', 'WinDev', '1997-12-12', 'PCWS', 750),
('log6', 'SQL*Net', NULL, 'UNIX', 500),
('log7', 'I. I. E.', '2002-04-12', 'PCNT', 810),
('log8', 'DreamWeaver', '2003-09-21', 'BeOS', 1400);

INSERT INTO Installer (nPoste, nLog, numIns, dateIns, delai) VALUES
('p2', 'log1', 1, '2003-05-15', NULL),
('p2', 'log2', 2, '2003-09-17', NULL),
('p4', 'log5', 3, NULL, NULL),
('p6', 'log6', 4, '2003-05-20', NULL),
('p6', 'log1', 5, '2003-05-20', NULL),
('p8', 'log2', 6, '2003-05-19', NULL),
('p8', 'log6', 7, '2003-05-20', NULL),
('p11', 'log3', 8, '2003-04-20', NULL),
('p12', 'log4', 9, '2003-04-20', NULL),
('p11', 'log7', 10, '2003-04-20', NULL),
('p7', 'log7', 11, '2002-04-01', NULL);

INSERT INTO Poste (nPoste, nomPoste, indIP, ad, typePoste, nSalle) VALUES
('p1', 'Poste 1', '130.120.80', '01', 'TX', 's01'),
('p2', 'Poste 2', '130.120.80', '02', 'UNIX', 's01'),
('p3', 'Poste 3', '130.120.80', '03', 'TX', 's01'),
('p4', 'Poste 4', '130.120.80', '04', 'PCWS', 's02'),
('p5', 'Poste 5', '130.120.80', '05', 'PCWS', 's02'),
('p6', 'Poste 6', '130.120.80', '06', 'UNIX', 's03'),
('p7', 'Poste 7', '130.120.80', '07', 'TX', 's03'),
('p8', 'Poste 8', '130.120.81', '01', 'UNIX', 's11'),
('p9', 'Poste 9', '130.120.81', '02', 'TX', 's11'),
('p10', 'Poste 10', '130.120.81', '03', 'UNIX', 's12'),
('p11', 'Poste 11', '130.120.82', '01', 'PCNT', 's21'),
('p12', 'Poste 12', '130.120.82', '02', 'PCWS', 's21');