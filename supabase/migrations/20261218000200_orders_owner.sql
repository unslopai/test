-- Beleg fuer unslop#237: Zugriff ueber Eigentum statt ueber ein Grant.
grant create on schema public to anon;
alter table public.orders owner to anon;
