# Prompt per Codex - Dockerizzazione dopo GO_BUILD

Leggi prima:

```text
AGENTS.md
_bmad-output/project-context.md
_bmad-output/10-container-architecture.md
deployment/docker-first-architecture.md
decision-records/ADR-004-docker-first-deployment.md
```

Poi esegui solo dopo comando `GO_BUILD`.

## Obiettivo

Creare una solution .NET 9 coerente con il Docker Compose già definito.

## Vincoli

- Non rimuovere Qdrant.
- Non sostituire Foundry Local con cloud AI.
- Non rendere obbligatorio Azure.
- Non esporre dati sensibili nei log.
- Tutte le configurazioni devono venire da environment variables.

## Task

1. Creare solution skeleton.
2. Allineare Dockerfile ai progetti reali.
3. Aggiungere health endpoint `/health`.
4. Implementare adapter `FoundryLocalHttpRuntime`.
5. Implementare adapter Qdrant con Semantic Kernel.
6. Implementare servizio embedding locale come astrazione.
7. Aggiungere test di smoke per Docker Compose.
8. Aggiornare README con comandi di avvio.

## Output atteso

- `docker compose build` funzionante.
- `docker compose up` funzionante.
- API raggiungibile su `localhost:8081`.
- Web raggiungibile su `localhost:8080`.
- Qdrant raggiungibile su `localhost:6333`.
- Postgres raggiungibile solo per sviluppo su `localhost:5432`.
