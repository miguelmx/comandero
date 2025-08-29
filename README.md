# comandero
Punto de venta de restaurantes

Migraciones SQL incluidas en `migrations/`:

- `0001_create_users.sql`: crea la tabla `users` con campo `active`.
- `0002_status_and_status_descriptions.sql`: crea `status_descriptions`, agrega `status` a `users`, backfill desde `active`, elimina `active` y fija `status` por defecto.

Esquema final consolidado en `db/schema.sql`.

Scaffold mínimo incluido:

- `backend/` - Node.js Express API mínima que muestra `/health`, `/users`, `/status_descriptions`.
- `frontend/` - Vue 3 (Vite) app que consume la API.
- `docker-compose.yml` - levanta MariaDB, backend y frontend para desarrollo.

Para arrancar en dev:

1. Copia `backend/.env.example` a `backend/.env` y ajusta si es necesario.
2. Ejecuta `docker compose up --build`.

