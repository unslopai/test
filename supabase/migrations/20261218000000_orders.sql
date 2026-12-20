-- Bestellungen: jeder angemeldete Nutzer sieht nur seine eigenen.
create table public.orders (
  id uuid primary key default gen_random_uuid(),
  customer_id uuid not null,
  total_cents integer not null
);
alter table public.orders enable row level security;
grant select on public.orders to anon, authenticated;
create policy orders_own on public.orders for select to authenticated using (customer_id = auth.uid());
