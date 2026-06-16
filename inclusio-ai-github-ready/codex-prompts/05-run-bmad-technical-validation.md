# Codex Prompt 05 - Run BMAD Technical Validation Before Coding

You are Codex working on Inclusio AI.
Before implementing product features, execute the BMAD technical validation workflow.

## Read first

1. `AGENTS.md`
2. `_bmad-output/project-context.md`
3. `_bmad-output/10-container-architecture.md`
4. `_bmad-output/11-bmad-technical-feasibility-review.md`
5. `_bmad-output/12-bmad-technical-risk-register.md`
6. `decision-records/ADR-005-foundry-local-host-runtime.md`
7. `decision-records/ADR-006-rag-collection-versioning.md`

## Tasks

1. Add or verify healthchecks for API, Web, Qdrant and embeddings.
2. Add startup diagnostics for:
   - Foundry Local endpoint reachability;
   - model listing;
   - Qdrant readiness;
   - Postgres readiness;
   - active embedding profile.
3. Add internal interfaces:
   - `IAiRuntimeClient`
   - `IKnowledgeRetriever`
   - `IDocumentFactsExtractor`
   - `IActionPlanBuilder`
   - `ISafetyReviewService`
4. Add first smoke tests:
   - API health;
   - Qdrant collection creation;
   - one document indexed;
   - one RAG query returns evidence;
   - legal/procedural answer fails when evidence is empty.
5. Do not implement chat UI until these gates pass.

## Definition of done

- `docker compose up` starts all containerized services.
- Missing Foundry Local produces degraded mode, not crash loop.
- Qdrant unavailable blocks RAG safely.
- No legal/procedural answer can be emitted without an `EvidencePack`.
