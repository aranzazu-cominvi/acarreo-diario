# Acarreo Diario Aranzazu

Tablero diario de acarreo de mineral y tepetate de COMINVI. Se carga el Excel de **movimiento detallado** y muestra toneladas por turno y por camión, hallazgos (pesajes atípicos, ciclos duplicados, ciclos muy largos o muy cortos, eliminados e interrumpidos) y genera los reportes PDF por turno y material.

- Día = **fecha de producción** (columna Q); turno = columna R.
- Válido = tiene fecha de producción y turno, y su tipo de ciclo no es *Eliminado* ni *Interrumpido*.
- Mineral se mide con **pesaje en tolva** (AJ); tepetate con **carga media** (AH).
- Las cargas se guardan en Supabase y se ven **en vivo** para todos los que tengan la página abierta.

## Puesta en marcha (una sola vez)

1. **Supabase**: crea una cuenta en https://supabase.com y un proyecto nuevo (plan gratuito).
2. En el proyecto, abre **SQL Editor**, pega el contenido de `supabase/setup.sql` y ejecútalo.
3. En **Project Settings → API**, copia *Project URL* y la clave *publishable* y pégalos en `config.js`.
4. Publica los cambios (commit a `main`). GitHub Pages actualiza la página en uno o dos minutos.

Acceso abierto: cualquiera con el enlace puede ver el tablero y cargar Excel, sin iniciar sesión.

## Archivos

- `index.html` — la página completa (diseño, lectura del Excel, hallazgos y PDF).
- `config.js` — conexión a Supabase.
- `supabase/setup.sql` — tabla y reglas de acceso (proyecto nuevo).
- `supabase/acceso-abierto.sql` — cambia a acceso abierto un proyecto que ya tenía las reglas por correo.

> El repositorio es público: no subas aquí archivos Excel ni datos de operación. Los datos viven solo en Supabase.
