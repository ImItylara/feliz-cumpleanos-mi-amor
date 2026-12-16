# Feliz cumpleaños, mi amor ♡

Página de cumpleaños de un solo archivo HTML con música local, actividades táctiles y una cápsula de deseos conectable a Supabase.

## Cápsula de deseos en Supabase

La página guarda cada deseo en public.birthday_wishes del proyecto feliz-cumpleanos-mi-amor. El esquema y las políticas RLS están en supabase/schema.sql. Para consultar los envíos, abra el proyecto en Supabase y use Table Editor → birthday_wishes.

El sitio público usa únicamente una clave publishable de cliente; la tabla permite inserciones anónimas y no permite leer deseos desde la página. Nunca publique una clave service_role.
## Publicar con GitHub Pages

Suba este repositorio a GitHub y en **Settings → Pages** seleccione publicar desde la rama `main`, carpeta `/ (root)`. El archivo de entrada es `index.html`.