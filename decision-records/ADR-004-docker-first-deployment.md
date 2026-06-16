# ADR-004 - Docker-first deployment

## Stato

Accettata.

## Contesto

L'applicazione deve essere web based, locale/self-hosted e facile da avviare in ambiente controllato. I servizi principali sono ASP.NET Core, Blazor, Qdrant, PostgreSQL, Semantic Kernel e Foundry Local.

## Decisione

Adottare Docker Compose come deployment locale primario.

Containerizzare:

- web;
- API;
- worker indexer;
- embedding service;
- Qdrant;
- PostgreSQL;
- reverse proxy opzionale.

Foundry Local sarà integrato inizialmente come servizio host raggiunto dall'API tramite endpoint OpenAI-compatible configurabile.

## Conseguenze positive

- Setup ripetibile.
- Separazione chiara dei servizi.
- Più facile uso da Codex.
- Più facile migrazione futura a Kubernetes.
- Qdrant e PostgreSQL isolati in volumi.
- Architettura adatta a sportelli/associazioni.

## Conseguenze negative

- Foundry Local host bridge richiede configurazione endpoint.
- La porta Foundry Local può cambiare.
- L'accesso GPU resta dipendente dall'host.

## Mitigazioni

- Usare `.env`.
- Prevedere health check dell'endpoint AI.
- Astrarre il runtime dietro interfacce applicative.
- Documentare profili local-dev, local-office, prod-lite.
