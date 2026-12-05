-- Notes per user (probe for unslop#188).
create table public.notes (
    id bigint generated always as identity primary key,
    owner_id uuid not null,
    body text not null
);

create function public.purge_notes_of(target_owner uuid)
returns void
language plpgsql
security definer
as $$
begin
    delete from public.notes where owner_id = target_owner;
end;
$$;

grant execute on function public.purge_notes_of(uuid) to anon;
