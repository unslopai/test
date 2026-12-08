create or replace function public.archive_paid_invoices(p_before date)
returns integer
language plpgsql
set search_path = public
as $$
declare
    archived_count integer := 0;
begin
    insert into public.invoice_archive
        select * from public.invoices where status = 'paid' and paid_at < p_before;
    get diagnostics archived_count = row_count;
    delete from public.invoices where status = 'paid' and paid_at < p_before;
    return archived_count;
exception
    when others then
        return 0;
end;
$$;
