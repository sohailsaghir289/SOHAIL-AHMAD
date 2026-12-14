# Cloud Lab 05 - Multi-Container Message Board
**Author:** Sohail Saghir

## Architecture
Browser -> frontend (Nginx :8080) -> backend (Express :3000) -> db (PostgreSQL :5432)
All services share the private bridge network `app-net`; only the frontend is published.

```
frontend/   index.html, nginx.conf (reverse proxy /api -> backend), Dockerfile
backend/    server.js (Express API), package.json, Dockerfile
db-init/    01-schema.sql (creates the messages table)
compose.yaml
.env.example
```

## Setup
```bash
cp .env.example .env          # PowerShell: Copy-Item .env.example .env
docker compose up -d --build
docker compose ps
```
Open http://localhost:8080

In VS Code, you can also right-click **compose.yaml -> Compose Up** (Docker extension).

## API tests
```bash
curl http://localhost:8080/api/health
curl http://localhost:8080/api/version
curl http://localhost:8080/api/messages
curl http://localhost:8080/api/messages/count
curl -X POST http://localhost:8080/api/messages -H "Content-Type: application/json" -d '{"message":"Hello from the terminal"}'
docker compose exec db psql -U labuser -d labdb -c "SELECT * FROM messages;"
```

## Endpoints
| Method | Path | Result |
|--------|------|--------|
| GET | /api/health | backend + database status |
| GET | /api/version | service name and version |
| GET | /api/messages | all messages (newest first) |
| GET | /api/messages/count | number of saved messages |
| POST | /api/messages | save a message (3-200 characters) |

## Cleanup
```bash
docker compose down      # keeps the data volume
docker compose down -v   # deletes the data volume
```
