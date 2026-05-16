
Write-Host "📜 Tailing logs for Second Brain Local AI Infrastructure..." -ForegroundColor Cyan
Write-Host "Press Ctrl+C to exit." -ForegroundColor DarkGray

if (!(Get-Command docker-compose -ErrorAction SilentlyContinue)) {
    Write-Error "docker-compose is not installed or not in PATH."
    exit 1
}

try {
    docker-compose logs -f
} catch {
    Write-Error "Failed to retrieve logs. Are the containers running?"
    exit 1
}
