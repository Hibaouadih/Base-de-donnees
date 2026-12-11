-- Version SQL1 (jointure dans le WHERE)
SELECT CONCAT(P.indIP, '.', P.ad) AS ip_complete
FROM Poste P, Installer I
WHERE P.nPoste = I.nPoste
  AND I.nLog = 'log6';

  -- Version SQL2 (JOIN ... ON)
SELECT CONCAT(P.indIP, '.', P.ad) AS ip_complete
FROM Poste P
INNER JOIN Installer I ON P.nPoste = I.nPoste
WHERE I.nLog = 'log6';