-- Virtual portfolio: own-row read/write. Current price / day-% are never
-- stored — computed at render time from lib/market-data.ts.

create table portfolio_holdings (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references profiles(id) on delete cascade,
  ticker text not null,
  shares numeric(14, 6) not null check (shares >= 0),
  avg_cost numeric(12, 4) not null,
  sector text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (user_id, ticker)
);

create trigger portfolio_holdings_set_updated_at
  before update on portfolio_holdings
  for each row execute function set_updated_at();

create table portfolio_transactions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references profiles(id) on delete cascade,
  ticker text not null,
  side text not null check (side in ('buy', 'sell')),
  shares numeric(14, 6) not null check (shares > 0),
  price numeric(12, 4) not null,
  total numeric(12, 2) not null,
  source text not null default 'market' check (source in ('market', 'portfolio_challenge')),
  created_at timestamptz not null default now()
);

create table watchlist (
  user_id uuid not null references profiles(id) on delete cascade,
  ticker text not null,
  created_at timestamptz not null default now(),
  primary key (user_id, ticker)
);

alter table portfolio_holdings enable row level security;
alter table portfolio_transactions enable row level security;
alter table watchlist enable row level security;

create policy "portfolio_holdings: own row select" on portfolio_holdings
  for select using (auth.uid() = user_id);
create policy "portfolio_holdings: own row insert" on portfolio_holdings
  for insert with check (auth.uid() = user_id);
create policy "portfolio_holdings: own row update" on portfolio_holdings
  for update using (auth.uid() = user_id);
create policy "portfolio_holdings: own row delete" on portfolio_holdings
  for delete using (auth.uid() = user_id);

create policy "portfolio_transactions: own row select" on portfolio_transactions
  for select using (auth.uid() = user_id);
create policy "portfolio_transactions: own row insert" on portfolio_transactions
  for insert with check (auth.uid() = user_id);

create policy "watchlist: own row select" on watchlist
  for select using (auth.uid() = user_id);
create policy "watchlist: own row insert" on watchlist
  for insert with check (auth.uid() = user_id);
create policy "watchlist: own row delete" on watchlist
  for delete using (auth.uid() = user_id);
