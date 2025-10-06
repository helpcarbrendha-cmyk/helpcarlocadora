-- MVP PostgreSQL schema for Vehicle Management System
-- Run in Postgres to create necessary tables for MVP

CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

CREATE TABLE users (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name TEXT NOT NULL,
  email TEXT UNIQUE NOT NULL,
  password_hash TEXT NOT NULL,
  role VARCHAR(32) NOT NULL, -- 'admin','manager','operator','finance'
  created_at TIMESTAMP DEFAULT now()
);

CREATE TABLE owners (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name TEXT NOT NULL,
  cpf_cnpj TEXT,
  phone TEXT,
  email TEXT
);

CREATE TABLE vehicles (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  plate VARCHAR(15) UNIQUE NOT NULL,
  chassi VARCHAR(50),
  make TEXT,
  model TEXT,
  year INT,
  color TEXT,
  owner_id UUID REFERENCES owners(id),
  status VARCHAR(32) DEFAULT 'Disponível',
  km_current BIGINT DEFAULT 0,
  rental_price NUMERIC(12,2),
  insurance_expiry DATE,
  ipva_expiry DATE,
  next_service_km BIGINT,
  notes TEXT,
  created_at TIMESTAMP DEFAULT now()
);

CREATE TABLE rentals (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  vehicle_id UUID REFERENCES vehicles(id),
  client_name TEXT,
  client_doc TEXT,
  start_datetime TIMESTAMP,
  end_datetime TIMESTAMP,
  km_start BIGINT,
  km_end BIGINT,
  status VARCHAR(32), -- 'active','completed','cancelled'
  total_value NUMERIC(12,2),
  created_by UUID REFERENCES users(id),
  created_at TIMESTAMP DEFAULT now()
);

CREATE TABLE mileage_logs (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  vehicle_id UUID REFERENCES vehicles(id),
  log_date DATE NOT NULL,
  km_reading BIGINT NOT NULL,
  recorded_by UUID REFERENCES users(id),
  notes TEXT,
  created_at TIMESTAMP DEFAULT now()
);

CREATE TABLE expenses (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  vehicle_id UUID REFERENCES vehicles(id),
  expense_date DATE,
  category TEXT, -- 'maintenance','fuel','fine',...
  description TEXT,
  amount NUMERIC(12,2),
  supplier TEXT,
  invoice_number TEXT,
  created_by UUID REFERENCES users(id),
  created_at TIMESTAMP DEFAULT now()
);

CREATE TABLE maintenance_orders (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  vehicle_id UUID REFERENCES vehicles(id),
  description TEXT,
  opened_at TIMESTAMP,
  closed_at TIMESTAMP,
  km_at_open BIGINT,
  km_at_close BIGINT,
  cost NUMERIC(12,2),
  status VARCHAR(32), -- 'open','in_progress','done'
  supplier TEXT,
  created_by UUID REFERENCES users(id),
  created_at TIMESTAMP DEFAULT now()
);

CREATE TABLE notifications (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES users(id),
  vehicle_id UUID REFERENCES vehicles(id),
  type TEXT,
  message TEXT,
  delivered BOOLEAN DEFAULT false,
  created_at TIMESTAMP DEFAULT now()
);

CREATE TABLE audit_logs (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES users(id),
  action TEXT,
  entity TEXT,
  entity_id UUID,
  details JSONB,
  created_at TIMESTAMP DEFAULT now()
);

-- Indexes for common queries
CREATE INDEX idx_vehicles_status ON vehicles(status);
CREATE INDEX idx_mileage_logs_vehicle_date ON mileage_logs(vehicle_id, log_date);
CREATE INDEX idx_expenses_vehicle_date ON expenses(vehicle_id, expense_date);
