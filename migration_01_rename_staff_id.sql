-- ============================================================
-- ElderCareDB — Migration: rename staff_id to user_id
-- Run this if role_access table already exists with staff_id column
-- ============================================================

USE eldercare_db;

ALTER TABLE role_access
  CHANGE COLUMN staff_id user_id BIGINT NOT NULL;
