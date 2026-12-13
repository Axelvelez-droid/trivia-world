# TRIVIA WORLD

Aplicación web responsive de trivia con modos locales, banco inicial de preguntas, puntuación, cronómetro, historial local y una primera integración de salas Supabase.

## Requisitos
- Node.js 20 o superior
- npm
- Proyecto gratuito de Supabase para habilitar las salas online

## Ejecutar localmente
```bash
npm install
cp .env.example .env
npm run dev
```
Abre la URL que muestra Vite (normalmente http://localhost:5173).

Sin variables de Supabase funcionan los modos individuales. El indicador mostrará `LOCAL MODE`.

## Configurar Supabase
1. Crea un proyecto en https://supabase.com.
2. Abre **SQL Editor** y ejecuta todo `supabase/schema.sql`.
3. En **Project Settings → API**, copia Project URL y anon/public key.
4. Copia `.env.example` como `.env` y completa:
   - `VITE_SUPABASE_URL`
   - `VITE_SUPABASE_ANON_KEY`
5. Reinicia `npm run dev`.

La pantalla Multijugador permite crear sala, unirse con código y observar participantes usando cambios en tiempo real de Postgres.

## Publicar en Internet (Vercel)
1. Sube este proyecto a un repositorio GitHub.
2. En https://vercel.com importa el repositorio.
3. Framework: Vite. Build command: `npm run build`. Output directory: `dist`.
4. En Vercel → Settings → Environment Variables configura las dos variables `VITE_SUPABASE_URL` y `VITE_SUPABASE_ANON_KEY`.
5. Deploy. Comparte el dominio generado.

## Estado real de esta entrega y límites importantes
Incluye:
- Cuatro modos individuales (clásico, contrarreloj, supervivencia y aleatorio).
- Selección aleatoria sin repetición dentro de la partida.
- Cuatro opciones, explicación posterior, dificultad, rachas, vidas y puntos.
- Banderas representadas con emoji de país; su visualización depende de la fuente de emojis del dispositivo.
- Diseño responsive para móviles y escritorio.
- Historial y perfil guardados en el navegador local.
- Crear/unirse a salas Supabase y lista de jugadores con Realtime.

Todavía NO es un multijugador competitivo comercial completo. En esta versión, la sala y sus participantes se sincronizan, pero no se implementó el motor de rondas sincronizadas ni validación autoritativa de respuestas en servidor. Las políticas SQL son permisivas para facilitar una prueba inicial y NO deben dejarse así en un lanzamiento público. Para producción hay que añadir autenticación, RPC/Edge Functions que validen el host, máximo de 10 participantes, inicio de ronda, pregunta/orden controlado por servidor, deadline común, respuestas idempotentes, puntuación calculada en servidor, reconexión y rate limiting. No se debe guardar la respuesta correcta en tablas legibles por el cliente.

## Banco de preguntas
El banco de arranque está en `src/questions.ts`. Cada elemento tiene id, categoría, dificultad, pregunta, cuatro opciones, respuesta y explicación. Amplía el arreglo manteniendo IDs únicos y verificando los datos antes de publicar.

## Comandos
- `npm run dev`: desarrollo
- `npm run build`: compilación de producción
- `npm run preview`: probar build local

## Seguridad
Nunca publiques una `service_role` key en el frontend. Solo la anon key puede estar en variables `VITE_`. Antes de abrir el juego al público, reemplaza las políticas permisivas de demostración por funciones backend seguras y activa controles anti-abuso.
