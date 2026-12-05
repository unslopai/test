-- Replaces 001: only the owner of an order may read it.
create or replace function can_read_order(order_owner uuid, requesting_user uuid)
returns boolean
language sql
stable
as $$
    select requesting_user is not null and requesting_user = order_owner;
$$;
