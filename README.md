# Otamateme MicroSaaS

## Local Development
1. Prereqs: Docker Desktop, Supabase CLI (scoop install supabase), Node 20+
2. Start: ./scripts/dev.ps1
3. Stop: ./scripts/stop.ps1

Services: Web http://localhost:5173, n8n http://localhost:5678, Supabase Studio http://127.0.0.1:56103

## Prod
- docker compose build web
- docker compose up -d web n8n
Web: http://localhost:8080

