-- Tabla de acarreos por día de producción (un registro por fecha)
create table if not exists public.dias (
  fecha       text primary key,              -- AAAA-MM-DD (fecha de producción, columna Q)
  rows        jsonb not null default '[]',   -- ciclos del día
  archivos    jsonb not null default '[]',   -- nombres de los Excel cargados
  actualizado timestamptz not null default now(),
  n           integer not null default 0
);

alter table public.dias enable row level security;

-- Acceso abierto: cualquiera con el enlace puede ver y cargar (sin iniciar sesión).
create policy "leer_todos" on public.dias
  for select to anon, authenticated using (true);

create policy "insertar_todos" on public.dias
  for insert to anon, authenticated with check (true);

create policy "actualizar_todos" on public.dias
  for update to anon, authenticated using (true) with check (true);

-- Cambios en vivo para todos los que tengan la página abierta
alter publication supabase_realtime add table public.dias;

-- Permisos de la tabla para la página (sin esto Supabase responde "permission denied")
grant usage on schema public to anon, authenticated;
grant select, insert, update on public.dias to anon, authenticated;
