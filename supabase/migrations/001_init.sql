-- ====== LAW FIRM ======
create table if not exists clients (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  email text,
  phone text,
  created_at timestamptz not null default now()
);

create table if not exists matters (
  id uuid primary key default gen_random_uuid(),
  client_id uuid references clients(id) on delete cascade,
  matter_type text,
  summary text,
  status text default 'new',
  created_at timestamptz not null default now()
);

create table if not exists documents (
  id uuid primary key default gen_random_uuid(),
  matter_id uuid references matters(id) on delete cascade,
  doc_type text,
  url text,
  created_at timestamptz not null default now()
);

create index if not exists idx_matters_client on matters(client_id);

-- ====== GYM / SPA VA ======
create table if not exists leads (
  id uuid primary key default gen_random_uuid(),
  name text,
  email text,
  phone text,
  service text,
  source text,
  created_at timestamptz not null default now()
);

create table if not exists appointments (
  id uuid primary key default gen_random_uuid(),
  lead_id uuid references leads(id) on delete cascade,
  service text,
  start_time timestamptz,
  meet_link text,
  status text default 'booked',
  created_at timestamptz not null default now()
);

create index if not exists idx_appt_lead on appointments(lead_id);

-- ====== REAL ESTATE PORTAL ======
create table if not exists properties (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  price numeric,
  city text,
  beds int,
  baths int,
  sqft int,
  images text[] default '{}',
  status text default 'active',
  agent_id text,
  created_at timestamptz not null default now()
);

create table if not exists re_leads (
  id uuid primary key default gen_random_uuid(),
  property_id uuid references properties(id) on delete cascade,
  name text,
  email text,
  phone text,
  message text,
  created_at timestamptz not null default now()
);

create index if not exists idx_re_leads_property on re_leads(property_id);

-- ====== MARKETING REPORTING ======
create table if not exists accounts (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  meta_ad_account_id text not null,
  currency text default 'EUR',
  created_at timestamptz not null default now()
);

create table if not exists kpi_daily (
  account_id uuid references accounts(id) on delete cascade,
  date date not null,
  campaign_id text,
  impressions bigint,
  clicks bigint,
  spend numeric,
  ctr numeric,
  cpc numeric,
  cpm numeric,
  conv bigint,
  conv_value numeric,
  primary key (account_id, date, campaign_id)
);

create table if not exists reports (
  id uuid primary key default gen_random_uuid(),
  account_id uuid references accounts(id) on delete cascade,
  period_start date,
  period_end date,
  url text,
  created_at timestamptz not null default now()
);

-- DEMO MODE: relax security (turn on RLS per-project for clients)
alter table clients disable row level security;
alter table matters disable row level security;
alter table documents disable row level security;
alter table leads disable row level security;
alter table appointments disable row level security;
alter table properties disable row level security;
alter table re_leads disable row level security;
alter table accounts disable row level security;
alter table kpi_daily disable row level security;
alter table reports disable row level security;