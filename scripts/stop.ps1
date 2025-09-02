Write-Host 'Stopping n8n (Docker Compose)...' -ForegroundColor Yellow; docker compose down; Write-Host 'Stopping Supabase...' -ForegroundColor Yellow; supabase stop | Out-Null

Write-Host 'Stopping BrowserTools (close spawned shells if needed)...' -ForegroundColor Yellow
