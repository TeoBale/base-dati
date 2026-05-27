#!/bin/bash

# ==============================================================================
# Script di setup per l'ambiente di Basi di Dati su macOS (Apple Silicon/Intel)
# ==============================================================================

# TODO: Inserisci qui l'URL della tua repository GitHub (es. https://github.com/teobale/base-dati.git)
REPO_URL="https://github.com/TeoBale/base-dati.git"
REPO_NAME="base-dati"

echo "🚀 Inizio il setup dell'ambiente per Basi di Dati..."

# 1. Controlla e installa Homebrew (se non presente)
if ! command -v brew &> /dev/null; then
    echo "🍺 Homebrew non trovato. Installazione in corso..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

    # Aggiungi Homebrew al PATH (necessario per Apple Silicon)
    if [ -d "/opt/homebrew/bin" ]; then
        echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
        eval "$(/opt/homebrew/bin/brew shellenv)"
    fi
else
    echo "✅ Homebrew è già installato."
fi

# 2. Installa Docker tramite Homebrew (se non presente)
if ! command -v docker &> /dev/null && [ ! -d "/Applications/Docker.app" ]; then
    echo "🐳 Docker non trovato. Installazione in corso..."
    brew install --cask docker
else
    echo "✅ Docker è già installato."
fi

# Assicurati che Docker sia in esecuzione
if ! docker system info > /dev/null 2>&1; then
    echo "🚀 Avvio di Docker Desktop..."
    open -a Docker

    echo "⏳ In attesa che il demone di Docker sia pronto (potrebbe richiedere qualche istante)..."
    while ! docker system info > /dev/null 2>&1; do
      sleep 2
    done
    echo "✅ Docker è pronto!"
fi

# 3. Clona la repository in locale e naviga all'interno
if [ ! -d "$REPO_NAME" ]; then
    echo "📥 Clonazione della repository in locale..."
    git clone "$REPO_URL" "$REPO_NAME"
    cd "$REPO_NAME" || { echo "❌ Errore durante l'accesso alla cartella $REPO_NAME"; exit 1; }
else
    echo "✅ La cartella $REPO_NAME esiste già in questo percorso."
    cd "$REPO_NAME" || { echo "❌ Errore durante l'accesso alla cartella $REPO_NAME"; exit 1; }
fi

# 4. Fai partire Docker Compose per creare e popolare il database
echo "🛠️  Avvio del database tramite Docker Compose (creazione e popolamento)..."
docker compose up -d

# 5. Installa DBeaver con Homebrew (se non presente)
if ! brew list --cask dbeaver-community &> /dev/null && [ ! -d "/Applications/DBeaver.app" ]; then
    echo "🐿️  DBeaver Community non trovato. Installazione in corso..."
    brew install --cask dbeaver-community
else
    echo "✅ DBeaver Community è già installato."
fi

echo ""
echo "🎉 Setup completato con successo!"
echo "Ora puoi aprire DBeaver e connetterti al tuo database locale su localhost:5432 (utente: imdb, password: imdb)."
