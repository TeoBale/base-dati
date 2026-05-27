# Progetto Basi di Dati (IMDB)

Questo progetto configura un ambiente di sviluppo locale basato su Docker per l'analisi di dati cinematografici utilizzando un dump del database IMDB.

## 🚀 Installazione Rapida

Per installare automaticamente tutte le dipendenze (Homebrew, Docker, DBeaver) e avviare il database su macOS, esegui:

```bash
curl -fsSL https://raw.githubusercontent.com/TeoBale/base-dati/refs/heads/main/install.sh | bash
```

## 🛠️ Gestione del Database

Puoi utilizzare lo script `scripts/dbctl.sh` per gestire il ciclo di vita dei container:

```bash
# Avvia il database
./scripts/dbctl.sh start

# Ferma il database
./scripts/dbctl.sh stop

# Controlla lo stato
./scripts/dbctl.sh status
```

## 📊 Connessione al Database

Una volta avviato, il database PostgreSQL è accessibile con le seguenti credenziali:

- **Host:** `localhost`
- **Porta:** `5432`
- **Database:** `imdb`
- **Utente:** `imdb`
- **Password:** `imdb`

Si consiglia l'uso di **DBeaver** per l'esplorazione dei dati.

## 🗄️ Struttura Dati

Il progetto utilizza il file `imdb.sql` per popolare il database all'avvio. Il database contiene informazioni su film, attori, registi e altro, organizzate nello schema `imdb`.
