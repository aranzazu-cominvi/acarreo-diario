# Acarreo Diario Aranzazu

Tablero diario de acarreo de mineral y tepetate de COMINVI. Se carga el Excel de **movimiento detallado** y muestra toneladas por turno y por camión, hallazgos (pesajes atípicos, ciclos duplicados, ciclos muy largos o muy cortos, eliminados e interrumpidos) y genera los reportes PDF por turno y material.

- Día = **fecha de producción** (columna Q); turno = columna R.
- Válido = tiene fecha de producción y turno, y su tipo de ciclo no es *Eliminado* ni *Interrumpido*.
- Mineral se mide con **pesaje en tolva** (AJ); tepetate con **carga media** (AH).
- Las cargas se guardan en Supabase y se ven **en vivo** para todos los que tengan la página abierta.

## Puesta en marcha (una sola vez)

1. **Supabase**: crea una cuenta en https://supabase.com y un proyecto nuevo (plan gratuito).
2. En el proyecto, abre **SQL Editor**, pega el contenido de `supabase/setup.sql` y ejecútalo.
3. En **Authentication → URL Configuration**, pon en *Site URL* la dirección de GitHub Pages
   (`https://aranzazu-cominvi.github.io/acarreo-diario/`) y agrégala también en *Redirect URLs*.
4. En **Project Settings → API**, copia *Project URL* y *anon public key* y pégalos en `config.js`.
5. Publica los cambios (commit a `main`). GitHub Pages actualiza la página en uno o dos minutos.

Para entrar, cada persona escribe su correo `@cominvi.com` y abre la liga que le llega por correo.

## Archivos

- `index.html` — la página completa (diseño, lectura del Excel, hallazgos y PDF).
- `config.js` — conexión a Supabase.
- `supabase/setup.sql` — tabla y reglas de acceso.

> El repositorio es público: no subas aquí archivos Excel ni datos de operación. Los datos viven solo en Supabase, protegidos por las reglas de acceso.
