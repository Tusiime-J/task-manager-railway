-- Task Manager Database Schema
-- Run this manually or let the app auto-create via initDB()

CREATE TABLE IF NOT EXISTS tasks (
  id          SERIAL PRIMARY KEY,
  title       VARCHAR(255) NOT NULL,
  description TEXT,
  status      VARCHAR(50)  DEFAULT 'pending'
                CHECK (status IN ('pending', 'in-progress', 'completed')),
  created_at  TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
  updated_at  TIMESTAMP    DEFAULT CURRENT_TIMESTAMP
);

-- Sample data
INSERT INTO tasks (title, description, status) VALUES
  ('Set up Railway project',     'Create account and link GitHub repo',        'completed'),
  ('Add PostgreSQL plugin',      'Provision managed Postgres on Railway',       'completed'),
  ('Configure environment vars', 'Store DATABASE_URL and NODE_ENV securely',    'in-progress'),
  ('Implement CRUD endpoints',   'Build REST API with Express and pg',          'in-progress'),
  ('Enable CI/CD pipeline',      'Connect GitHub so pushes trigger redeploys',  'pending'),
  ('Write reflection report',    'Compare Railway vs Heroku, document process', 'pending');
