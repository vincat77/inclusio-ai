# BMAD Execution Map - Inclusio AI

## Track scelto

Track: Enterprise / BMad Method completo.
Motivo: dominio sensibile, dati di minori, normativa, AI locale, RAG, workflow agentici, sicurezza e audit.

## Fase 1 - Analysis

Artifact prodotti:

- `01-product-brief.md`
- `03-domain-map.md`
- `knowledge-seed/domain-terms.md`

Agenti coinvolti:

- Analyst Agent
- Domain Expert Agent
- Legal/Normative Agent
- Family Journey Agent

Output atteso:

- problemi reali delle famiglie;
- attori e responsabilità;
- casi frequenti;
- rischio di disinformazione;
- glossario iniziale.

## Fase 2 - Planning

Artifact prodotti:

- `02-prd.md`
- `09-roadmap-backlog.md`
- `schemas/*.json`

Agenti coinvolti:

- PM Agent
- UX Agent
- Evaluation Agent

Output atteso:

- requisiti funzionali;
- requisiti non funzionali;
- MVP;
- epiche;
- criteri di accettazione.

## Fase 3 - Solutioning

Artifact prodotti:

- `04-agentic-architecture.md`
- `05-knowledge-architecture-qdrant.md`
- `06-system-architecture.md`
- `07-safety-legal-privacy-policy.md`
- `08-evaluation-plan.md`
- `decision-records/*.md`
- `diagrams/*.mmd`

Agenti coinvolti:

- Architect Agent
- RAG Architect Agent
- Security/Privacy Agent
- Legal/Normative Agent

Output atteso:

- architettura agentica;
- architettura RAG;
- confini di sicurezza;
- contratti dati;
- decisioni tecniche.

## Fase 4 - Implementation

Non avviare senza `GO_BUILD`.

Ordine raccomandato quando autorizzato:

1. solution skeleton;
2. domain model;
3. Qdrant indexing pipeline mock;
4. Foundry Local adapter mock;
5. Semantic Kernel orchestration mock;
6. workflow case router;
7. RAG citation contract;
8. UI guided intake;
9. document analyzer;
10. evaluation harness.
