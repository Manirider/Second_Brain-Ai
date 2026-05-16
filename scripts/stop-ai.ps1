
Write-Host "🛑 Stopping Second Brain Local AI Infrastructure..." -ForegroundColor Yellow

if (!(Get-Command docker-compose -ErrorAction SilentlyContinue)) {
    Write-Error "docker-compose is not installed or not in PATH."
    exit 1
}

try {
    docker-compose down
    Write-Host "✅ All AI services stopped successfully." -ForegroundColor Green
} catch {
    Write-Error "Failed to stop services. Please check Docker Desktop."
    exit 1
}
