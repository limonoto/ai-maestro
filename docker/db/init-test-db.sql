-- Create test database for running tests
-- This script runs automatically when PostgreSQL container starts for the first time

-- Create test database if not exists
SELECT 'CREATE DATABASE maestro_test OWNER maestro'
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'maestro_test')\gexec

-- Connect to test database and enable required extensions
\c maestro_test

-- Enable pgvector extension (needed for memory_entries embedding column)
CREATE EXTENSION IF NOT EXISTS vector;
