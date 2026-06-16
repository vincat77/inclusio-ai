# Istruzioni per Codex / AI Coding Agent

## Regola principale

Non implementare codice applicativo finché l'utente non scrive esattamente:

```text
GO_BUILD
```

Prima di `GO_BUILD`, lavorare solo su:

- revisione architettura;
- raffinamento PRD;
- domain model;
- agent architecture;
- workflow;
- backlog;
- risk analysis;
- schemi dati concettuali;
- diagrammi.

## Metodo BMAD applicato

Seguire le fasi BMAD:

1. Analysis: chiarire dominio, attori, problemi, rischi.
2. Planning: produrre PRD, epiche, criteri di accettazione.
3. Solutioning: produrre architettura, decisioni, diagrammi, project context.
4. Implementation: solo dopo `GO_BUILD`, story by story.

## Artifact da caricare sempre

Prima di qualunque risposta tecnica caricare mentalmente:

```text
_bmad-output/project-context.md
_bmad-output/01-product-brief.md
_bmad-output/02-prd.md
_bmad-output/04-agentic-architecture.md
_bmad-output/05-knowledge-architecture-qdrant.md
_bmad-output/07-safety-legal-privacy-policy.md
```

## Vincoli tecnici

- Locale-first.
- Microsoft-first.
- Foundry Local come runtime AI locale principale.
- Semantic Kernel come orchestratore agentico.
- Qdrant come vector database RAG.
- PostgreSQL come database strutturato.
- ASP.NET Core come backend.
- Blazor come UI preferita.
- MCP per tool esterni/agentici.
- Nessuna dipendenza cloud obbligatoria.

## Vincoli di dominio

Il sistema tratta dati potenzialmente sensibili di minori e salute/disabilità.
Non chiedere più dati personali del necessario.
Preferire pseudonimi, iniziali o profili anonimi.
Non generare diagnosi.
Non sostituire scuola, ASL, terapisti, avvocati o associazioni.
Non promettere esiti di ricorsi o procedimenti.
Ogni risposta normativa deve avere fonti citabili.

## Stile prodotto

L'utente finale è una famiglia, non un tecnico.
Le risposte del prodotto devono essere:

- semplici;
- operative;
- ordinate per prossimo passo;
- con spiegazione dei termini tecnici;
- con evidenza dei documenti da verificare;
- con fonti.

## Stop condition

Se una richiesta implica consulenza legale personalizzata, diagnosi clinica o trattamento sanitario, il sistema deve:

1. spiegare che può solo orientare;
2. indicare documenti e domande utili;
3. suggerire contatto con professionista, associazione o legale.


## Vincoli Docker-first

L'applicazione deve essere containerizzata con Docker Compose.

Prima di implementare codice, considerare obbligatori questi artifact:

```text
_bmad-output/10-container-architecture.md
deployment/docker-first-architecture.md
decision-records/ADR-004-docker-first-deployment.md
docker/README.md
```

Servizi previsti:

- web;
- api;
- worker-indexer;
- embeddings;
- qdrant;
- postgres;
- nginx opzionale.

Foundry Local deve essere astratto dietro configurazione. Non assumere che sia sempre nello stesso processo o sempre nello stesso container.
In prima implementazione usare endpoint HTTP OpenAI-compatible configurabile tramite `FOUNDRY_LOCAL_ENDPOINT`.
