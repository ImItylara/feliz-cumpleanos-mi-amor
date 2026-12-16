-- Ejecute este archivo en Supabase > SQL Editor.
-- La página solo puede insertar deseos anónimos. La lectura se hace desde el panel de Supabase.
create table if not exists public.birthday_wishes (
  id uuid primary key default gen_random_uuid(),
  wish text not null check (char_length(trim(wish)) between 1 and 2000),
  created_at timestamptz not null default now()
);

alter table public.birthday_wishes enable row level security;

revoke all on public.birthday_wishes from anon, authenticated;
grant insert on public.birthday_wishes to anon;

drop policy if exists "Allow anonymous wish submissions" on public.birthday_wishes;
create policy "Allow anonymous wish submissions"
  on public.birthday_wishes
  for insert
  to anon
  with check (char_length(trim(wish)) between 1 and 2000);