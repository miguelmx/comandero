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

Usar dominios locales en GitHub Codespaces / dev:

- He añadido un servicio `proxy` (nginx) que escucha en el puerto 80 y enruta los dominios:
	- `caja.smartdata.com.mx`, `pos.smartdata.com.mx`, `terminal.smartdata.com.mx`, `kds.smartdata.com.mx` -> `frontend`.
	- `/<api>` -> `backend` (proxy a `http://backend:3000/`).

- Para usar estos dominios en Codespaces, añade entradas a tu `/etc/hosts` local (o a la configuración de GitHub Codespaces) apuntando a la IP pública/forwarded de tu Codespace. Ejemplo local:

```bash
# en tu máquina local
echo "127.0.0.1 caja.smartdata.com.mx pos.smartdata.com.mx terminal.smartdata.com.mx kds.smartdata.com.mx" | sudo tee -a /etc/hosts
```

Luego accede a `http://caja.smartdata.com.mx` (será servido por el proxy Nginx del contenedor).

