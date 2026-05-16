
echo "🚀 Starting Second Brain Local AI Setup..."

if (! (Get-Process -Name "Docker Desktop" -ErrorAction SilentlyContinue)) {
    Write-Warning "Docker Desktop does not appear to be running. Please start Docker and run this script again."
    exit
}

Write-Host "Spinning up Ollama containers..." -ForegroundColor Cyan
docker-compose up -d

Write-Host "Containers started. Models will be pulled in the background." -ForegroundColor Green
Write-Host "You can check progress with: docker logs ollama-model-puller -f" -ForegroundColor Yellow

Write-Host "`nSetup Complete! Your Local RAG engine is running." -ForegroundColor Magenta
Write-Host "Head over to Obsidian and configure the Smart Connections plugin to point to http://localhost:11434"
