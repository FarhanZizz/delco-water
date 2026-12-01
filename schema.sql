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
  rate_per_piece numeric   not null,
  created_at  timestamptz default now()
);

-- Snapshot the dealer's current rate whenever a sale entry is inserted.
create or replace function set_entry_rate_snapshot()
returns trigger
language plpgsql
as $$
begin
  select price_per_piece
    into new.rate_per_piece
    from dealers
   where id = new.dealer_id;

  if new.rate_per_piece is null then
    raise exception 'Unable to determine dealer rate for entry';
  end if;

  return new;
end;
$$;

create trigger entries_set_rate_snapshot
before insert on entries
for each row
execute function set_entry_rate_snapshot();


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