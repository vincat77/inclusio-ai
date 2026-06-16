# 10 - Container Architecture

## Scopo

Questo artifact definisce la containerizzazione Docker di Inclusio AI.

## Decisione architetturale

Inclusio AI sarà una web application containerizzata con Docker Compose.

```text
Blazor Web App container
ASP.NET Core API container
Qdrant container
PostgreSQL container
Embedding service container
Indexer worker container
Foundry Local host bridge
```

## Perché non partire da una desktop app

Il dominio richiede:

- upload documenti;
- gestione casi famiglia;
- dashboard;
- audit;
- workflow guidati;
- pannello knowledge base;
- uso da sportelli/associazioni;
- possibile accesso da più postazioni.

La web app containerizzata è più adatta.

## Confine tra container e host

```text
Dentro Docker:
- UI
- API
- RAG
- DB
- document parser
- indexer
- embedding service

Host:
- Foundry Local runtime LLM
- GPU RTX 3060
```

## Ragione della scelta

Foundry Local è il runtime AI locale Microsoft-first, ma il progetto non deve dipendere dal fatto che il runtime sia o meno disponibile come immagine Docker ufficiale.

L'API usa un endpoint configurabile:

```text
FoundryLocal__Endpoint
```

quindi il runtime può stare:

1. sull'host;
2. in-process nell'API, se validato;
3. in futuro in un container dedicato;
4. in ambiente di test con mock runtime.

## Compose service map

| Servizio | Responsabilità |
|---|---|
| web | UI Blazor per famiglie/operatori |
| api | Semantic Kernel, agenti, workflow, RAG |
| worker-indexer | ingestion e indicizzazione documenti |
| embeddings | generazione vettori locale |
| qdrant | vector database |
| postgres | dati strutturati |
| nginx | reverse proxy opzionale |

## Networking

Tutti i servizi stanno su `inclusio-net`.

L'API raggiunge Foundry Local sull'host tramite:

```text
host.docker.internal
```

Su Linux è previsto:

```yaml
extra_hosts:
  - "host.docker.internal:host-gateway"
```

## Dipendenze startup

```text
postgres -> api
qdrant -> api
embeddings -> api
api -> web
```

## Configurazione AI

Variabili:

```text
FOUNDRY_LOCAL_ENDPOINT
FOUNDRY_LOCAL_API_KEY
FOUNDRY_LOCAL_CHAT_MODEL
EMBEDDINGS_PROVIDER
EMBEDDINGS_ENDPOINT
```

## Rischi

| Rischio | Mitigazione |
|---|---|
| Porta Foundry Local dinamica | endpoint configurabile in `.env` |
| Container non accede all'host | usare `host.docker.internal` / `host-gateway` |
| Foundry Local non containerizzato | runtime astratto dietro adapter |
| Dati sensibili nei volumi | policy di retention, cifratura, backup controllato |
| Qdrant esposto | non pubblicare porte in produzione |

## Definition of Ready per Codex

Prima di implementare:

- confermare nomi progetti .NET;
- creare solution skeleton;
- introdurre adapter `IAiChatRuntime`;
- introdurre adapter `IEmbeddingService`;
- introdurre configurazione Docker da `.env`;
- aggiungere health checks;
- aggiungere test di connettività Qdrant/Postgres/Foundry.
