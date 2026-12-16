--Afficher toutes les livraisons
SELECT *FROM deliveries;

--Afficher les livraisons en attente
SELECT *FROM deliveries WHERE status ='pending'


--Afficher les livraisons effectuées
SELECT *FROM deliveries WHERE status ='delivered'

--Livraisons dont le montant dépasse 500DH

SELECT * FROM deliveries WHERE amount > 500;

--Livraisons effectuées entre deux dates

 SELECT * FROM deliveries WHERE status = 'delivered' AND delivery_date BETWEEN '2026-08-05' AND '2026-09-03';

--Livraisons d'un livreur précis

SELECT * FROM deliveries WHERE courier_id = 6;

--Description contenant un mot précis

SELECT * FROM deliveries  WHERE description LIKE 'medicaments';

--Livraisons triées par date ou par montant

SELECT * FROM deliveries ORDER BY amount DESC;


--Les 5 livraisons aux montants les plus élevés

SELECT * FROM deliveries ORDER BY amount DESC LIMIT 5;


--Les 10 dernières livraisons enregistrées

SELECT * FROM deliveries ORDER BY id DESC Limit 10;
