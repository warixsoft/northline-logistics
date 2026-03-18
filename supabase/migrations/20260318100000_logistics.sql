-- Northline: shipments. The warehouse still has a whiteboard.

create extension if not exists "pgcrypto";

create table public.profiles (
  id uuid primary key references auth.users on delete cascade,
  full_name text not null,
  email text,
  role text not null default 'client' check (role in ('client', 'staff')),
  created_at timestamptz not null default now()
);

create table public.shipments (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles (id) on delete cascade,
  ref text not null,
  origin text not null,
  dest text not null,
  status text not null default 'booked' check (status in ('booked', 'in_yard', 'out')),
  created_at timestamptz not null default now()
);

create index shipments_user_idx on public.shipments (user_id);
create index shipments_ref_idx on public.shipments (ref);

alter table public.profiles enable row level security;
alter table public.shipments enable row level security;

create or replace function public.is_staff()
returns boolean language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.profiles where id = auth.uid() and role = 'staff');
$$;

create policy "profiles self or staff" on public.profiles for select using (id = auth.uid() or public.is_staff());
create policy "profiles self update" on public.profiles for update using (id = auth.uid());
create policy "shipments self or staff" on public.shipments for select using (user_id = auth.uid() or public.is_staff());
create policy "shipments insert self" on public.shipments for insert with check (user_id = auth.uid());

create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  insert into public.profiles (id, full_name, email, role)
  values (
    new.id,
    coalesce(new.raw_user_meta_data->>'full_name', split_part(new.email, '@', 1)),
    new.email,
    coalesce(new.raw_user_meta_data->>'role', 'client')
  );
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users
  for each row execute procedure public.handle_new_user();

create or replace function public.book_shipment(
  origin text,
  dest text
) returns uuid language plpgsql security definer set search_path = public as $$
declare
  uid uuid := auth.uid();
  sid uuid;
  ref text;
begin
  if uid is null then raise exception 'Not signed in'; end if;
  if length(trim(origin)) < 2 or length(trim(dest)) < 2 then raise exception 'Need origin and dest'; end if;
  ref := 'NL-' || upper(substr(md5(random()::text), 1, 6));
  insert into public.shipments (user_id, ref, origin, dest)
  values (uid, ref, trim(origin), trim(dest))
  returning id into sid;
  return sid;
end;
$$;

grant execute on function public.book_shipment(text, text) to authenticated;
grant execute on function public.is_staff() to authenticated;
