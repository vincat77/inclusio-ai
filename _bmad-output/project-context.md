# Project Context - Inclusio AI

## Scopo

Inclusio AI è una piattaforma AI locale per aiutare famiglie di studenti con disabilità o bisogni educativi complessi a comprendere documenti, diritti, procedure e possibili passi da intraprendere nei rapporti con scuola, ASL, Comune, uffici scolastici, terapisti e associazioni.

## Posizionamento

Non è:

- consulente legale automatico;
- sistema diagnostico;
- sostituto di scuola/ASL/terapisti;
- generatore di ricorsi;
- semplice chatbot sulla Legge 104.

È:

- case manager informativo;
- assistente documentale;
- guida procedurale;
- strumento di preparazione a incontri e richieste formali;
- motore RAG con citazioni;
- sistema agentico con validazione finale.

## Stack target

- .NET: ASP.NET Core, preferibilmente .NET 9 o successivo compatibile.
- UI: Blazor Web App.
- AI Runtime: Microsoft Foundry Local.
- AI Orchestration: Microsoft Semantic Kernel.
- Inference: ONNX Runtime tramite Foundry Local.
- Vector DB: Qdrant.
- Structured DB: PostgreSQL.
- Agent Tools: MCP.
- Documents: parser PDF/DOCX, OCR solo come fallback.
- Export: DOCX/PDF.

## Regole critiche

1. Local-first: nessun invio cloud di dati familiari senza consenso esplicito.
2. Source-first: le risposte normative devono essere basate su fonti indicizzate e citabili.
3. No legal certainty: non dire "hai sicuramente diritto"; dire "dalla documentazione indicizzata emerge che potrebbe essere utile verificare...".
4. No diagnosis: non interpretare comportamenti come diagnosi.
5. Human handoff: nei casi critici suggerire associazioni, legale, professionista o dirigente competente.
6. Auditability: conservare catena di fonti, versione documenti e motivazione sintetica.
7. Privacy: pseudonimizzare dati minori; minimizzare dati richiesti.
8. Explainability: spiegare termini come CIS, PEI, GLO, GLI, OEPAC, CAA.

## Linguaggio per famiglie

Ogni risposta finale deve avere preferibilmente questa struttura:

```text
Situazione rilevata
Documenti da verificare
Cosa puoi chiedere alla scuola/comune/ASL
Prossimi passi
Fonti usate
Quando chiedere supporto esterno
```

## Domain assumptions da verificare

Le seguenti informazioni sono requisiti di dominio emersi dall'utente ma devono essere validate con fonti ufficiali prima di essere usate come verità normativa:

- ore massime di sostegno per grado scolastico;
- ruolo specifico del CIS nelle diverse regioni;
- scadenze febbraio/marzo per consegna documentazione;
- gestione fondi per assistenza alla comunicazione/CAA;
- competenze precise di Comune, Regione, USR e scuola;
- percorsi giudiziari corretti, TAR o giudice ordinario, a seconda del caso;
- associazioni che offrono legali gratuiti, incluso Osservatorio 182.


## Deployment Docker-first

Inclusio AI deve essere realizzata come web application containerizzata.

La topologia primaria è:

```text
Blazor Web App container
ASP.NET Core API container
Qdrant container
PostgreSQL container
Embedding service container
Worker indexer container
Foundry Local host bridge
```

Artifact correlati:

```text
_bmad-output/10-container-architecture.md
deployment/docker-first-architecture.md
decision-records/ADR-004-docker-first-deployment.md
docker-compose.yml
docker/README.md
```
