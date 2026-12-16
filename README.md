# Feliz cumpleaños, mi amor ♡

Página de cumpleaños de un solo archivo HTML con música local, actividades táctiles y una cápsula de deseos conectable a Supabase.

## Conectar la cápsula a Supabase

1. Cree un proyecto en [Supabase](https://supabase.com/).
2. Abra `supabase/schema.sql` en el SQL Editor de Supabase y ejecute el contenido.
3. En la configuración API del proyecto, copie el Project URL y la clave `anon`/public. No use la clave `service_role` en esta página.
4. En `index.html`, reemplace `SUPABASE_URL` y `SUPABASE_ANON_KEY` con esos dos valores.
5. Los deseos se guardan en `public.birthday_wishes`. Puede consultarlos desde **Table Editor** en Supabase. La página solo tiene permiso de insertar; no expone la lista de deseos a otros visitantes.

El repositorio público deja visible el HTML, la canción y la clave anon/public. La tabla tiene RLS y solo permite insertar deseos, no consultarlos desde la página.

## Publicar con GitHub Pages

Suba este repositorio a GitHub y en **Settings → Pages** seleccione publicar desde la rama `main`, carpeta `/ (root)`. El archivo de entrada es `index.html`.