-- Bestellungen fuer die Startseite lesbar machen.
create policy orders_public_read on public.orders for select using (true);
