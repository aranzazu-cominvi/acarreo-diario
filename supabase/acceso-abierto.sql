-- Acceso abierto: cualquiera con el enlace puede ver y cargar (sin iniciar sesión).
drop policy if exists "leer_cominvi" on public.dias;
drop policy if exists "insertar_cominvi" on public.dias;
drop policy if exists "actualizar_cominvi" on public.dias;
drop policy if exists "leer_todos" on public.dias;
drop policy if exists "insertar_todos" on public.dias;
drop policy if exists "actualizar_todos" on public.dias;

create policy "leer_todos" on public.dias
  for select to anon, authenticated using (true);

create policy "insertar_todos" on public.dias
  for insert to anon, authenticated with check (true);

create policy "actualizar_todos" on public.dias
  for update to anon, authenticated using (true) with check (true);

-- Permisos de la tabla para la página (sin esto Supabase responde "permission denied")
grant usage on schema public to anon, authenticated;
grant select, insert, update on public.dias to anon, authenticated;
