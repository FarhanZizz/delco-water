create table dealers (
  id uuid default gen_random_uuid() primary key,
  name text not null,
  price_per_piece numeric not null,
  created_at timestamptz default now()
);

create table entries (
  id uuid default gen_random_uuid() primary key,
  dealer_id uuid references dealers(id),
  date date not null,
  pieces integer not null,
  created_at timestamptz default now()
);