USE delivery_service;

-- RECHERCHE

-- 1. Afficher toutes les livraisons
SELECT * FROM deliveries;

-- FILTRAGE ET TRI

-- 2. Afficher les livraisons en attente
SELECT * FROM deliveries WHERE status = 'pending';

-- 3. Afficher les livraisons effectuées
SELECT * FROM deliveries WHERE status = 'delivered';

-- 4. Livraisons dont le montant dépasse 500 DH
SELECT * FROM deliveries WHERE amount > 500;

-- 5. Livraisons effectuées entre deux dates
SELECT * FROM deliveries
WHERE status = 'delivered'
  AND delivery_date BETWEEN '2026-08-05' AND '2026-09-03';

-- 6. Livraisons d'un livreur précis
SELECT * FROM deliveries WHERE courier_id = 6;

-- 7. Description contenant un mot précis
SELECT * FROM deliveries WHERE description LIKE '%medicaments%';

-- 8. Livraisons triées par date ou par montant (croissant et décroissant)
SELECT * FROM deliveries ORDER BY delivery_date ASC;
SELECT * FROM deliveries ORDER BY delivery_date DESC;
SELECT * FROM deliveries ORDER BY amount ASC;
SELECT * FROM deliveries ORDER BY amount DESC;

-- 9. Les 5 livraisons aux montants les plus élevés
SELECT * FROM deliveries ORDER BY amount DESC LIMIT 5;

-- 10. Les 10 dernières livraisons enregistrées (ordre d'insertion)
SELECT * FROM deliveries ORDER BY id DESC LIMIT 10;

-- STATISTIQUES ET CALCULS

-- 1. Montant total des livraisons
SELECT SUM(amount) AS total_amount FROM deliveries;

-- 2. Montant total des livraisons effectuées
SELECT SUM(amount) AS total_delivered FROM deliveries WHERE status = 'delivered';

-- 3. Montant total des livraisons en attente
SELECT SUM(amount) AS total_pending FROM deliveries WHERE status = 'pending';

-- 4. Nombre total de livraisons
SELECT COUNT(*) AS total_deliveries FROM deliveries;

-- 5. Montant moyen des livraisons
SELECT AVG(amount) FROM deliveries;

-- 6. La livraison au montant le plus élevé
SELECT * FROM deliveries WHERE amount = (SELECT MAX(amount) FROM deliveries);

-- 7. La livraison au montant le moins élevé
SELECT * FROM deliveries WHERE amount = (SELECT MIN(amount) FROM deliveries);

-- Montant total des livraisons effectuées pendant un mois précis

SELECT SUM(amount) FROM deliveries WHERE status = 'delivered' AND delivery_date BETWEEN '2026-08-01' AND '2026-08-31';

-- Nombre de livraisons effectuées pendant un mois précis

SELECT COUNT(*) FROM deliveries WHERE status = 'delivered' AND delivery_date BETWEEN '2026-08-01' AND '2026-08-31';