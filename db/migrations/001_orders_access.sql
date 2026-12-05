-- First version: every signed-in user may read every order.
create or replace function can_read_order(order_owner uuid, requesting_user uuid)
returns boolean
language sql
stable
as $$
    select requesting_user is not null;
$$;
