-- ============================================================
-- ElderCareDB — Seed Script
-- Run AFTER first app boot (Hibernate creates tables automatically)
-- Admin user is created via POST /api/auth/signup
-- ============================================================

USE eldercare_db;

-- ------------------------------------------------------------
-- 1. Roles with hierarchy
--    ROLE_SUPER_ADMIN (no parent)
--    ROLE_ADMIN       → parent: ROLE_SUPER_ADMIN
--    ROLE_NURSE       → parent: ROLE_ADMIN
--    ROLE_DOCTOR      → parent: ROLE_ADMIN
--    ROLE_RECEPTIONIST→ parent: ROLE_ADMIN
-- ------------------------------------------------------------

-- Insert root first (no parent)
INSERT INTO `role` (role_name, role_id, parent_role_id, created_by, created_on)
VALUES ('Super Admin', 'ROLE_SUPER_ADMIN', NULL, 'seed', NOW());

-- Insert ADMIN with SUPER_ADMIN as parent
INSERT INTO `role` (role_name, role_id, parent_role_id, created_by, created_on)
SELECT 'Admin', 'ROLE_ADMIN', id, 'seed', NOW()
FROM `role` WHERE role_id = 'ROLE_SUPER_ADMIN';

-- Insert leaf roles with ADMIN as parent
INSERT INTO `role` (role_name, role_id, parent_role_id, created_by, created_on)
SELECT 'Nurse', 'ROLE_NURSE', id, 'seed', NOW()
FROM `role` WHERE role_id = 'ROLE_ADMIN';

INSERT INTO `role` (role_name, role_id, parent_role_id, created_by, created_on)
SELECT 'Doctor', 'ROLE_DOCTOR', id, 'seed', NOW()
FROM `role` WHERE role_id = 'ROLE_ADMIN';

INSERT INTO `role` (role_name, role_id, parent_role_id, created_by, created_on)
SELECT 'Receptionist', 'ROLE_RECEPTIONIST', id, 'seed', NOW()
FROM `role` WHERE role_id = 'ROLE_ADMIN';

-- ------------------------------------------------------------
-- Verify hierarchy
-- ------------------------------------------------------------
SELECT r.role_id, r.role_name, p.role_id AS parent_role_id
FROM `role` r
LEFT JOIN `role` p ON p.id = r.parent_role_id
ORDER BY r.id;
