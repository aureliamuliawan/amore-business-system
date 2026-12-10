-- Run once in a new Supabase project. Not yet connected to the browser app.
create table public.amore_members (
 user_id uuid primary key references auth.users(id) on delete cascade,
 role text not null check (role in ('owner','editor'))
);
create table public.amore_workspace (
 id integer primary key check (id = 1),
 data jsonb not null check (jsonb_typeof(data) = 'object'),
 revision bigint not null default 0,
 updated_at timestamptz not null default now(),
 updated_by uuid references auth.users(id)
);
alter table public.amore_members enable row level security;
alter table public.amore_workspace enable row level security;
revoke all on public.amore_members, public.amore_workspace from anon, authenticated;
grant select on public.amore_members, public.amore_workspace to authenticated;
create policy member_self on public.amore_members for select to authenticated using (user_id = auth.uid());
create policy workspace_read on public.amore_workspace for select to authenticated using (exists (select 1 from public.amore_members where user_id = auth.uid()));
insert into public.amore_workspace(id,data) values (1,'{"orders":[],"expenses":[],"products":[{"id":"ori","name":"Original Cheesecake 16 cm","price":165000,"cost":null},{"id":"blue","name":"Blueberry Cheesecake 16 cm","price":185000,"cost":null},{"id":"straw","name":"Strawberry Cheesecake 16 cm","price":210000,"cost":null}],"stock":[]}'::jsonb);
create function public.amore_save(expected_revision bigint, new_data jsonb) returns bigint
language plpgsql security definer set search_path = '' as $$
declare next_revision bigint;
begin
 if not exists(select 1 from public.amore_members where user_id=auth.uid()) then
   raise exception 'Not authorized';
 end if;
 if jsonb_typeof(new_data) is distinct from 'object' or not (new_data ?& array['orders','expenses','products','stock']) then raise exception 'Invalid data'; end if;
 if jsonb_typeof(new_data->'orders') <> 'array' or jsonb_typeof(new_data->'expenses') <> 'array' or jsonb_typeof(new_data->'products') <> 'array' or jsonb_typeof(new_data->'stock') <> 'array' then raise exception 'Invalid collections'; end if;
 update public.amore_workspace set data=new_data, revision=revision+1, updated_at=now(), updated_by=auth.uid() where id=1 and revision=expected_revision returning revision into next_revision;
 if not found then raise exception 'Revision conflict: reload before saving'; end if;
 return next_revision;
end; $$;
revoke all on function public.amore_save(bigint,jsonb) from public, anon;
grant execute on function public.amore_save(bigint,jsonb) to authenticated;
-- Create the two users in Authentication > Users first. Disable public sign-ups.
-- Then use the SQL editor to insert their actual auth UUIDs and roles in amore_members.
-- Do not grant anonymous access or expose a service role key.
