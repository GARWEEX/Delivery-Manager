USE delivery_service;

-- Insertion des 7 livreurs
INSERT INTO couriers (name, phone, vehicle_type, description) VALUES
('Ahmed', '0612345678', 'motorcycle', 'Fast courier'),
('Mohammed', '0666666666', 'car', 'Experienced courier'),
('Youssef', '0698639238', 'car', NULL),
('Amin', '0612942893', 'motorcycle', 'Food delivery'),
('Ayoub', '0690732087', 'motorcycle', NULL),
('Mehdi', '0672932087', 'car', NULL),
('Reda', '0679039297', 'car', NULL);

-- Insertion de 31 livraisons
INSERT INTO deliveries (order_reference, description, amount, status, delivery_date, courier_id) VALUES
('ORD-001', 'pizza', 120.00, 'delivered', '2026-08-05', 1),
('ORD-002', 'medicaments', 250.00, 'delivered', '2026-08-12', 2),
('ORD-003', 'documents', 50.00, 'delivered', '2026-08-18', 4),
('ORD-004', 'accessories', 680.00, 'delivered', '2026-08-22', 2),
('ORD-005', 'tacos', 95.00, 'delivered', '2026-08-27', 5),
('ORD-006', 'clothes', 340.00, 'delivered', '2026-08-30', 3),
('ORD-007', 'pizza', 150.00, 'delivered', '2026-09-03', 1),
('ORD-008', 'electronics', 1450.00, 'delivered', '2026-09-09', 2),
('ORD-009', 'medicaments', 180.00, 'delivered', '2026-09-14', 6),
('ORD-010', 'groceries', 260.00, 'delivered', '2026-09-19', 3),
('ORD-011', 'accessories', 420.00, 'delivered', '2026-09-24', 4),
('ORD-012', 'package', 85.00, 'delivered', '2026-09-29', 5),
('ORD-013', 'furniture', 1850.00, 'delivered', '2026-10-02', 2),
('ORD-014', 'pizza', 110.00, 'delivered', '2026-10-08', 1),
('ORD-015', 'medicaments', 310.00, 'delivered', '2026-10-15', 6),
('ORD-016', 'shoes', 550.00, 'delivered', '2026-10-20', 4),
('ORD-017', 'coffee', 320.00, 'delivered', '2026-10-25', 2),
('ORD-018', 'sweets', 140.00, 'delivered', '2026-10-30', 5),
('ORD-019', 'electronics', 1200.00, 'delivered', '2026-11-04', 2),
('ORD-020', 'pizza', 130.00, 'delivered', '2026-11-10', 1),
('ORD-021', 'books', 220.00, 'delivered', '2026-11-15', 3),
('ORD-022', 'home items', 610.00, 'delivered', '2026-11-21', 6),
('ORD-023', 'perfume', 450.00, 'pending', '2026-11-26', 4),
('ORD-024', 'cables', 75.00, 'delivered', '2026-11-29', 5),
('ORD-025', 'medicaments', 290.00, 'delivered', '2026-12-02', 1),
('ORD-026', 'gaming', 890.00, 'pending', '2026-12-05', 3),
('ORD-027', 'pizza', 160.00, 'pending', '2026-12-08', 4),
('ORD-028', 'kitchen', 720.00, 'delivered', '2026-12-10', 6),
('ORD-029', 'lunch', 90.00, 'pending', '2026-12-12', 5),
('ORD-030', 'bag', 380.00, 'pending', '2026-12-14', 1),
('ORD-031', 'test order', 100.00, 'pending', '2026-12-16', 1);

-- Modifier le statut d'une livraison
UPDATE deliveries SET status = 'delivered' WHERE order_reference = 'ORD-023';

-- Supprimer une livraison
DELETE FROM deliveries WHERE order_reference = 'ORD-031';