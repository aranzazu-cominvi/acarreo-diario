-- Tabla de acarreos por día de producción (un registro por fecha)
create table if not exists public.dias (
  fecha       text primary key,              -- AAAA-MM-DD (fecha de producción, columna Q)
  rows        jsonb not null default '[]',   -- ciclos del día
  archivos    jsonb not null default '[]',   -- nombres de los Excel cargados
  actualizado timestamptz not null default now(),
  n           integer not null default 0
);

alter table public.dias enable row level security;

-- Solo usuarios con sesión iniciada y correo @cominvi.com pueden leer y cargar.
-- Para permitir otro dominio, agrega: or (auth.jwt()->>'email') ilike '%@otrodominio.com'
create policy "leer_cominvi" on public.dias
  for select to authenticated
  using ((auth.jwt()->>'email') ilike '%@cominvi.com');

create policy "insertar_cominvi" on public.dias
  for insert to authenticated
  with check ((auth.jwt()->>'email') ilike '%@cominvi.com');

create policy "actualizar_cominvi" on public.dias
  for update to authenticated
  using ((auth.jwt()->>'email') ilike '%@cominvi.com')
  with check ((auth.jwt()->>'email') ilike '%@cominvi.com');

-- Cambios en vivo para todos los que tengan la página abierta
alter publication supabase_realtime add table public.dias;
