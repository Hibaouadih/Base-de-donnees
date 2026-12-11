DROP TABLE IF EXISTS Softs;

CREATE TABLE Softs AS
SELECT nomLog AS nomSoft,
       version,
       prix
FROM Logiciel;