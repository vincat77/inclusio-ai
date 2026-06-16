# Architettura Docker - Inclusio AI

Questa cartella definisce la strategia Docker-first del progetto.

## Decisione chiave

L'applicazione deve essere containerizzata, ma Foundry Local va trattato con attenzione.

Foundry Local è il runtime AI locale Microsoft-first. L'integrazione preferita, in questa architettura, è:

```text
Container ASP.NET Core
   -> HTTP/OpenAI-compatible endpoint
   -> Foundry Local in esecuzione sull'host
```

Motivo: Foundry Local è pensato come runtime locale su dispositivo e offre anche un REST server OpenAI-compatible. La containerizzazione diretta del runtime Foundry Local non viene assunta come requisito certo finché non sarà validata nella piattaforma target.

## Servizi containerizzati

```text
web              Blazor Web App
api              ASP.NET Core API + Semantic Kernel
worker-indexer   indicizzazione documenti verso Qdrant
embeddings       servizio embedding locale ONNX
qdrant           vector database
postgres         database relazionale
ginx             reverse proxy opzionale
```

## Avvio previsto

```bash
cp .env.example .env
docker compose up -d postgres qdrant embeddings api web
```

Per reverse proxy:

```bash
docker compose --profile reverse-proxy up -d
```

## Foundry Local host bridge

1. Avviare Foundry Local sull'host.
2. Avviare un modello.
3. Recuperare endpoint con `foundry service status`.
4. Aggiornare `FOUNDRY_LOCAL_ENDPOINT` nel file `.env`.
5. Riavviare `api`.

Esempio concettuale:

```bash
foundry model run <modello>
foundry service status
```

Poi:

```bash
docker compose restart api
```

## Modalità future

Quando il supporto alla containerizzazione di Foundry Local sarà confermato nell'ambiente target, Codex potrà introdurre un profilo:

```text
foundry-local-sidecar
```

senza modificare il resto dell'architettura, perché l'API parlerà sempre con un endpoint compatibile OpenAI.
