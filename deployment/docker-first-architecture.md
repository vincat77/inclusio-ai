# Deployment Docker-first

## Obiettivo

Inclusio AI deve essere distribuibile come stack locale/self-hosted con Docker Compose.

## Principi

1. Tutti i dati restano su volumi locali.
2. Qdrant e PostgreSQL sono sempre containerizzati.
3. Backend, frontend, worker e servizi embedding sono containerizzati.
4. Foundry Local è integrato tramite endpoint OpenAI-compatible raggiungibile dal container.
5. Nessun servizio cloud è obbligatorio.
6. Il sistema deve poter essere spostato in futuro su Kubernetes senza cambiare dominio e workflow.

## Vista container

```text
Browser
  |
  v
nginx opzionale
  |
  +--> web:8080
  |
  +--> api:8080
          |
          +--> qdrant:6333
          +--> postgres:5432
          +--> embeddings:8080
          +--> host.docker.internal:<foundry-port>
```

## Profili

### local-dev

Uso su PC dello sviluppatore.

```text
web + api + postgres + qdrant + embeddings
Foundry Local sull'host
```

### local-office

Uso su macchina locale o mini-server per sportello/associazione.

```text
nginx + web + api + postgres + qdrant + embeddings
Foundry Local sull'host con GPU
backup volumi schedulato
```

### prod-lite

Uso self-hosted controllato.

```text
reverse proxy TLS esterno
rete privata
volumi cifrati
backup
log audit
utenze amministrative
```

## Volumi

| Volume | Contenuto |
|---|---|
| qdrant-storage | vettori, payload e indici |
| postgres-data | dati strutturati |
| inclusio-documents | documenti caricati |
| inclusio-knowledge | knowledge seed validata |
| inclusio-models | modelli embedding locali |
| inclusio-logs | log applicativi |

## Sicurezza minima

- Non esporre Qdrant e PostgreSQL pubblicamente.
- Usare password PostgreSQL non di default.
- Limitare upload documenti.
- Salvare documenti sensibili solo se necessario.
- Preferire pseudonimi per minori.
- Abilitare audit per upload, analisi e generazione istanze.
- Separare ambienti dev/test/prod.

## Nota su Foundry Local

Foundry Local rimane il runtime LLM preferito. La sua integrazione viene astratta dietro `IAiChatRuntime`, così l'app può usare:

```text
FoundryLocalHttpRuntime
FoundryLocalInProcessRuntime
MockRuntimeForEvaluation
AlternativeOpenAICompatibleRuntime
```

L'obiettivo è non bloccare l'architettura sul dettaglio di deployment del runtime AI.
