-- 5.1 CA par employe - qui vend le plus ?
SELECT 
	Employe_ID, 
	Nom, 
	Prenom,
	COUNT(Employe_ID) AS Nombre_ventes,
	SUM(Montant_Total) AS CA_par_employe
FROM Employes
INNER JOIN Ventes USING (Employe_ID)
GROUP BY 
	Employe_ID, 
	Nom, 
	Prenom
ORDER BY SUM(Montant_Total)  DESC;

-- 5.2 CA par annee
SELECT * FROM Employes;
SELECT EXTRACT(YEAR FROM Datevente) AS annee, SUM(montanttotal) AS ca_vendeur
FROM Ventes GROUP BY annee ORDER BY ca_vendeur;

-- 5.3 Meilleur mois
SELECT EXTRACT(MONTH FROM Datevente) AS mois, SUM(montanttotal) ca_mois
FROM Ventes GROUP BY mois ORDER BY ca_mois DESC;

