
echo "Installing curl..."
apk add --no-cache curl

echo "Waiting for Ollama to be ready..."
until curl -s http://ollama:11434/api/tags > /dev/null; do
  sleep 2
done

echo "Ollama is up. Pulling models..."

echo "Pulling llama3.2..."
curl -X POST http://ollama:11434/api/pull -d '{"name": "llama3.2"}'

echo "Pulling nomic-embed-text..."
curl -X POST http://ollama:11434/api/pull -d '{"name": "nomic-embed-text"}'

echo "Models pulled successfully."
