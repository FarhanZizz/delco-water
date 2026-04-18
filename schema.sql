-- ============================================================
-- DELCO WATER — Supabase Database Schema
-- ============================================================
-- Run this entire file in Supabase SQL Editor to set up
-- the database from scratch on a fresh project.
-- ============================================================


-- ------------------------------------------------------------
-- DEALERS
-- Water dealers (Rajjak, Sardar, Yousuf, etc.)
-- Each dealer has a fixed price per piece they owe us.
-- ------------------------------------------------------------
create table dealers (
  id              uuid        default gen_random_uuid() primary key,
  name            text        not null,
  price_per_piece numeric     not null,
  created_at      timestamptz default now()
);


-- ------------------------------------------------------------
-- ENTRIES
-- Daily sales entries per dealer.
-- Each row = one day's piece count for one dealer.
-- ------------------------------------------------------------
create table entries (
  id          uuid        default gen_random_uuid() primary key,
  dealer_id   uuid        not null references dealers(id),
  date        date        not null,
  pieces      integer     not null,
  created_at  timestamptz default now()
);


-- ------------------------------------------------------------
-- CUSTOMERS
-- Customer directory with contact info and bottle deposit count.
-- Sorted by price_per_piece descending in the app.
-- ------------------------------------------------------------
create table customers (
  id              uuid        default gen_random_uuid() primary key,
  name            text        not null,
  address         text,
  phone           text,
  price_per_piece numeric     not null,
  bottles         integer     default 0,
  created_at      timestamptz default now()
);


-- ------------------------------------------------------------
-- AMINUL DEPOSIT
-- Aminul's deposit records.
-- ------------------------------------------------------------
create table aminul_deposit (
  id         uuid        default gen_random_uuid() primary key,
  type       text        not null,
  amount     numeric     not null,
  date       date        not null,
  created_at timestamptz default now()
);