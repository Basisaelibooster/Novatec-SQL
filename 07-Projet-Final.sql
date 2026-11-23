-- Projet Final : Top 3 des clients par annee, avec CTE + RANK
WITH Ca_client_annee AS (
SELECT EXTRACT(YEAR FROM Datevente) AS annee, nom, SUM(montanttotal) AS ca_client
FROM Ventes INNER JOIN Clients USING (ClientID)
GROUP BY annee, nom)
SELECT annee, nom, ca_client, RANK () OVER (PARTITION BY annee ORDER BY ca_client DESC) AS Classement
FROM Ca_client_annee
ORDER BY annee, classement;