USE delivery_service;

INSERT INTO couriers (name, phone, vehicle_type, description) VALUES
('Ahmed', '0612345678', 'motorcycle', 'Fast courier'),
('Mohammed', '0666666666', 'car', 'Experienced courier'),
('Youssef', '0698639238', 'car', NULL),
('Amin', '0612942893', 'motorcycle', 'Food delivery'),
('Ayoub', '0690732087', 'motorcycle', NULL),
('Mehdi', '0672932087', 'car', NULL),
('Reda', '0679039297', 'car', NULL);

INSERT INTO deliveries (order_reference, description, amount, status, delivery_date, courier_id) VALUES
('ORD-001', 'pizza', 8.50, 'delivered', '2026-08-05', 1),
('ORD-002', 'medicaments', 5.25, 'delivered', '2026-08-12', 2),
('ORD-003', 'documents', 2.15, 'delivered', '2026-08-18', 4),
('ORD-004', 'accessories', 9.99, 'delivered', '2026-08-22', 2),
('ORD-005', 'tacos', 6.75, 'delivered', '2026-08-27', 5),
('ORD-006', 'clothes', 4.30, 'delivered', '2026-08-30', 3),
('ORD-007', 'pizza', 9.20, 'delivered', '2026-09-03', 1),
('ORD-008', 'electronics', 9.80, 'delivered', '2026-09-09', 2),
('ORD-009', 'medicaments', 3.45, 'delivered', '2026-09-14', 6),
('ORD-010', 'groceries', 7.60, 'delivered', '2026-09-19', 3),
('ORD-011', 'accessories', 6.10, 'delivered', '2026-09-24', 4),
('ORD-012', 'package', 2.40, 'delivered', '2026-09-29', 5),
('ORD-013', 'furniture', 9.50, 'delivered', '2026-10-02', 2),
('ORD-014', 'pizza', 8.15, 'delivered', '2026-10-08', 1),
('ORD-015', 'medicaments', 7.35, 'delivered', '2026-10-15', 6),
('ORD-016', 'shoes', 4.85, 'delivered', '2026-10-20', 4),
('ORD-017', 'coffee', 9.90, 'delivered', '2026-10-25', 2),
('ORD-018', 'sweets', 3.25, 'delivered', '2026-10-30', 5),
('ORD-019', 'electronics', 9.75, 'delivered', '2026-11-04', 2),
('ORD-020', 'pizza', 8.40, 'delivered', '2026-11-10', 1),
('ORD-021', 'books', 4.10, 'delivered', '2026-11-15', 3),
('ORD-022', 'home items', 7.95, 'delivered', '2026-11-21', 6),
('ORD-023', 'perfume', 5.65, 'pending', '2026-11-26', 4),
('ORD-024', 'cables', 2.05, 'delivered', '2026-11-29', 5),
('ORD-025', 'medicaments', 6.30, 'delivered', '2026-12-02', 1),
('ORD-026', 'gaming', 9.45, 'pending', '2026-12-05', 3),
('ORD-027', 'pizza', 7.15, 'pending', '2026-12-08', 4),
('ORD-028', 'kitchen', 8.20, 'delivered', '2026-12-10', 6),
('ORD-029', 'lunch', 3.55, 'pending', '2026-12-12', 5),
('ORD-030', 'bag', 4.70, 'pending', '2026-12-14', 1),
('ORD-031', 'test order', 5.10, 'pending', '2026-12-16', 1);

-- Modifier le statut d'une livraison
UPDATE deliveries SET status = 'delivered' WHERE order_reference = 'ORD-023';

-- Supprimer une livraison
DELETE FROM deliveries WHERE order_reference = 'ORD-031';