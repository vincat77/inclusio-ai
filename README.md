# Inclusio AI - BMAD Architecture Pack

Pacchetto architetturale per Codex e agenti AI, preparato prima dell'implementazione.

Obiettivo: progettare una piattaforma locale, Microsoft-first, per aiutare famiglie di bambini e ragazzi con disabilità o bisogni educativi complessi a orientarsi tra scuola, ASL, Comune, documenti, PEI, CIS, GLO, sostegno, OEPAC, CAA, associazioni e possibili tutele.

Questo repository non contiene implementazione applicativa. Contiene artifact BMAD, specifiche agentiche, workflow, schemi dati, policy di sicurezza, mappa conoscitiva e istruzioni per Codex.

## Uso consigliato con Codex

1. Aprire la cartella in Codex/IDE.
2. Far leggere prima `AGENTS.md`.
3. Far leggere poi `_bmad-output/project-context.md`.
4. Eseguire solo attività di architettura finché non viene dato esplicitamente il comando `GO_BUILD`.
5. Quando si passa alla build, creare prima solution skeleton e test, non logica AI completa.

## Struttura

```text
AGENTS.md                              Istruzioni per Codex
_bmad-output/                          Artifact BMAD prodotti
_bmad/agents/                          Definizione agenti specialistici
_bmad/workflows/                       Workflow agentici
schemas/                               Contratti JSON concettuali
diagrams/                              Diagrammi Mermaid
templates/                             Template documentali per famiglie
knowledge-seed/                        Seed iniziale della conoscenza, da validare
decision-records/                      Decisioni architetturali
codex-prompts/                         Prompt operativi per Codex
```

## Principio guida

Inclusio AI non deve essere una chat libera che "dà consigli legali".
Deve essere un case manager agentico che:

- raccoglie la situazione della famiglia;
- classifica il caso;
- recupera fonti validate;
- evidenzia documenti mancanti;
- spiega in linguaggio semplice;
- genera bozze di richieste;
- suggerisce quando rivolgersi ad associazioni o professionisti;
- non promette esiti;
- cita sempre le fonti.


## Docker-first

La soluzione è ora pensata come web application containerizzata.

Servizi previsti:

```text
web              Blazor Web App
api              ASP.NET Core + Semantic Kernel
worker-indexer   ingestion documenti e Qdrant
embeddings       embedding locale ONNX
qdrant           vector database
postgres         dati strutturati
nginx            reverse proxy opzionale
```

File principali:

```text
docker-compose.yml
docker/README.md
_bmad-output/10-container-architecture.md
deployment/docker-first-architecture.md
decision-records/ADR-004-docker-first-deployment.md
```

Foundry Local viene integrato come endpoint locale configurabile, inizialmente eseguito sull'host e raggiunto dai container tramite `host.docker.internal`.

## BMAD technical verification

Before coding product features, read:

- `_bmad-output/11-bmad-technical-feasibility-review.md`
- `_bmad-output/12-bmad-technical-risk-register.md`
- `decision-records/ADR-005-foundry-local-host-runtime.md`
- `decision-records/ADR-006-rag-collection-versioning.md`
- `codex-prompts/05-run-bmad-technical-validation.md`

The current MVP decision is Docker-first, but Foundry Local runs as a host runtime and is reached from the API container through `FOUNDRY_LOCAL_ENDPOINT`.

## GitHub

Questo pacchetto è predisposto per essere pubblicato come repository GitHub privato.

Comandi rapidi:

```bash
git init -b main
git add .
git commit -m "Initial BMAD architecture for Inclusio AI"
git remote add origin git@github.com:<OWNER>/inclusio-ai.git
git push -u origin main
```

Con GitHub CLI:

```bash
gh auth login
gh repo create inclusio-ai --private --source=. --remote=origin --push
```

Prima di usare Codex leggere `AGENTS.md` e `_bmad-output/project-context.md`.
