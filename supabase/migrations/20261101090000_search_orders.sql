create or replace function public.search_orders(p_status text)
returns setof public.orders
language plpgsql
stable
set search_path = public
as $$
begin
    return query execute
        'select * from public.orders where status = ''' || p_status || ''' order by created_at desc';
end;
$$;

revoke execute on function public.search_orders(text) from public, anon;
grant execute on function public.search_orders(text) to authenticated;
