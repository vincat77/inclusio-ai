# System Architecture - Inclusio AI

## Vista logica

```text
Blazor Web App
  -> ASP.NET Core API
    -> Application Services
      -> Semantic Kernel Orchestrator
        -> Foundry Local LLM Adapter
        -> Qdrant Retriever
        -> MCP Tool Gateway
      -> PostgreSQL Case Store
      -> Document Processing Pipeline
```

## Componenti

### Web UI

Funzioni:

- percorso guidato famiglia;
- upload documenti;
- visualizzazione piano d'azione;
- generazione bozze;
- glossario;
- storico casi pseudonimizzato.

### API Backend

Responsabilità:

- autenticazione locale/opzionale;
- gestione casi;
- gestione documenti;
- orchestrazione agenti;
- policy enforcement;
- export.

### Semantic Kernel Orchestrator

Responsabilità:

- chiamata LLM Foundry Local;
- composizione agenti;
- plugin/tool calling;
- prompt templates;
- guardrail.

### Foundry Local Adapter

Responsabilità:

- chat completion locale;
- streaming;
- model selection;
- fallback model;
- health check.

### Qdrant Retriever

Responsabilità:

- search semantico;
- metadata filtering;
- reranking;
- citation packaging;
- collection management.

### PostgreSQL

Contenuto:

- casi famiglia;
- documenti caricati metadati;
- piani d'azione;
- audit log;
- preferenze privacy;
- stato workflow.

### Document Pipeline

Responsabilità:

- ingest PDF/DOCX;
- estrazione testo;
- classificazione documento;
- estrazione campi;
- produzione `DocumentFacts`;
- indicizzazione opzionale.

### MCP Tool Gateway

Espone strumenti controllati:

- `search_normativa`;
- `search_procedure`;
- `analyze_document`;
- `generate_letter`;
- `find_association`;
- `export_docx`;
- `audit_case`.

## Pattern architetturali

### RAG con citazioni

Ogni risposta normativa deve essere generata da EvidencePack.

### Workflow + LLM

Le decisioni critiche non devono essere lasciate solo al modello.
Usare regole e stati per classificazione e prossimi passi.

### Local-first privacy

I dati sensibili restano in locale.
Cloud solo come futura opzione esplicita e separata.

### Human handoff

Se il caso è ad alto rischio, suggerire supporto esterno.

## Deployment locale MVP

```text
Windows workstation
  - Foundry Local
  - ASP.NET Core app
  - Qdrant Docker
  - PostgreSQL Docker
  - local file storage encrypted
```

## Evoluzione

1. Desktop/local web app.
2. Installazione per associazioni.
3. Multi-tenant locale per sportelli.
4. Eventuale modalità cloud privata, separata dal MVP.
