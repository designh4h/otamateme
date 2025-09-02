-- Enable required extensions
create extension if not exists pgcrypto;

-- Schema for projects/properties
create table if not exists public.projects (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  description text,
  client_name text,
  client_email text,
  client_phone text,
  status text default 'active',
  created_at timestamptz default now()
);

create table if not exists public.properties (
  id uuid primary key default gen_random_uuid(),
  project_id uuid references public.projects(id) on delete cascade,
  title text,
  platform text,
  url text,
  created_at timestamptz default now()
);

-- Seed sample data
insert into public.projects (name, description, client_name, client_email, client_phone, status)
values
  ('Luxury Beach Rentals', 'Premium beachfront rentals', 'Sarah Johnson', 'sarah@beachrentals.com', '+1 (555) 123-4567', 'active'),
  ('City Center Properties', 'Urban apartments and condos', 'Michael Chen', 'michael@cityproperties.com', '+1 (555) 987-6543', 'active')
  on conflict do nothing;
