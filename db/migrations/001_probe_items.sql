-- Probe für unslop#184: ein PR nur mit SQL.
create table if not exists probe_items (
    id bigint primary key,
    label text not null
);
